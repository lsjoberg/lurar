# Changelog

## [0.12.0](https://github.com/lsjoberg/lurar/compare/v0.11.2...v0.12.0) (2026-12-02)


### Features

* **metrics:** collect lurar.app page views from Cloudflare zone analytics ([516a373](https://github.com/lsjoberg/lurar/commit/516a3731f7013b4a8fe3f85d99093b149e534819))

## [0.11.2](https://github.com/lsjoberg/lurar/compare/v0.11.1...v0.11.2) (2026-11-30)


### Bug Fixes

* tap multichannel outputs unmixed to avoid the stereo-downmix level drop ([826d2fe](https://github.com/lsjoberg/lurar/commit/826d2fe94a28da2e2c8490c2fdc75af611156b91)), closes [#159](https://github.com/lsjoberg/lurar/issues/159)

## [0.11.1](https://github.com/lsjoberg/lurar/compare/v0.11.0...v0.11.1) (2026-09-11)


### Bug Fixes

* don't fall back to the sub-device's input when the tap has no buffer ([ad58e1e](https://github.com/lsjoberg/lurar/commit/ad58e1e8e937bbdcd6fc0571b5b5900fee02bb41))
* skip the output device's own inputs when reading the process tap ([b761e12](https://github.com/lsjoberg/lurar/commit/b761e125ce73727251effdc82aa068fe273695c1))

## [0.11.0](https://github.com/lsjoberg/lurar/compare/v0.10.0...v0.11.0) (2026-08-12)


### Features

* Hz/kHz selection for EQ band frequencies, and stop rounding them ([641eb1c](https://github.com/lsjoberg/lurar/commit/641eb1cb431a0b1f635b46a528af1f0b8c6c54ed)), closes [#144](https://github.com/lsjoberg/lurar/issues/144)


### Bug Fixes

* importing an exported catalog preset no longer creates an undeletable twin ([81f1ab3](https://github.com/lsjoberg/lurar/commit/81f1ab321b7e3b41bb88632bbb34edc2bdd2c68a)), closes [#144](https://github.com/lsjoberg/lurar/issues/144)
* point the Help menu at the docs instead of a missing help book ([50884d5](https://github.com/lsjoberg/lurar/commit/50884d50398bfa889b32ecf5f8732313703a136f)), closes [#144](https://github.com/lsjoberg/lurar/issues/144)
* rebuild the tap for apps that start playing after the engine did ([fb1d43d](https://github.com/lsjoberg/lurar/commit/fb1d43d4439ca64fd49306ac3592f43248f761bb)), closes [#144](https://github.com/lsjoberg/lurar/issues/144)
* stretch the Excluded Apps settings tab to fill the window ([5263803](https://github.com/lsjoberg/lurar/commit/5263803ef44cc23b09b151f40f761476ee62f759)), closes [#144](https://github.com/lsjoberg/lurar/issues/144)

## [0.10.0](https://github.com/lsjoberg/lurar/compare/v0.9.1...v0.10.0) (2026-06-12)


### Features

* three-way menu bar icon style — mark, volume, or both ([734254c](https://github.com/lsjoberg/lurar/commit/734254c768cac978d33240a1c90774dd9abb62b6))

## [0.9.1](https://github.com/lsjoberg/lurar/compare/v0.9.0...v0.9.1) (2026-06-10)


### Bug Fixes

* **editor:** unclip the editor window and fix sluggish slider drags ([ab68c19](https://github.com/lsjoberg/lurar/commit/ab68c195a211350c3ad0713f259bc0395535bdb8))

## [0.9.0](https://github.com/lsjoberg/lurar/compare/v0.8.0...v0.9.0) (2026-06-10)


### Features

* **menu-bar:** show output volume beside the brand mark (opt-in) ([ad6b05a](https://github.com/lsjoberg/lurar/commit/ad6b05ab00c332527b1a613e8f1b97a9925734e4))

## [0.8.0](https://github.com/lsjoberg/lurar/compare/v0.7.0...v0.8.0) (2026-06-08)


### Features

* **editor:** group preset metadata fields into a details card ([5a504b7](https://github.com/lsjoberg/lurar/commit/5a504b7dc4bcdbe534ac554a04f06edf7ec93a6d))

## [0.7.0](https://github.com/lsjoberg/lurar/compare/v0.6.0...v0.7.0) (2026-06-08)


### Features

* **devices:** opt-in auto-switch to newly connected output ([070bf99](https://github.com/lsjoberg/lurar/commit/070bf9900c7462bebe873dd93529a29343b4ce2a))
* **editor:** label header fields and extend preamp floor ([be40d4c](https://github.com/lsjoberg/lurar/commit/be40d4ccce4e7a7c90674dcde0f79df53758464d))

## [0.6.0](https://github.com/lsjoberg/lurar/compare/v0.5.3...v0.6.0) (2026-06-07)


### Features

* **menubar:** on/off toggles for crossfeed and loudness ([6a0ab68](https://github.com/lsjoberg/lurar/commit/6a0ab6892be6febbb78deb4c4c97c3c2fdbf18a0))


### Performance Improvements

* **ui:** pause spectrum/clip visualisers when the editor window is hidden ([20fc9a7](https://github.com/lsjoberg/lurar/commit/20fc9a742977f915326a0ac968b61066ca683897))

## [0.5.3](https://github.com/lsjoberg/lurar/compare/v0.5.2...v0.5.3) (2026-06-06)


### Bug Fixes

* **burn-in:** only count time while audio is actually playing ([beb9a9e](https://github.com/lsjoberg/lurar/commit/beb9a9e09affdca471d4facb7d8dbca37ceeff31))


### Performance Improvements

* **engine:** lengthen the diagnostic tick and give it timer slack ([647a99c](https://github.com/lsjoberg/lurar/commit/647a99cab2c72c9758190698f1e58760b0267726))

## [0.5.2](https://github.com/lsjoberg/lurar/compare/v0.5.1...v0.5.2) (2026-06-06)


### Performance Improvements

* **engine:** cut idle CPU by pinning halSR to device rate, cheaper SRC, 1:1 passthrough ([b151235](https://github.com/lsjoberg/lurar/commit/b15123501d6268376a3b1130100925ff78a72935))

## [0.5.1](https://github.com/lsjoberg/lurar/compare/v0.5.0...v0.5.1) (2026-05-20)


### Bug Fixes

* **ci:** pass GH_TOKEN to sign-appcast so /markdown renders notes ([bfa2a64](https://github.com/lsjoberg/lurar/commit/bfa2a6481325183e6bd0ca574ef5ba95df1d6e63))

## [0.5.0](https://github.com/lsjoberg/lurar/compare/v0.4.3...v0.5.0) (2026-05-20)


### Features

* **settings:** show installed version next to Check for Updates ([e01f49b](https://github.com/lsjoberg/lurar/commit/e01f49b1bce89f5877aa5530386c723b7b81fc57))
* **updater:** inline release notes in Sparkle update dialog ([1d6335a](https://github.com/lsjoberg/lurar/commit/1d6335a3e1b82eecdce72294782fa0f35cd231c5))

## [0.4.3](https://github.com/lsjoberg/lurar/compare/v0.4.2...v0.4.3) (2026-05-20)


### Bug Fixes

* **ci:** fall back through merge methods on appcast PR ([3a7ab04](https://github.com/lsjoberg/lurar/commit/3a7ab04c182fe72ddc664d15ab0ec1fa57c8f1d8))

## [0.4.2](https://github.com/lsjoberg/lurar/compare/v0.4.1...v0.4.2) (2026-05-20)


### Bug Fixes

* **ci:** use PAT for checkout so appcast push has a single auth header ([fb1100c](https://github.com/lsjoberg/lurar/commit/fb1100c1835dd0669f7faca6882c2e1ac32321f2))

## [0.4.1](https://github.com/lsjoberg/lurar/compare/v0.4.0...v0.4.1) (2026-05-20)


### Bug Fixes

* **ci:** PR-based appcast update instead of direct push to main ([fa9de88](https://github.com/lsjoberg/lurar/commit/fa9de88a3f5801625d413de265ea1e672f058019))

## [0.4.0](https://github.com/lsjoberg/lurar/compare/v0.3.0...v0.4.0) (2026-05-19)


### Features

* **ab:** show full preset label (with author/rig) in A/B results ([d5d76f7](https://github.com/lsjoberg/lurar/commit/d5d76f7621905ee6c176050991d2f16fbf7b804b))

## [0.3.0](https://github.com/lsjoberg/lurar/compare/v0.2.3...v0.3.0) (2026-05-19)


### Features

* **audio:** fade engine start, stop, app-quit, and 150 ms startup mute ([3a182ef](https://github.com/lsjoberg/lurar/commit/3a182ef0f52c1fed654ac55cc9eb69631f169d4b))
* **audio:** pin HAL Output sample rate, bridge tap rate with AudioConverter ([11340db](https://github.com/lsjoberg/lurar/commit/11340db22126e50454e3a817bf30f631cebddae6))
* **audio:** runtime diagnostics + fade-mute on output device rate change ([cdfb036](https://github.com/lsjoberg/lurar/commit/cdfb036617baba4b6ffae73ccd2c5ecadebd0fbf))
* **library:** nudge toward recommended measurement sources ([8a525c3](https://github.com/lsjoberg/lurar/commit/8a525c3368bfd1f887da6a75a402e5206cf0c7ee))
* **onboarding:** kickstart new users after consent with output + presets ([51bb009](https://github.com/lsjoberg/lurar/commit/51bb009a2bdfe19f193bb1ce06645af33d5e718f))
* **onboarding:** prefer recommended measurement sources ([aa61b9c](https://github.com/lsjoberg/lurar/commit/aa61b9cd56d91a02f9df3980897287bba59c633c))
* **onboarding:** split setup into output, preset, and overview pages ([570fce4](https://github.com/lsjoberg/lurar/commit/570fce4f692653b5bab55c97a65d8717a417d296))
* **prefs:** auto-follow system default output by default, as a switch ([485f9c6](https://github.com/lsjoberg/lurar/commit/485f9c68660439f193f036a7e370c5b42b05354c))
* **settings:** per-output burn-in counter ([558f59c](https://github.com/lsjoberg/lurar/commit/558f59cee536e19043b6e872c91e7068c2baab39))
* **ui:** gate menu-bar popover behind TCC consent ([7cb56ab](https://github.com/lsjoberg/lurar/commit/7cb56ab1478e0bfc584b95e632a9bb04fa4a9935))


### Bug Fixes

* **audio:** smooth track-change rebuilds with fade + skip-if-unchanged + HAL keep-alive ([f9e19a0](https://github.com/lsjoberg/lurar/commit/f9e19a051573ec118ad6d0b83dd258e013c2643f))
* **launch:** apply selected preset at autostart, not on first menu open ([97ffb14](https://github.com/lsjoberg/lurar/commit/97ffb1471abdf3fe5f405f08dfb1542902aab12c))
* **release:** let feat commits bump minor in pre-1.0 ([7469c6f](https://github.com/lsjoberg/lurar/commit/7469c6fd4c83a1e0cb3fa6b1457084eaf269c1a7))

## [0.2.3](https://github.com/lsjoberg/lurar/compare/v0.2.2...v0.2.3) (2026-05-18)


### Features

* **editor:** include parent source in the "Derived from" chip ([3e90a5d](https://github.com/lsjoberg/lurar/commit/3e90a5de2901d95f04f9b21f2f71d8e61a363655))
* **settings:** open Settings as a regular Window in the dock ([b028de8](https://github.com/lsjoberg/lurar/commit/b028de875027909207f5f15d46ee9ffe146b427b))
* **ui:** keyboard shortcuts + tooltips throughout, with ⌘/ cheat sheet ([d186c42](https://github.com/lsjoberg/lurar/commit/d186c4275dbdb36961ed687ea3a2c541898a09f4))


### Bug Fixes

* collapse oversized wide-feature cards on mobile ([161d42e](https://github.com/lsjoberg/lurar/commit/161d42e1e3c4eebbed619e88d15b9f669d39ac27))
* **eq:** use peaking-Q alpha for shelves so audio matches AutoEq + on-screen curve ([f995893](https://github.com/lsjoberg/lurar/commit/f995893330ba519c7b2310331b0f03457008aeb3))

## [0.2.2](https://github.com/lsjoberg/lurar/compare/v0.2.1...v0.2.2) (2026-05-17)


### Features

* **app:** show Lurar in the dock while a window is open ([9abb7da](https://github.com/lsjoberg/lurar/commit/9abb7da48558d10179825565736534324c90f98b))
* **editor:** channel-strip layout with drag-on-curve frequency ([63429ed](https://github.com/lsjoberg/lurar/commit/63429ed7c609da7816094a1165cf437d91e8d48b))
* **presets:** merge local + iCloud libraries when enabling sync on a second Mac ([f8980db](https://github.com/lsjoberg/lurar/commit/f8980dbc510dbb291a15f47cbfedc9d36978d274))


### Bug Fixes

* **presets:** replace non-existent NSFileCoordinator two-read API with sequential reads ([291c828](https://github.com/lsjoberg/lurar/commit/291c8288496cf1a8ab8cbf75bb3999a96fa1beaf))

## [0.2.1](https://github.com/lsjoberg/lurar/compare/v0.2.0...v0.2.1) (2026-05-17)


### Features

* **audio:** nudge when macOS default output changes mid-session ([612aca0](https://github.com/lsjoberg/lurar/commit/612aca09a96d5698ee3d7ff2f01cb4d0d05b3ccf))

## [0.2.0](https://github.com/lsjoberg/lurar/compare/v0.1.4...v0.2.0) (2026-05-17)


### ⚠ BREAKING CHANGES

* bundle identifier changes from se.linus.klang to app.lurar.Lurar. macOS treats the renamed binary as a new app — no existing installs to migrate, so TCC permissions reset, user defaults orphan, and preset libraries at `~/Library/Application Support/Klang/` are not carried over. The iCloud container was never registered with Apple, so no migration there either.

### Features

* auto-check permission and start engine on launch ([cc662b5](https://github.com/lsjoberg/lurar/commit/cc662b575b36bef2cbcaa3959a86ff93c1e9f83c))
* **docs:** add waveform-in-circle favicon ([542b693](https://github.com/lsjoberg/lurar/commit/542b69349122010c198b46fe4c136b8709125e5e))
* **docs:** restructure landing page to sell current features ([964980d](https://github.com/lsjoberg/lurar/commit/964980d0017214d229fae53f5f923691cfb1fa95))
* **menu:** group preset actions under the picker; icon-only bypass ([f22525c](https://github.com/lsjoberg/lurar/commit/f22525c33348a192ca35f54ba66a41dadc88fff1))
* rebrand app from Klang to Lurar ([3619d9d](https://github.com/lsjoberg/lurar/commit/3619d9d7b7f9c4af9cd014332c6b7f16c406be9d))


### Bug Fixes

* **audio:** hide Klang's own aggregate from the output picker ([3a37d95](https://github.com/lsjoberg/lurar/commit/3a37d95fb03ac10d20e34097efbfe8d1480722f5))
* **docs:** stop hero &lt;picture&gt; from 404-ing in dark mode ([502554a](https://github.com/lsjoberg/lurar/commit/502554ac76c0273741c04576b1d543fe795d4a5d))
* **menu:** surface remaining matches and clarify suggestion banner ([ba98011](https://github.com/lsjoberg/lurar/commit/ba980110237da26f73c2a5763d79218350096e74))
* **updater:** skip Sparkle auto-start when SUPublicEDKey is empty ([093db92](https://github.com/lsjoberg/lurar/commit/093db9234b86a1773dde4489a0e6facbe803bfe4))

## [0.1.4](https://github.com/lsjoberg/lurar/compare/v0.1.3...v0.1.4) (2026-05-17)


### Bug Fixes

* **ci:** bump release runner to Xcode 16.2 ([766b909](https://github.com/lsjoberg/lurar/commit/766b909a3a9509eba43f65c368fef5a771f44c57))

## [0.1.3](https://github.com/lsjoberg/lurar/compare/v0.1.2...v0.1.3) (2026-05-17)


### Bug Fixes

* **ci:** use PAT in release-please so downstream workflows fire ([6415703](https://github.com/lsjoberg/lurar/commit/6415703318ff8d44b2190805f99b44cfec151366))

## [0.1.2](https://github.com/lsjoberg/lurar/compare/v0.1.1...v0.1.2) (2026-05-17)


### Features

* add landing page and Sparkle appcast scaffolding ([8b4b884](https://github.com/lsjoberg/lurar/commit/8b4b8842a0a4bce561588a272bc68abe9bf3f5ea))
* integrate Sparkle and prepare project for Developer ID signing ([8b45a51](https://github.com/lsjoberg/lurar/commit/8b45a5103f6582596c7a33295edc856c7e8d0940))


### Bug Fixes

* **ci:** remove invalid secrets context use in step-level if ([ef4e3dc](https://github.com/lsjoberg/lurar/commit/ef4e3dc0c036e5a24c1ea98b8520864ae43e7042))
* **pages:** add .nojekyll to bypass Jekyll on Pages ([ff26098](https://github.com/lsjoberg/lurar/commit/ff26098a6f9b085c9d17582808688d49825f642d))
* **release-please:** drop component prefix from release tags ([173358e](https://github.com/lsjoberg/lurar/commit/173358e1d3abb70e6309b27f00c717eab3b46d25))

## [0.1.1](https://github.com/lsjoberg/lurar/compare/lurar-v0.1.0...lurar-v0.1.1) (2026-05-17)


### Features

* add landing page and Sparkle appcast scaffolding ([8b4b884](https://github.com/lsjoberg/lurar/commit/8b4b8842a0a4bce561588a272bc68abe9bf3f5ea))
* integrate Sparkle and prepare project for Developer ID signing ([8b45a51](https://github.com/lsjoberg/lurar/commit/8b45a5103f6582596c7a33295edc856c7e8d0940))


### Bug Fixes

* **ci:** remove invalid secrets context use in step-level if ([ef4e3dc](https://github.com/lsjoberg/lurar/commit/ef4e3dc0c036e5a24c1ea98b8520864ae43e7042))
* **pages:** add .nojekyll to bypass Jekyll on Pages ([ff26098](https://github.com/lsjoberg/lurar/commit/ff26098a6f9b085c9d17582808688d49825f642d))
