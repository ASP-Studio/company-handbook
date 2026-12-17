# app-001 — handover log

One short entry per finished stage, newest last.

## 2026-12-02 — Idea research — Market scout

Done:
- Three ideas researched: A spin wheel picker, B tape fraction calculator, C concrete bag calculator. Gate 1 + 2 packet drafted and sent.

Decisions made, and why:
- Recommend A, free with banner plus one-time remove-ads: largest demand, leaders weakened by aggressive ads and subscriptions.

Open problems:
- Play Store pages were blocked by the session network; figures come from search snapshots (some from 2025). No search-volume data.

Next stage needs to know:
- If A: list for adults and teens (not children), no trademarks ("Wheel of Fortune"), no gambling look or wording.

Files to read:
- apps/app-001/research.md, apps/app-001/gates/gate-1-2.md

## 2026-12-02 — Gate 1 + 2 — Coordinator

Done:
- Director answered "approved idea A". Status set to designing.

Decisions made, and why:
- Idea A, free with one banner ad plus one-time remove-ads; tester spend about $15.

Open problems:
- None.

Next stage needs to know:
- Designer: 2–3 options (main screen, spin action, store icon). Adults and teens, no gambling look (no coins, jackpots, casino styling), no trademarked names. Key selling point: no full-screen ads before spins, saved wheels free.

Files to read:
- apps/app-001/research.md (Idea A section), apps/app-001/gates/gate-1-2.md

## 2026-12-02 — Records merged — Coordinator

Done:
- A second session had started app-001 again and drafted a Team Maker packet. Director chose: "Keep Fair Spin, continue here". Team Maker files moved to `apps/idea-bank/`.

Decisions made, and why:
- Gate 1 + 2 approval for the spin wheel picker stands. The design stage runs in this session only.

Open problems:
- Whether the $25 Play account fee is already paid is not recorded; ask at the Design Gate.

Next stage needs to know:
- Same as the Gate 1 + 2 entry above.

Files to read:
- apps/app-001/research.md (Idea A), apps/app-001/gates/gate-1-2.md

## 2026-12-02 — Design — Designer

Done:
- Three options drawn (light and dark mode each): A Calm Teal (Spin button), B Warm Coral (tap the wheel), C Quiet Indigo (list plus floating Spin). Each has main screen, spin result and store icon, in `apps/app-001/design/option-a|b|c/` (PNG, plus icon.svg).
- Design Gate packet drafted: `apps/app-001/gates/design-gate.md`. Recommendation: A.
- Status set to design-gate; register updated; house style gets a placeholder lesson line until the Director answers.

Decisions made, and why:
- Soft colours only and no coins or gold, to avoid any gambling look. Single bottom banner as in the template.

Open problems:
- Director's choice pending. $25 Play account fee status still not recorded; ask at this Gate.

Next stage needs to know:
- After the answer: copy the chosen pictures to `design/chosen/`, record the answer word for word in status.md and decisions.md, update the house-style lessons line with what the Director liked or rejected, then Builder stage.

Files to read:
- apps/app-001/gates/design-gate.md

## 2026-12-02 — Design Gate — Coordinator

Done:
- Director answered "Approve B". Option B pictures copied to design/chosen/. House style lesson recorded.

Decisions made, and why:
- Option B, Warm Coral, as drawn (no mix). Director chose it over the recommended A.

Open problems:
- First-time users may not see that the wheel is the button: keep the "Tap the wheel to spin" line and make the centre "TAP" obvious; consider a gentle hint on first launch.
- Whether the $25 Play account fee is paid is still not recorded.

Next stage needs to know:
- Builder: build from app-template/ using design/chosen/ and the Idea A notes in research.md. One bottom banner only, no ad before a spin, no full-screen ads, wheels saved on the phone, dark mode, one-time remove-ads purchase.

Files to read:
- apps/app-001/design/chosen/, apps/app-001/research.md (Idea A), app-template/README.md

## 2026-12-02 — Build — Builder

Done:
- App built in `apps/app-001/app/` from the shared template, design B (Warm Coral). Working name in the app: "Fair Spin" (store title "Fair Spin: Wheel Picker" is for the listing stage).
- What it does: tap the wheel (centre "TAP") to spin, with the line "Tap the wheel to spin" always shown; the wheel turns about 4 seconds and stops on a random choice; the result slides up from the bottom with "Spin again" and "Remove it"; choices are coloured tags with "+ Add" (tap a tag to rename or remove it; "+ Add" stays open so several can be typed in a row); "My wheels" (list icon) holds several wheels (create, open, rename, delete; the last one cannot be deleted); all saved on the phone only; light and dark mode (follows the phone, or set in Settings); settings, privacy screen and remove-ads purchase come from the template. First start has one starter wheel, "Lunch ideas" (six food choices, as in the design).
- Ads: one small banner at the very bottom of the main screen only, none on the first launch, no full-screen ads, nothing before a spin (template behaviour, untouched). The result sheet sits above the banner, as drawn.
- First-launch hint: the TAP button pulses a few times until the first spin has happened (answers the open problem from the Design Gate).
- Fairness: the winner is drawn first, evenly, with the phone's secure random generator, and the wheel is then turned to stop inside that slice (never on a slice edge), so what is announced is always the slice under the pointer.
- Privacy policy written: `docs/privacy/app-001.md` (published address set in the app: .../privacy/app-001.html on GitHub Pages).
- Codemagic: workflows `app-001: check` and `app-001: release` added to `codemagic.yaml`.
- App icon: drawn from the approved `icon.svg` (all five launcher sizes).
- Libraries: no new ones. Same six as the template (material_ui, google_mobile_ads, in_app_purchase, shared_preferences, package_info_plus, url_launcher), all from Google or the Flutter team, all commercial-use licences (BSD-3-Clause or Apache-2.0).

Tested (in this cloud session, Flutter 3.50.1, the version pinned in codemagic.yaml):
- Code check: no issues.
- Automated tests: 51 passed, 0 failed. They include: every wheel size from 2 to 24 choices wins evenly (60,000 spins each, every choice within 6 standard deviations of its fair share) and the same with the real secure generator; the slice under the pointer is always the announced winner in every layout; the wheel stops well inside the slice; save and reopen keeps wheels, choices and the open wheel; deleted wheels stay deleted; damaged saved data falls back safely; screen tests open every screen (main, result sheet, add/edit choices, My wheels with create/switch/rename/delete, settings, privacy) and the largest-font small-phone run.
- Store screenshots: made locally and looked at (light and dark; main, result, My wheels) in `apps/app-001/app/test/screenshots/`. They match design B closely.

Not run:
- The Android test build (`flutter build apk`) and the real-phone behaviour: no Android toolkit in this container. Codemagic's `app-001: check` will run it. Ads, the purchase and the animation feel have therefore not been seen on a phone; Google Play's pre-launch report covers that later.

Changes from the design, and why:
- Buttons and backgrounds use the exact coral and cream colours from the pictures (Material's generated colours were browner). Dark mode uses the picture's orange.
- Tapping a tag opens a small edit box (rename or remove) instead of a delete cross, to keep tags clean as drawn. Not in the pictures: "My wheels" screen, edit box, empty-wheel look (grey wheel with "Add choices below").
- The back arrow is hidden on the main screen so the result sheet does not add one.
- Wheel text turns to stay upright on the left half; names longer than the slice are shortened with "...".

Decisions made, and why:
- Google Play app id chosen: `com.aspstudio.fairspin`. It can never change after the first upload, so the Coordinator should confirm it with the Director before the release stage.
- Limits: 24 choices per wheel, 24 letters per choice, 30 letters per wheel name, no duplicate choices (any letter case), at least 2 choices to spin. Keeps the wheel readable and the results unambiguous.
- Result sheet uses a bottom sheet that lives above the banner (not a pop-up over it), so the banner stays visible and untouched.

Known limitations:
- Equal chance for every choice only; no weights or "spin more than once" mode.
- No sound, no vibration.
- The slice text gets small with many choices (24 is the practical limit).
- The result sheet covers the lower part of the tags while it is open; swipe it down or tap the wheel to continue.
- The Remove ads entry shows "not available" in screenshots because Google Play is not reachable in tests (template behaviour).

Open problems:
- Director step: start the Codemagic build "app-001: check" on branch ccr-a7c5de6c-gyjxed (needs the Android build to pass).
- Real ad ids (`asp.admobAppId`, `releaseBannerAdUnitId`) are still empty on purpose; the release workflow refuses to build until they are filled (stage 8).
- Whether the $25 Play account fee is paid is still not recorded.
- Android is the only target; the `material_ui` package from the template was used as is.

Next stage needs to know:
- Checker: run the quality checklist. Look at the tap-target sizes, the first-launch pulse, and a long choice name on the wheel in the screenshots. Check that "Spin again" and "Remove it" are the only two actions in the sheet.
- Store and compliance: target age adults and teens (not a children's app); avoid gambling words (no "jackpot", "prize", "bet", "lucky"); no trademarked names in the title; privacy policy is at `docs/privacy/app-001.md`; the listing must state the real differences (no ads before a spin, no full-screen ads, wheels saved free, dark mode, pay once to remove the banner).

Files to read:
- apps/app-001/app/lib/wheel/ (core logic), apps/app-001/app/test/, apps/app-001/app/test/screenshots/


## 2026-12-02 — Build confirmed — Coordinator

Done:
- Director ran Codemagic "app-001: check" on branch ccr-a7c5de6c-gyjxed: "green". App id com.aspstudio.fairspin confirmed ("Id ok"). Status set to checking.

Open problems:
- $25 Play account fee still not recorded as paid.

Next stage needs to know:
- Checker: the Codemagic check passed, so analysis, tests and a test build are green in the cloud. Ads, purchase and real-phone feel are still unseen (pre-launch report later).

## 2026-12-02 — Check — Checker

Done:
- Checked the build against the quality checklist, the approved design (Option B), the charter rules and the privacy policy. Full results in `apps/app-001/store/check-results.md`.
- Re-ran here (Flutter 3.50.1, found at `/tmp/claude-0/fl/flutter`, not on the PATH): analysis clean; 51 automated and screen tests passed; store screenshots regenerated and identical to the committed ones.
- Store screenshots (light and dark, phone size) saved in `apps/app-001/store/screenshots/`.
- No app code changed. Status not changed. Nothing committed.

Decisions made, and why:
- No serious problem found, so not sent back to the Builder yet. Two small items are listed for the Builder (A and B below) and one rule needs confirming (C).

Open problems:
- A. Black outline around "New wheel" on My wheels (light and dark). Visible in store picture 3. Not keyboard focus; the source was not found. Replacing the floating button with a plain full-width button at the bottom removes it in the test. Changes the look, so Coordinator to decide. Picture 3 should be re-made after the fix.
- B. Pasta slice and tag text contrast: 3.18:1 (light) and 3.85:1 (dark) against 4.5:1 for small text. Minor; Builder to adjust in `lib/wheel/palette.dart`.
- C. "No ad before a spin": the banner shows on the main screen from the second launch, before the first spin, as in the approved picture. Read as "no full-screen or interrupting ad before a spin" it passes. Coordinator to confirm the wording with the Director before the listing text.
- Not checkable here: ads on a real phone, the Play purchase and ad-free survival, the pre-launch report (after upload), the live privacy page address (this session could not reach it), landscape.
- The $25 Play account fee is still not recorded as paid.

Next stage needs to know:
- Coordinator: read `store/check-results.md`. Decide A (Builder fix or accept), send B to the Builder, confirm C with the Director, then assemble the Gate 3 packet. Pass to Gate 3 only after the Coordinator is satisfied with A and B.
- Store and compliance (later): listing must state the real differences: one small banner on the main screen only (it can show before the first spin, as in the approved picture), no full-screen ads, wheels saved free, dark mode, pay once to remove the banner. Check the privacy page address from a browser.

Files to read:
- apps/app-001/store/check-results.md, apps/app-001/store/screenshots/

## 2026-12-02 — Check follow-up — Coordinator

Done:
- Fixed checker items A (test-picture shadow outline) and B (Pasta contrast). Settled C: bottom banner on the main screen meets "no ad before a spin". Screenshots re-made; 51 tests pass.

Next stage needs to know:
- Store and compliance: listing may promise "no full-screen ads, no ad before a spin, every wheel free, dark mode, wheels saved on the phone". Screenshots in store/screenshots/. App id com.aspstudio.fairspin. Play account fee paid; tester spend about $15–20.

## 2026-12-02 — Store and compliance — Store and compliance

Done:
- Wrote `store/listing.md` (title "Fair Spin: Wheel Picker", 23 chars; short 71; full about 2,190), `store/play-answers.md` (privacy URL, app access, ads, target audience 13+, advertising ID, Data safety, content rating, other forms, in-app product), `store/production-access-answers.md` (early draft with [FILL] blanks for stage 10).
- Fixed `docs/privacy/app-001.md`: ad data listed in full (ad ID and device IDs, approximate location, ad interactions, crash and performance data), no full-screen ads, Android backup note, audience wording, purchase note.
- Made `store/icon-512.png` from the approved icon.svg (design/chosen/store-icon.png is a preview sheet, not uploadable) and `store/feature-graphic-1024x500.png` (new, simple).
- Drafted `gates/gate-3.md`. Status set to gate-3, register updated.

Decisions made, and why:
- Keep "Fair Spin: Wheel Picker". Search found no exact match; close names are other developers' "Spin the Wheel - Fair Picker" and "Spin the Wheel: Random Choice". Alternative if wanted: "Fair Spin: Decision Wheel".
- Audience: 13-15, 16-17, 18+. Category: Tools.
- Tester service: Testers Community, $15, 15 testers (search on 2 Dec still showed $15; refund wording varies by page). Others in `company/budget.md`.

Open problems:
- Google's help pages and tester sites could not be opened (network); policy checklist done from knowledge; prices only via search results. Data safety table must be compared with Google's current AdMob disclosure guide when filling the form.
- Privacy page live address not checked (Director to open it).
- Director to supply: contact email, remove-ads price (suggest $2.99), approval.
- `store/privacy-policy.md` not created; the published policy is `docs/privacy/app-001.md` (single source, avoids two copies).
- Remove-ads product `remove_ads` must be created and Active in Play Console. AdMob ids still empty (stage 8 release).

Next stage needs to know:
- After approval: Director guide (Play Console forms, create the product, tester order). Release stage needs real AdMob ids and Play upload. Fill production-access answers at stage 10 from real test dates and feedback.

Files to read:
- apps/app-001/gates/gate-3.md, apps/app-001/store/play-answers.md

## 2026-12-02 — Gate 3 — Coordinator

Done:
- Director: "Approve, $2.99, keep Fair Spin: Wheel Picker". Status set to releasing.

Decisions made, and why:
- Name Fair Spin: Wheel Picker; remove_ads at $2.99 one time; testers: Testers Community, $15 (recommended in the packet; Director to read refund terms first).

Open problems:
- PR #4 must be merged so the privacy page goes live before submission. Real AdMob ids still empty.

Next stage needs to know:
- Release: prepare the release build and a numbered Director guide (templates/director-steps.md) covering: merge PR #4 and check the privacy page; create the app in Play Console; AdMob account and app/banner ids; store listing from store/listing.md and answers from store/play-answers.md; remove_ads product at $2.99; Codemagic release build; upload to closed testing; order testers.

Files to read:
- apps/app-001/store/, apps/app-001/gates/gate-3.md, codemagic.yaml, app-template/README.md

## 2026-12-02 — Release preparation — Release

Done:
- Wrote the Director's guide in 11 parts: `apps/app-001/release/director-steps.md` (merge privacy pull request, AdMob app and banner, Play app, store listing, policy forms, remove_ads product, Codemagic release build, closed testing upload, testers list, tester service order, pre-launch screenshot).
- Wrote `apps/app-001/release/release-notes.md`: version 1.0.0, release notes "First release".
- No repository code changed. AdMob ids are still empty in `lib/app_config.dart` and `android/gradle.properties`, as intended. Nothing committed or pushed.
- Status and register updated.

Decisions made, and why:
- The guide uses the AdMob app as "not listed on a store" at first, because the Play app does not exist yet; link later if AdMob asks.
- Remove-ads product step is placed before the upload, with a note that Play may need an uploaded build first, and a fallback to return after Part 8.

Open problems:
- The privacy page is not live. PR #4 (merged 2 Dec) only held the research and design. Branch ccr-a7c5de6c-gyjxed has 30 commits that are not on main, including `docs/privacy/app-001.md`. A new pull request from this branch to main is needed before Part 1 of the guide can be done. Not opened here.
- The GitHub Pages address was not checked (the proxy refuses the Pages API), so it is unknown whether the page is served from the path used.
- AdMob ids: needed from the Director (Part 2). After they arrive, the Coordinator must put them in the two files and push the branch before the Codemagic release run, because Codemagic builds from the branch.
- Release build check: `release_config_check` will refuse to build until the ids are in. This is expected.
- Play requirements not confirmed (could not open Google's help pages): payments profile before creating the in-app product, and whether the product needs an uploaded build first. The guide covers both as possible blockers.
- Testers Community refund wording: the Director reads it before paying (Part 10).
- Play data safety table: the Director compares it with Google's AdMob disclosure guide before submitting (Part 5).

Next stage needs to know:
- Coordinator: open the pull request from ccr-a7c5de6c-gyjxed to main (privacy page), send its link to the Director, and tell the Director which part is next.
- Coordinator: when the Director sends the two AdMob ids, fill `asp.admobAppId` in `android/gradle.properties` and `releaseBannerAdUnitId` in `lib/app_config.dart`, commit, and push the branch. Then ask the Director to run "app-001: release" on that branch.
- Release (later): after the upload, ask for the pre-launch report screenshot about a day later (Part 11), then record the closed testing date in status.md and calculate the production date (14 days with at least 12 testers opted in).

Files to read:
- apps/app-001/release/director-steps.md, apps/app-001/release/release-notes.md, apps/app-001/store/play-answers.md, apps/app-001/store/listing.md

## 2026-12-02 — Release Part 1 — Coordinator

Done:
- PR #5 merged into main. Director: "privacy page is live" (asp-studio.github.io/company-handbook/privacy/app-001.html).

Next stage needs to know:
- Waiting for Part 2: the Director pastes the AdMob App ID and banner Ad unit ID; Coordinator fills them into the app, pushes, then the Director runs the release build (Part 7).

## 2026-12-02 — Release Part 2 — Coordinator

Done:
- Director created the AdMob app and banner (screenshot). Real ids filled in: app id in android/gradle.properties, banner id in lib/app_config.dart. Release config check passes locally; analysis clean; 51 tests pass.

Next stage needs to know:
- Codemagic "app-001: release" must run on branch ccr-a7c5de6c-gyjxed (main does not have the ids until the next merge).

## 2026-12-02 — Monetization change — Coordinator

Done:
- Play Console required a Google Payments merchant account for one-time products. Director chose "option B": ads only for now.
- App: hasRemoveAdsPurchase switched off (settings show no purchase); privacy screen line made conditional; test added. Analysis clean; tests pass.
- Listing full description, privacy policy and content-rating answer (digital purchases: No) updated.

Open problems:
- Director must re-paste the full description and change "Digital purchases" to No in the content rating. Privacy policy change goes live only after the next merge to main.

Next stage needs to know:
- To bring the purchase back later: merchant account, switch on hasRemoveAdsPurchase, restore listing and privacy text, create remove_ads.

## 2026-12-02 — Release build fix — Coordinator

Done:
- First "app-001: release" run failed: Android's release-only lint pass crashed inside the purchase library (a Java 21 function was missing on Java 17). Fix: Codemagic now uses Java 21, and the release-only lint pass is switched off in app-001 and in the template. Analysis and tests still run in the check workflow.

Next stage needs to know:
- Director re-runs "app-001: release" on branch ccr-a7c5de6c-gyjxed. If it fails again, read the log before another run.

## 2026-12-03 — Upload to closed testing — Coordinator

Done:
- Director rolled out the first release to the closed testing track (countries: all; email list with the Director's own account). Monthly milestone reached.

Open problems:
- Testers not yet ordered (Part 10, Testers Community, about $15; Director checks refund terms first). Pre-launch report expected about a day after upload (Part 11).

Next stage needs to know:
- The 14-day clock starts when at least 12 testers have opted in. Record that date; the earliest production-access application is 14 days later. Draft answers: store/production-access-answers.md.

## 2026-12-10 — Crash on launch reported — Coordinator

Done:
- Testers Community reports that both Even Grid and Fair Spin crash on launch. Both come from the same template, so the cause is likely shared and release-only (the check workflow only builds a debug app, so a release-only crash would not show up there). The release build could not be reproduced in the cloud session: Android's download host is blocked.
- Suspect, not confirmed: release shrinking (R8) removing classes that a library looks up by name at startup. shared_preferences_android 2.5.5 (via jni 1.2.1) is one candidate; its own changelog mentions an earlier release-only startup crash of this kind.

Open problems:
- Need the crash details from Play Console (Android vitals, Crashes and ANRs; or the pre-launch report's stability section) for both apps. The 14-day test cannot count while the app crashes.

Next stage needs to know:
- After the fix: new release build (next version code) for both apps, upload to the same closed-testing tracks, then the Director tells Testers Community. Consider adding a release-mode build to the check workflow so this is caught before upload.

## 2026-12-10 — Crash cause found and fixed — Coordinator

Done:
- Stack trace from Play Console: startup crash "Failed to create an instance of androidx.work.impl.WorkDatabase" (WorkManager, pulled in by Google's ad library). Release code shrinking (R8) removed the database class that is created by name at startup. Check builds are not shrunk, so they worked.
- Fix in the template and both apps: shrinking switched off for release builds. Version name 1.0.1. Tests still pass. Not verifiable here (no Android tools); confirmed only once testers open the new version.

Next stage needs to know:
- Director runs the release workflow on branch ccr-c37e9647-zahzno, uploads the new bundle to the same closed-testing track (release notes "Fixes a crash on start."), then tells Testers Community. Watch Crashes and ANRs for a day after.

## 2026-12-10 — Version 1.0.1 uploaded — Coordinator

Done:
- Director uploaded version 1.0.1 (crash fix) of both apps to their closed-testing tracks.

Open problems:
- Not yet confirmed that the crash is gone: check Crashes and ANRs a day after testers update. Testers Community must be told the fix is out. The 14-day count should be confirmed with the opted-in tester count after the fix.

Next stage needs to know:
- If a new crash appears, get its stack trace the same way (Android vitals, Crashes and ANRs, "Caused by" lines).

## 2026-12-12 — Closed test, tester reports — Coordinator

Done:
- Director sent the Testers Community feedback report and template production answers. Summary saved in store/tester-feedback.md. No crashes or bugs found; four suggestions (store description keywords, Rate option, Share option, exit confirmation on Back).
- Production answers draft corrected: it still mentioned the remove-ads purchase (dropped on 2026-12-02).

Open problems:
- Opted-in tester count and pre-launch report still not seen.
- Template answers claim changes that were not made; not to be used as they are.

Next stage needs to know:
- Proposed to the Director: small update before applying (Rate and Share in Settings as plain links, no new data collected; new store description). Skip the exit pop-up (Android's own guidance advises against it). Needs a Director yes before the builder starts. If approved: Builder, then Director runs the release build and uploads to closed testing; the 14-day clock does not restart.

## 2026-12-12 — Rate and Share update — Builder

Done:
- Settings now has a "Support" section with "Rate this app" (opens the Play Store page in the Play app, or in the browser if that fails) and "Share this app" (Android share sheet with a short text and the store link). Version is 1.0.1.
- New library: share_plus 13.3.1 (BSD-3, maintained by the Flutter Community team). No data collected; the privacy policy and data-safety answers are unchanged.
- Added a <queries> entry for market:// and https links in the Android manifest. Added tests in test/settings_links_test.dart.

Decisions made, and why:
- No in-app review prompt and no exit pop-up, as approved.

Open problems:
- Flutter is not installed in this session, so analyze and tests were NOT run. Run "app-001: check" in Codemagic before the release build. pubspec.lock will be refreshed by that run.

Next stage needs to know:
- Director runs "app-001: release", then uploads to closed testing; the 14-day clock does not restart.

Files to read:
- apps/app-001/app/lib/screens/settings_screen.dart

## 2026-12-13 — Store description saved — Coordinator

Done:
- Director saved the new short and full description in Play Console (menu is now Grow users › Store presence › Store listings).

Next stage needs to know:
- Still waiting for: "app-001: check" and "app-001: release" on branch ccr-3d573055-hjbujh, upload of 1.0.1 to closed testing, opted-in tester count, pre-launch report.

## 2026-12-13 — Version 1.0.1 uploaded — Coordinator

Done:
- Codemagic "app-001: check" green on ccr-3d573055-hjbujh; release build uploaded to closed testing; Play review of the release and listing pending.
- Production answers: 1.0.1 upload date filled in (13 December 2026).

Open problems:
- Opted-in tester count and pre-launch report still not seen.
- Branch ccr-3d573055-hjbujh not yet merged to main (pull request needed).

Next stage needs to know:
- After review passes: Director tries Rate and Share on the phone. Around 2026-12-17: confirm 14 days with 12+ testers, finish the [FILL] items in production-access-answers.md, then guide the Director through the application.

## 2026-12-13 — Pull request #10 merged — Coordinator

Done:
- Director merged PR #10 (version 1.0.1, new store description, records) into main.

Next stage needs to know:
- Waiting for: opted-in tester count, pre-launch report, Director's phone test of Rate and Share after Play review. Production application around 2026-12-17.

## 2026-12-14 — Tester count — Coordinator

Done:
- Dashboard: 12 testers opted in, 10 days continuous. Release 4 (1.0.1) approved and live on closed testing 2026-12-14.

Open problems:
- Exactly 12 testers: no margin. If one leaves, the requirement may not be met. Director to watch the count.
- Pre-launch report still not seen; phone test of Rate and Share pending.

Next stage needs to know:
- Apply when the Dashboard shows 14 of 14 days (expected about 2026-12-18). Fill section 3 of production-access-answers.md from the Dashboard then.

## 2026-12-14 — Pre-launch report — Coordinator

Done:
- Play Console shows no pre-launch report for either build ("Upload artifacts to generate pre-launch reports"). Report settings page has no on/off switch visible; defaults are fine (no login needed). Cause unknown; not pursued further, it is not required for the production application.
- Replacement check: Android vitals crash data from the 12 testers (Director to send a screenshot). Tester service report: no crashes.

Next stage needs to know:
- In the production answers (section 9) say honestly that no pre-launch report was generated, and cite the tester report and Android vitals instead.

## 2026-12-14 — CRASH found in Android vitals — Coordinator

Done:
- Android vitals (last 28 days): one crash issue, "androidx.startup.StartupException.<init>", type Crash, version 2 (1.0.0), 17 affected users, 401 events, from 4 Dec to 13 Dec. Data last updated Sunday 10:00, so 1.0.1 (live 14 Dec) is not yet covered.
- StartupException means one of the components Android starts automatically before the first screen failed: a crash at app launch. Stack trace not yet seen. Top frame shown as "ha", which suggests shrunk (obfuscated) release code.

Open problems:
- Tester service report said "no crashes"; Android vitals contradicts it. Do not cite the tester report as evidence of stability.
- Production application on hold until the crash is understood and fixed, even if 14 of 14 days is reached.

Next stage needs to know:
- Need the full stack trace (Director clicks the issue's arrow and screenshots the stack trace, including any "Caused by" lines). Then Builder fixes, Director runs check + release, uploads 1.0.2. The 14-day clock is not reset by new builds.

## 2026-12-14 — Launch crash fix (1.0.2) — Coordinator

Done:
- Stack trace: WorkManager (brought in by the ads library) starts at launch and Room fails with "Failed to create an instance of androidx.work.impl.WorkDatabase". Cause: the release build's code shrinker (R8) removed the constructor Room creates by reflection. Debug builds and tests do not shrink, so the check workflow could not catch it.
- Fix: android/app/proguard-rules.pro keeps RoomDatabase subclasses' constructors and WorkDatabase_Impl; build.gradle.kts release block uses it. Version 1.0.2. Same fix put in app-template and app-002 (app-002 uses the same ads library and is likely affected too).
- Not verified here (no Flutter or Android SDK in this container).

Next stage needs to know:
- Director runs "app-001: check" and "app-001: release", uploads 1.0.2 to closed testing, then confirms the app opens on their phone. Watch Android vitals for a few days: the crash should stop for 1.0.2.
- Production answers section 9 must say honestly: a launch crash was found in Android vitals and fixed in 1.0.2.

## 2026-12-15 — Version 1.0.2 uploaded — Coordinator

Done:
- Release 5 (1.0.2, launch crash fix) sent for review on the closed testing track. Managed publishing is off, so it goes live as soon as Google approves.

Next stage needs to know:
- After approval: Director confirms the app opens on their phone and tries Rate and Share. 2-3 days later: Android vitals screenshot; the crash must not appear for 1.0.2. Then finish the production answers (section 3 from the Dashboard, section 9 with the crash and fix) and guide the application.
- Pending: app-002 Android vitals check for the same crash.

## 2026-12-17 — Waiting on Director checks — Coordinator

Done:
- Production answers question 9 drafted (crash found in Android vitals, fixed in 1.0.2; tester suggestions taken). One [FILL] left there for the 1.0.2 crash-free evidence.

Next stage needs to know:
- Waiting for: (1) Google approved release 5 (1.0.2)? (2) app opens on Director's phone, Rate and Share work; (3) Dashboard days count (14 of 14 expected about 2026-12-18); (4) Android vitals screenshot, about 2026-12-18 or later, showing no crash for 1.0.2. Then fill sections 1-3 and 9 and write the application guide.

## 2026-12-17 — 1.0.2 approved — Coordinator

Done:
- Director: "Approved and opens". Release 5 (1.0.2) live on closed testing; app starts on Director's phone.

Next stage needs to know:
- Still waiting for: Rate and Share tried on the phone; Dashboard 14 of 14 days with 12 testers still in (about 2026-12-18); Android vitals screenshot showing no crash for 1.0.2 (about 2026-12-19). Then fill sections 1-3 and 9 and write the application guide.

## 2026-12-17 — Android vitals screenshot — Coordinator

Done:
- Director sent screenshots. Crashes and ANRs chart (last 14 days, 4-18 Dec): heavy crashing 4-12 Dec (up to 16 events in a burst, several users); from 13 Dec only small blips (1-3 events, 1 user), still present on 16 and 17 Dec.
- Releases page: 5 (1.0.2) available to testers since 15 Dec, full rollout, but install base 0.00%. Testers may still be on 1.0.0 or 1.0.1, so the recent blips cannot be tied to a version yet.

Open problems:
- Not yet shown that 1.0.2 is crash-free. Need the issue list under the chart, filtered to version 5 (1.0.2), once its install base is above zero.

Next stage needs to know:
- Production application stays on hold until vitals show no crash for 1.0.2 with testers actually on it.

## 2026-12-17 — Crash continues in 1.0.1 — Coordinator

Done:
- Vitals issue list (data updated Thursday 10:00): StartupException on 2 (1.0.0): 18 users, 412 events, last 26 h ago. NEW: StartupException on 4 (1.0.1): 5 users, 20 events, last 15 h ago, top frame "ja". Nothing listed for 5 (1.0.2), but its install base is 0.00%, so that proves nothing yet.
- Concern: 1.0.1 was already built with code shrinking off (isMinifyEnabled = false, still so in 1.0.2). So the R8 explanation does not fit the 1.0.1 crash, and the 1.0.2 keep rules have no effect while shrinking is off. 1.0.2 is likely to crash the same way. The obfuscated frames ("ha", "ja") probably come from Google's ads library, which ships pre-obfuscated ("Possibly SDK-related" label).

Open problems:
- Real cause unknown. Need the full stack trace of the 1.0.1 issue, with all "Caused by" lines.

Next stage needs to know:
- Production application on hold. Builder fixes from the 1.0.1 trace; app-002 likely affected the same way.

## 2026-12-17 — Real cause of the launch crash; version 1.0.3 — Coordinator

Done:
- Director pasted the 1.0.1 (version 4) stack trace: same WorkDatabase failure as 1.0.0. The obfuscated class name "ja" proves code shrinking (R8) ran in that build.
- Root cause found: Flutter's build tool switches shrinking ON for every release build unless the app switches it off. The Dec 10 fix (isMinifyEnabled = false) was on branch ccr-c37e9647-zahzno; version 3 was built from it and has no crashes in vitals. Version 4 (Rate and Share) and version 5 (1.0.2) were built from branch ccr-3d573055-hjbujh, which never had that fix, so shrinking was back on. 1.0.2 adds keep rules, but Room and WorkManager already ship similar rules and still crashed, so 1.0.2 is not trusted.
- This branch (based on main) has shrinking off. Version 1.0.3 prepared from it. Release notes added.
- Guard added to codemagic.yaml: every release build now stops with a clear message if the app does not switch shrinking off.
- Not verified here (no Flutter or Android SDK in this container).

Next stage needs to know:
- Director runs "app-001: check" then "app-001: release" on branch claude/focused-allen-g3ga9l, uploads 1.0.3 to closed testing (release notes in release/release-notes.md), tells Testers Community.
- After 2-3 days: vitals filtered to 1.0.3 must show no crash, with a non-zero install base. Then the production application.
- app-002: check which branch each upload came from and its vitals by version; probably the same problem.
- Lesson: always build releases from a branch that contains main.

## 2026-12-17 — 1.0.3 uploaded (version code 6) — Coordinator

Done:
- Director uploaded version code 6 (1.0.3) to closed testing. Play Console showed 2 warnings, no errors: "significantly increases the size" and "no deobfuscation file". Both are expected and confirm code shrinking is off in this build. Safe to ignore.

Next stage needs to know:
- Director sends for review, tells Testers Community, then tests open, Rate and Share on the phone. Vitals for 1.0.3 after 2-3 days.
