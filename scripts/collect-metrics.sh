#!/usr/bin/env bash
# Privacy-friendly popularity metrics for Lurar.
#
# Snapshots GitHub's own server-side aggregate counters — the download count
# of each release DMG — into CSV files so a trend accumulates over time.
#
# This collects NO user tracking of any kind: it reads only the totals GitHub
# already keeps for public release assets. Nothing runs on a user's machine and
# no personal data is touched. A "download" is the closest privacy-clean proxy
# for an install.
#
# Two assets ship per release and mean different things:
#   Lurar.dmg          (stable name, what the website button links to)  -> new installs
#   Lurar-X.Y.Z.dmg    (versioned, what the Sparkle appcast points at)  -> auto-updates
# (Pre-rename builds use Klang.dmg / Klang-X.Y.Z.dmg.)
#
# Env vars:
#   REPO     owner/name to read (default: lsjoberg/lurar)
#   OUT_DIR  directory to write/append the CSVs into (default: metrics)
#   GH_TOKEN consumed by the gh CLI for authentication
set -euo pipefail

REPO="${REPO:-lsjoberg/lurar}"
OUT_DIR="${OUT_DIR:-metrics}"
DATE="$(date -u +%Y-%m-%d)"

mkdir -p "$OUT_DIR"
DETAIL="$OUT_DIR/downloads.csv"
SUMMARY="$OUT_DIR/summary.csv"

# A stable (un-versioned) DMG name marks a "new install" download; anything
# else ending in .dmg is a versioned build that Sparkle pulls as an update.
STABLE='^(Lurar|Klang)\.dmg$'

# Pull every release plus its DMG assets in one paginated call.
releases="$(gh api --paginate "repos/$REPO/releases" \
    --jq '.[] | select(.draft | not) | {
            tag: .tag_name,
            prerelease: .prerelease,
            assets: [.assets[] | select(.name | endswith(".dmg"))
                     | {name: .name, downloads: .download_count}]
          }' | jq -s '.')"

# --- Detail: one row per asset per snapshot (the source of truth) ---
[[ -f "$DETAIL" ]] || echo 'snapshot_date,tag,asset,kind,downloads' > "$DETAIL"
jq -r --arg d "$DATE" --arg stable "$STABLE" '
    .[] | .tag as $t | .assets[] |
    [ $d, $t, .name,
      (if (.name | test($stable)) then "new_install" else "update" end),
      .downloads ] | @csv' <<<"$releases" >> "$DETAIL"

# --- Summary: one at-a-glance row per snapshot ---
read -r total new_installs updates < <(jq -r --arg stable "$STABLE" '
    [ .[].assets[] ] as $a
    | ([ $a[].downloads ] | add // 0) as $t
    | ([ $a[] | select(.name | test($stable)) | .downloads ] | add // 0) as $n
    | "\($t) \($n) \($t - $n)"' <<<"$releases")

latest_tag="$(jq -r 'first(.[] | select(.prerelease | not)) | .tag // "n/a"' <<<"$releases")"
latest_new_installs="$(jq -r --arg stable "$STABLE" '
    first(.[] | select(.prerelease | not))
    | [ .assets[]? | select(.name | test($stable)) | .downloads ] | add // 0' <<<"$releases")"

# --- Optional: active-install heartbeat from the Cloudflare appcast counter ---
# Reads the aggregate (day, country, hits) table in D1 via the Cloudflare API
# and folds the trailing-7-day update-check volume into the summary. Stays blank
# unless CF_API_TOKEN / CF_ACCOUNT_ID / CF_D1_DATABASE_ID are all set, so the
# download metrics keep working with no Cloudflare setup at all.
update_checks_7d=""
active_installs_est=""
if [[ -n "${CF_API_TOKEN:-}" && -n "${CF_ACCOUNT_ID:-}" && -n "${CF_D1_DATABASE_ID:-}" ]]; then
    cf_sql="SELECT COALESCE(SUM(hits),0) AS hits FROM appcast_hits WHERE day >= date('now','-7 day')"
    cf_resp="$(curl -fsS \
        "https://api.cloudflare.com/client/v4/accounts/${CF_ACCOUNT_ID}/d1/database/${CF_D1_DATABASE_ID}/query" \
        -H "Authorization: Bearer ${CF_API_TOKEN}" \
        -H "Content-Type: application/json" \
        --data "$(jq -nc --arg sql "$cf_sql" '{sql: $sql}')" 2>/dev/null || true)"
    hits="$(jq -r '.result[0].results[0].hits // empty' <<<"${cf_resp:-}" 2>/dev/null || true)"
    if [[ "$hits" =~ ^[0-9]+$ ]]; then
        update_checks_7d="$hits"
        active_installs_est="$(( (hits + 3) / 7 ))" # rounded daily average
    else
        echo "==> Cloudflare heartbeat query returned no usable count; leaving it blank" >&2
    fi
fi

# --- Optional: website visits from Cloudflare zone analytics ---
# Daily page views (HTML responses) for lurar.app — Cloudflare's own aggregate,
# no tracking script on the site. Kept per day in visits.csv (merged, so re-runs
# just refresh recent days) and folded into the summary as a trailing-7-day sum.
# Needs CF_API_TOKEN with Zone > Analytics > Read plus CF_ZONE_ID; blank otherwise.
VISITS="$OUT_DIR/visits.csv"
site_page_views_7d=""
if [[ -n "${CF_API_TOKEN:-}" && -n "${CF_ZONE_ID:-}" ]]; then
    # First run backfills as far as the API allows; later runs refresh 14 days.
    if [[ -s "$VISITS" ]]; then since_days=14; else since_days=180; fi
    since="$(date -u -d "-${since_days} day" +%Y-%m-%d)"
    cf_gql='query($z:String!,$s:Date!){viewer{zones(filter:{zoneTag:$z}){httpRequests1dGroups(limit:400,filter:{date_geq:$s},orderBy:[date_ASC]){dimensions{date} sum{pageViews}}}}}'
    cf_resp="$(curl -fsS https://api.cloudflare.com/client/v4/graphql \
        -H "Authorization: Bearer ${CF_API_TOKEN}" \
        -H "Content-Type: application/json" \
        --data "$(jq -nc --arg q "$cf_gql" --arg z "$CF_ZONE_ID" --arg s "$since" \
            '{query: $q, variables: {z: $z, s: $s}}')" 2>/dev/null || true)"
    fresh="$(jq -r '.data.viewer.zones[0].httpRequests1dGroups[]?
        | [.dimensions.date, .sum.pageViews] | @csv' <<<"${cf_resp:-}" 2>/dev/null | tr -d '"' || true)"
    if [[ -n "$fresh" ]]; then
        # Merge: fresh rows replace any existing rows for the same date.
        { [[ -s "$VISITS" ]] && tail -n +2 "$VISITS"; echo "$fresh"; } \
            | awk -F, '{row[$1]=$0} END {for (d in row) print row[d]}' | sort \
            | { echo 'date,page_views'; cat; } > "$VISITS.tmp"
        mv "$VISITS.tmp" "$VISITS"
        # Trailing 7 complete days (today is partial).
        from="$(date -u -d '-7 day' +%Y-%m-%d)"
        site_page_views_7d="$(awk -F, -v f="$from" -v t="$DATE" \
            'NR>1 && $1>=f && $1<t {s+=$2} END {print s+0}' "$VISITS")"
    else
        echo "==> Cloudflare visits query returned no rows; leaving it blank" >&2
    fi
fi

SUMMARY_HEADER='snapshot_date,total_downloads,new_install_downloads,update_downloads,latest_tag,latest_new_install_downloads,update_checks_7d,active_installs_est,site_page_views_7d'
if [[ ! -f "$SUMMARY" ]]; then
    echo "$SUMMARY_HEADER" > "$SUMMARY"
elif [[ "$(head -n1 "$SUMMARY")" != "$SUMMARY_HEADER" ]]; then
    # Older file without the visits column: extend the header, pad old rows.
    { echo "$SUMMARY_HEADER"; tail -n +2 "$SUMMARY" | sed 's/$/,/'; } > "$SUMMARY.tmp"
    mv "$SUMMARY.tmp" "$SUMMARY"
fi
echo "$DATE,$total,$new_installs,$updates,$latest_tag,$latest_new_installs,$update_checks_7d,$active_installs_est,$site_page_views_7d" >> "$SUMMARY"

echo "==> $DATE: $total total downloads ($new_installs new installs, $updates updates); latest $latest_tag at $latest_new_installs; update checks (7d): ${update_checks_7d:-n/a}; site page views (7d): ${site_page_views_7d:-n/a}"
