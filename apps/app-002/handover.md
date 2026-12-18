# app-002 — handover

One short entry per finished stage, newest last.

## 2026-12-04 — Idea research — Market scout

Done:
- Three puzzle game ideas researched: A binary grid (two-colour balance puzzle), B bridges between islands, C picture grid (nonogram type). Gate 1 + 2 packet drafted.

Decisions made, and why:
- Recommend A, free with one banner ad only: growing demand (LinkedIn "Tango"), no clear Android leader, easiest to generate and prove unique-solution puzzles. Rewarded hint ad deferred; paid/remove-ads blocked by the merchant-profile decision of 2026-12-02.

Open problems:
- Play Store and trackers blocked by the session network; figures are search snapshots and estimates. No search-volume data. Logic puzzle leaders are rated 4.4–4.8 (above the usual 4.3 guide).

Next stage needs to know:
- Target audience 18+ (or 13+), adult look, no mascots. Never use Binairo, Takuzu, Binero, Tango, Picross in the name. Banner must not cover the grid. Plan real-phone gameplay testing as well as solver tests.

Files to read:
- apps/app-002/research.md, apps/app-002/gates/gate-1-2.md

## 2026-12-05 — Gate 1 + 2 — Coordinator

Done:
- Director approved idea A after five questions (all recorded in status.md).

Decisions made, and why:
- Binary grid puzzle, unlimited generated puzzles at five sizes, exactly one solution each. No daily puzzle.
- Back (undo, unlimited), forward (redo) and reset; reset asks "Start this puzzle again?" first and keeps the fixed starting cells and the stopwatch.
- No repeat of a played puzzle at a size until all puzzles of that size are solved (fingerprint list kept on the phone only).
- Banner ad plus "watch an ad for a hint", 1 ad = 1 hint. No purchases.

Open problems:
- Second AdMob ad unit (rewarded) needed from the Director at release.

Next stage needs to know:
- Grid sizes suggested 6, 8, 10, 12, 14 (check 14 × 14 is tappable on a phone).
- Defaults: optional stopwatch with best time per size (can be hidden); "check for mistakes" free and marks wrong cells (Director "option 1"); offline, the hint button says hints need internet. Adult, calm look; no mascots; banner and buttons away from the grid. Never use Binairo, Takuzu, Binero, Tango, Picross in the name.

Files to read:
- apps/app-002/status.md, apps/app-002/research.md (Idea A section only)

## 2026-12-05 — Design options — Designer

Done:
- Three options drawn as SVG (main screen, check-for-mistakes result, reset confirmation, store icon) in apps/app-002/design/option-a, option-b, option-c. Gate packet drafted.

Decisions made, and why:
- A Calm Teal (light, circle and diamond, size chips on top; recommended), B Ink and Paper (dark, dot and ring, size drop-down), C Warm Dusk (light cream, triangle and circle, round buttons in bottom panel). Every tile state has a shape plus colour, for colour-blind players.
- Proposed sizes 4, 6, 8, 10, 12: 14 x 14 tiles are only about 23 to 27 dp, too small to tap. Keeping 14 would need pinch-to-zoom.

Open problems:
- Director must confirm the size set and choose an option. Mock-up puzzles are not real solved grids.

Next stage needs to know:
- After the choice: copy chosen files to design/chosen/, add lessons to style/house-style.md, record the answer word for word in status.md. Rewarded hint needs a second AdMob ad unit.

Files to read:
- apps/app-002/gates/design-gate.md

## 2026-12-05 — Design Gate — Coordinator

Done:
- Director answered "Approve A. approve 4, 6, 8, 10 and 12 tiles per side". Option A copied to design/chosen/. Lesson added to style/house-style.md. Decision recorded.

Decisions made, and why:
- Option A, Calm Teal. Grid sizes 4, 6, 8, 10, 12 (14 dropped: tiles too small to tap).

Open problems:
- Mock-up puzzles are not real grids; the builder's generator must make real ones with exactly one solution.

Next stage needs to know:
- Build from app-template/. Features fixed at Gate 1 + 2 (see status.md Idea row and the earlier Coordinator entry): undo, redo, reset with confirmation, free check for mistakes, rewarded hint (1 ad = 1 hint; offline message), hideable stopwatch with best time per size, no repeat until a size is exhausted, banner clear of grid and buttons. Light and dark versions. Second AdMob ad unit (rewarded) comes from the Director at release.

Files to read:
- apps/app-002/status.md, apps/app-002/design/chosen/, apps/app-002/gates/design-gate.md

## 2026-12-05 — Build — Builder

Done:
- App built in apps/app-002/app/ from the template: five sizes (4, 6, 8, 10, 12), every puzzle proved to have exactly one solution by a complete search, made on a background thread. Unlimited undo and redo, reset with confirmation (one undoable step; keeps fixed tiles and stopwatch), free check (red frame and cross), hint by rewarded ad (offline: "Hints need an internet connection"), hideable stopwatch with best time per size, no-repeat list per size, saved game restored after closing, light and dark. Banner sits below the buttons. No purchases (switch off, as app-001).
- Workflows "app-002: check" and "app-002: release" added to codemagic.yaml. Release also refuses to build while the rewarded ad id is empty. Privacy policy written (docs/privacy/app-002.md, goes live after merge to main). Icon made from design/chosen/store-icon.svg.
- Here: analysis clean, 95 tests pass, 1 skipped (store screenshots, made by Codemagic; sample pictures are in test/screenshots). Flutter 3.50.1 was installed inside this cloud container only. No Android build possible here (no Android SDK): the Codemagic check must confirm it.

Decisions made, and why:
- App id com.aspstudio.evengrid, NEEDS DIRECTOR CONFIRMATION (never changeable after first upload). Display name "Even Grid"; the store name "Even Grid: Binary Logic" is a listing matter.
- Played puzzles are recorded when they are shown (not only when solved), so an abandoned puzzle is not repeated either. A size counts as used up only if 30 tries in a row hit played puzzles; the list then restarts and the player is told. At most 4000 codes kept per size.
- Results of "Check", the ad notice and similar notes appear in a line under the grid (not a pop-up), so they never cover the buttons. A confirmation appears before the ad ("Watch an ad for a hint?"), and before a new size replaces an unfinished puzzle.
- Hint fills in a tile the rules force when one exists, otherwise any empty tile; a full board with a wrong tile gets that tile corrected.

Open problems / limits:
- Real AdMob ids are empty: banner (appId and unit) and a second, rewarded unit are needed from the Director at release. Test ids only until then.
- No difficulty levels; about 40 percent of tiles are given. Undo history is lost if the app is closed (tiles and time are kept). 12 x 12 tiles are about 27 dp on narrow phones (as noted at the Design Gate); needs a real-phone look in the pre-launch report and by the Director.
- Rewarded-ad code (consent, loading, offline) cannot be tested without a phone; screen tests use a stand-in. Check on the Director's Android phone with test ads.

Next stage needs to know:
- Director starts "app-002: check" on this branch; when green, move status to checking. Checker: walk quality.md; real-phone play of all five sizes, dark mode, hint with and without internet.

Files to read:
- apps/app-002/app/README.md (notes at the bottom), apps/app-002/status.md

## 2026-12-05 — Build confirmed — Coordinator

Done:
- Director confirmed the app id ("Id ok": com.aspstudio.evengrid) and reported the Codemagic "app-002: check" run "green". Status moved to checking.

Next stage needs to know:
- Checker runs next (quality checklist, screenshots), then Store and compliance (listing, privacy policy review, policy answers, Gate 3 packet). The privacy policy draft is already at docs/privacy/app-002.md.

## 2026-12-05 — Check — Checker

Done:
- Re-ran analysis (no issues) and tests here: 95 passed, 0 failed, 1 skipped (screenshot test). Screenshot test re-run: pictures identical to the committed ones.
- Walked the quality checklist. Report: apps/app-002/store/check-report.md. No serious problem.
- Store screenshots (phone, light and dark, 6 pictures) copied to apps/app-002/store/screenshots/.

Decisions made, and why:
- Pass on to Store and compliance. Grid tiles at 10 and 12 per side are below the 48 dp guide, but the Director approved those sizes at the Design Gate, so this is recorded, not sent back.

Open problems:
- Minor: undo and redo history is lost when the app closes (tiles and time are kept).
- Minor: reset and check wording differs slightly from the design mock-ups (see report).
- Privacy policy link is not live until the merge to main; the Store stage must check it.
- Real-phone checks still open: real rewarded ad with and without internet, banner placement, large phone, touch.
- Pre-launch report line: after upload to closed testing.

Next stage needs to know:
- Store and compliance: listing, privacy policy check after merge, policy answers, Gate 3 packet. Include the real-phone checklist for the Director.

Files to read:
- apps/app-002/store/check-report.md, apps/app-002/store/screenshots/

## 2026-12-05 — Store and compliance — Store and compliance

Done:
- Wrote `store/listing.md` (title "Even Grid: Binary Logic", 23 chars; short 74; full about 2,500), `store/play-answers.md` (privacy URL, app access, ads incl. rewarded, target audience 13+, advertising ID, Data safety, content rating as Game, other forms).
- Reviewed `docs/privacy/app-002.md`: already accurate for banner + rewarded ads, no purchases, no accounts; one change (offline sentence now says everything except ads works offline, and the Hint button says hints need a connection). It stays the single published policy; no separate `store/privacy-policy.md` (same as app-001).
- Made `store/icon-512.png` and `store/feature-graphic-1024x500.png` from `design/chosen/store-icon.svg` (drawn with a small image script, since no SVG converter is installed; shapes and colours copied from the SVG).
- Drafted `gates/gate-3.md`. Status set to gate-3, register updated.

Decisions made, and why:
- Category Games > Puzzle, audience 13-15, 16-17, 18+, content-rating category Game. No new charter decision recorded: games were brought forward by the Director at cycle start.
- No purchases anywhere: no merchant account, "digital purchases" No.
- Tester service: Testers Community, $15 for 15 testers (`company/budget.md`, prices of 30 Nov, unchanged).

Open problems:
- Google's help pages, Play search and tester sites not opened from here: policy checklist done from knowledge; name not searched on Play.
- Privacy page not live until the merge to main; Director to open it.
- Director to supply: contact email, approval. Real AdMob ids (banner and rewarded) still empty (release stage).
- Real-phone items from the Checker: rewarded ad with and without internet, banner placement, large phone and 12 x 12 touch, play a few puzzles at each size.

Next stage needs to know:
- After approval: Release stage prepares the Director guide (merge, AdMob banner and rewarded units, Play app, forms from play-answers.md, no product, Codemagic release build, closed testing upload, testers). Fill `production-access-answers.md` at stage 10.

## 2026-12-05 — Gate 3 read-through — Coordinator

Done:
- Read the Gate 3 packet, icon and feature picture. Corrected the privacy line: no pull request to main exists yet; one is opened after the Director approves Gate 3 (as with app-001, the privacy page goes live only after that merge). Confirmed the check run keeps a test install file for the Director's optional phone try.

Next stage needs to know:
- Waiting for the Director's Gate 3 answer. After approval: open the pull request to main, then the Release stage.

## 2026-12-05 — Build (Gate 3 changes) — Builder

Done:
- Stopwatch removed completely: timer display, eye button, best times, settings option, saving/loading of times, tests. Saved unfinished game keeps tiles only; old saves with a time or best times still load (extra fields ignored).
- Hint removed completely: button, logic, ring on the tile, confirmation, tests. The rules-solver stays (the puzzle maker needs it).
- New Rules screen (circle/diamond shapes, three rules, how to play), opened by a book icon in the app bar, left of settings; the banner is untouched. Light, dark, largest font tested.
- Check now costs one rewarded ad: confirmation "Watch a short ad to check your tiles?", then one ad; wrong tiles are marked only if the reward is earned. Closed early: no check. No ad (offline): "Check needs an internet connection". Check button carries the small "Ad" badge. A fully correct grid is still detected as solved for free.
- hint_ads became check_ads (CheckAds, AdMobCheckAds); config field is still releaseRewardedAdUnitId (it was already neutral); test id kept; release workflow still refuses an empty rewarded id (wording updated).
- Privacy screen and docs/privacy/app-002.md reworded (Check, no best times). Screenshots refreshed, plus new 4-rules pair.

Decisions made, and why:
- Win dialog no longer shows a time: it says the grid was filled in correctly.
- Added a fourth store picture (rules) rather than replacing one; Store agent may use or drop it.

Open problems:
- Real-phone check still needed for the Check ad flow (with and without internet).

Next stage needs to know:
- Listing/policy must change: no stopwatch, no best times, no hints; rewarded ad is for Check; add Rules screen mention; Data Safety unchanged (same ads); store/screenshots now has 4-rules-light/dark.

Files to read:
- apps/app-002/app/lib/screens/home_screen.dart, rules_screen.dart, core/check_ads.dart

## 2026-12-05 — Check (re-check after Gate 3 changes) — Checker

Done:
- Verified the four Gate 3 changes in code, tests and pictures: stopwatch, eye button, best times and hint gone; Rules button (book icon) opens a correct rules screen; Check asks first, needs a completed ad, gives no check when closed early, shows "Check needs an internet connection" when no ad loads; a solved grid is detected without an ad. All pass.
- Analysis: no issues. Tests: 88 passed, 0 failed, 1 skipped (screenshot file). Screenshot test with flag (also needs --run-skipped): 2 passed; 8 pictures identical to the committed set.
- Viewed all 8 pictures in apps/app-002/store/screenshots/, including 4-rules-light and 4-rules-dark.
- Report updated: apps/app-002/store/check-report.md. Codemagic "app-002: check" marked pending (Director re-runs it).

Decisions made, and why:
- App passes. Status not changed (as asked).

Open problems:
- Serious (store texts): store/listing.md, store/play-answers.md and gates/gate-3.md still describe the stopwatch, best times and the hint ad, and gate-3.md says 95 tests. Must be corrected before the Gate 3 packet goes to the Director. Store and compliance stage, via the Coordinator.
- Minor: the internet message also shows when ad consent is refused.
- Minor: release needs the real rewarded ad id (release stage).
- Real-phone checks still open (Check ad with and without internet, banner, large phone, touch).
- Carried over: undo/redo not kept after closing (not re-tested); 10 and 12 tiles below 48 dp.

Next stage needs to know:
- Coordinator: send the three store/packet files to Store and compliance before Gate 3. Director: run "app-002: check" in Codemagic.

Files to read:
- apps/app-002/store/check-report.md

## 2026-12-05 — Store and compliance (after Gate 3 changes) — Store and compliance

Done:
- listing.md: full description now has no stopwatch, best times or hint; mentions the Rules screen; says Check is unlocked by one short ad (asks first, marks after the whole ad, no check without an ad), solving recognised without ads; ad disclosure is banner plus optional short ad per Check. Short description unchanged (74 of 80). Screenshot upload order for all 8 added.
- play-answers.md: Ads declaration, app access and facts updated. Data safety confirmed unchanged (same ad library, banner and rewarded ad, no new permission).
- docs/privacy/app-002.md: checked, already clean (no hint, no best times).
- gates/gate-3.md: new top section "Changes after the Director's answer"; wrong lines fixed (95 tests, stopwatch, hint). Status.md monetization line reworded; status stays "building".

Decisions made, and why:
- Kept the short description as is: it is still true.

Open problems:
- Director: re-run "app-002: check" in Codemagic; real-phone checks of the Check ad; Gate 3 packet is ready to present again.
- Name search on Play, contact email, and Google help pages not opened (unchanged).

Next stage needs to know:
- Coordinator: read through the updated gate-3.md, then present it. Nothing else may be ordered before approval.

Files to read:
- apps/app-002/gates/gate-3.md

## 2026-12-05 — Gate 3 changes confirmed — Coordinator

Done:
- Director reported the Codemagic "app-002: check" re-run on the changed app "green". Gate 3 changes (no stopwatch, no hint, Rules screen, Check costs one ad) are built, re-checked and reflected in the listing. Release stage may start.

Open problems:
- Minor, left for a later update unless the Director asks: the internet message also shows when ad consent is refused.
- Privacy page goes live only after app-002's work is merged into main.

Next stage needs to know:
- Release: real AdMob app id, banner unit id and rewarded unit id (for Check) come from the Director. No purchases, so no merchant account step.

## 2026-12-05 — Release preparation — Release

Done:
- Checked the release path: codemagic.yaml already has "app-002: release" with the real-id checks for the banner and the rewarded (Check) unit, the same signing key name as app-001, and the release-only lint switch. Nothing new needed in codemagic.yaml.
- Wrote the Director's guide in 10 parts: `apps/app-002/release/director-steps.md` (privacy page merge, AdMob app with banner and rewarded units, Play app, store listing, policy forms, Codemagic release build, closed testing upload, testers list, tester service order, pre-launch screenshot). No in-app product, so no merchant account step.
- Wrote `apps/app-002/release/release-notes.md`: version 1.0.0, notes "First release".
- No app code changed. AdMob ids are still empty in `android/gradle.properties` and `lib/app_config.dart`, as intended.

Decisions made, and why:
- Privacy page: no pull request exists yet. The Coordinator opens it on the Director's word; the Director merges it, then opens the page once.
- Upload key: reuse the existing "asp_upload_key" in Codemagic (from app-001). No new key.

Open problems:
- AdMob ids (app, banner, rewarded) are needed from the Director (Part 2).
- Privacy page is not live until the pull request is merged to main.
- Play Console wording not yet seen; the guide says to tell the session if a question differs.

Next stage needs to know:
- Coordinator: when the Director says to open the privacy pull request, open it from branch ccr-c37e9647-zahzno to main and send the link.
- Coordinator: when the Director sends the three ids, fill them in the two files, commit and push to ccr-c37e9647-zahzno, then tell the Director to run "app-002: release" on that branch (Part 6).
- Coordinator: when the Director reports the upload to closed testing, move status to closed-test, record the date and the earliest production-access date (14 days after at least 12 testers opted in). Ask for the pre-launch screenshot about a day after the upload.

Files to read:
- apps/app-002/release/director-steps.md, apps/app-002/release/release-notes.md, apps/app-002/store/play-answers.md, apps/app-002/store/listing.md, apps/app-001/handover.md (lessons from the app-001 release)

## 2026-12-05 — Release Parts 1 and 2 — Coordinator

Done:
- Part 1: pull request #8 merged; Director confirmed "privacy page is live".
- Part 2: Director sent AdMob screenshots. Real ids filled in: app id in android/gradle.properties; banner and rewarded (Check) unit ids in lib/app_config.dart. Both release id checks pass locally; analysis clean; 88 tests pass (1 skipped).

Next stage needs to know:
- Director runs Codemagic "app-002: release" on branch ccr-c37e9647-zahzno (main does not have the ids until the next merge). Then Parts 3 to 10.

## 2026-12-07 — Upload to closed testing — Coordinator

Done:
- Part 6: Director reported "release build green". Parts 3 to 5 done ("Play app created"). Part 7: first upload hit "version code 1 has already been used" (an earlier try had already uploaded it); the Director then rolled out to closed testing. Monthly milestone reached on 2026-12-07.

Open problems:
- Testers not yet ordered (Parts 8 and 9). Pre-launch report expected about a day after upload (Part 10).
- A merge of the release work (real AdMob ids, records) into main is still to come, on the Director's word.

Next stage needs to know:
- The 14-day clock starts when at least 12 testers have opted in. Record that date; the earliest production-access application is 14 days later. app-001 is in the same phase with the same tester service.

## 2026-12-07 — Testers ordered — Coordinator

Done:
- Store listing re-saved (descriptions had been empty) and pictures uploaded. Testers list created (Part 8). Director: "testers ordered on 2026-12-07" (Testers Community, about $15).

Open problems:
- The Director did not report the refund wording before paying; ask once in passing, not blocking.
- Pre-launch report screenshot (Part 10) still to come. Records merge to main (real AdMob ids) waits for the Director's word.

Next stage needs to know:
- Record the date 12+ testers have opted in; earliest production-access application is 14 days later (about 2026-12-21 at the earliest). Stage 10 needs store/production-access-answers.md from Store and compliance.

## 2026-12-08 — Testers could not access the app — Coordinator

Done:
- Testers Community emailed that their testers cannot reach Even Grid. Cause most likely: the guide had the Director create an email list; Testers Community needs its Google Group (testers-community@googlegroups.com) in the Google Groups section, plus all countries, changes sent for review and published. Fix steps sent to the Director; guide Part 8 corrected.

Open problems:
- Waiting for "testers group added" and a passing "Re-check my app now" on their site. The 14-day clock has not started.

Next stage needs to know:
- Lesson for every future release guide (and app-001 if its testers ever report the same): use the tester service's Google Group, not an email list, and make sure the changes are sent for review and published.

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

## 2026-12-14 — Likely launch crash, fix prepared — Coordinator (from the app-001 session)

Done:
- app-001 crashed at launch on every phone (WorkManager database, removed by the release code shrinker). app-002 has the same ads library and the same build setup, so it is very likely affected. The same keep rules were added to app-002 (android/app/proguard-rules.pro, used by the release block). Version not bumped; build number is set by Codemagic.

Next stage needs to know:
- Director checks app-002's Android vitals (Crashes and ANRs) for "androidx.startup.StartupException". If present: run app-002 check and release, upload to closed testing, update the production answers honestly.

## 2026-12-15 — Records joined; production answers drafted — Coordinator

Done:
- Two sessions had fixed the same launch crash in parallel: the 10 Dec session (branch ccr-c37e9647-zahzno, never merged to main) switched off release code shrinking and uploaded app-002 1.0.1 (code 2) on 10 Dec; the app-001 session (branch ccr-3d573055-hjbujh) later added keep rules to app-002 without knowing that. Both branches are now joined on branch app-002-records-1215. app-002 and the template keep both: shrinking off (what 1.0.1 shipped with) and the keep rules (harmless, and a safety net if shrinking is ever turned back on). app-001's code stays exactly as shipped in 1.0.2.
- So the 2026-12-14 note above is already covered: app-002 1.0.1 with the fix has been on closed testing since 10 Dec. No new build is needed unless Android vitals shows a crash for 1.0.1.
- Drafted store/production-access-answers.md (early draft with [FILL] lines).

Open problems:
- Not yet confirmed: no crashes for 1.0.1, the opted-in tester count and day count, and whether 1.0.1 passed review.
- main still lacks the app-002 1.0.1 records and the template fix; a pull request needs the Director's word.

Next stage needs to know:
- When the Dashboard shows 14 of 14 days with 12+ testers and vitals is clean for 1.0.1: fill the [FILL] lines and guide the Director through the application (Stage 10).

## 2026-12-15 — Android vitals checked — Coordinator

Done:
- Vitals (28 days): the only crash is the launch crash, and only on version code 1 (1.0.0): 20 users, 164 events, from 9 Dec, last one about 7 hours before the 15 Dec 10:00 update. Nothing recorded for 1.0.1 (code 2).

Open problems:
- 1.0.0 still crashed today, five days after 1.0.1 was uploaded. So some testers are still on 1.0.0. Either 1.0.1 is not yet available on the closed track (still in review, or changes not sent for review), or their phones have not updated. With no 1.0.1 data at all, vitals cannot yet prove that 1.0.1 works.

Next stage needs to know:
- Director checks the closed-testing release status of 1.0.1 (code 2). If it is available: Director asks Testers Community to have testers update from the Play Store and open the app. Check vitals again 2-3 days later: 1.0.1 must show no launch crash before the production application.

## 2026-12-15 — Tester service dashboard — Coordinator

Done:
- Testers Community dashboard: day 6 of 16, 15 of 15 testers, 0 of 2 reports ready. Day 1 was about 10 Dec, so their run ends about 25 Dec; Google's 14 days would end about 24 Dec, if Play Console counts from the same day.

Open problems:
- Still needed from Play Console: release status of 1.0.1 (code 2) on the closed track, and the Play Console Dashboard's own opted-in count and day count (Google's count is the one that matters).

## 2026-12-15 — 1.0.1 confirmed available — Coordinator

Done:
- Releases overview: 1.0.1 (code 2) available to testers since 10 Dec, full rollout, all 178 countries. 83.33% of installs are on 1.0.1, the rest still on 1.0.0 (those make the crashes still seen today). No crash for 1.0.1 in vitals: the fix works so far.
- Suggested the Director ask Testers Community to have the remaining testers update.

Next stage needs to know:
- About 18 Dec: vitals again (1.0.1 must stay crash-free). Play Console Dashboard count still to see. Earliest application about 24 Dec.


## 2026-12-18 — Continue: waiting for Play Console numbers — Coordinator

Done:
- Records pull request #11 is merged; main is up to date with the app-002 1.0.1 records.
- Asked the Director for the planned 18 Dec check: Android vitals for 1.0.1, the Play Console Dashboard tester and day count, and the share of installs on 1.0.1.

Next stage needs to know:
- If 1.0.1 is crash-free and the Dashboard shows the 14-day count on track: wait until it reads 14 of 14 days (about 24 Dec), then fill the [FILL] lines in store/production-access-answers.md and guide the production application (Stage 10).

## 2026-12-18 — Crash chart and tester service — Coordinator

Done:
- Tester service: day 9 of 16 on 18 Dec (day 1 = 10 Dec), 15 testers. Their run ends about 25 Dec.
- Crashes and ANRs chart (14 days): a few users still crash each day up to about 17–18 Dec. The chart does not say which version or confirm which app.

Open problems:
- Unknown whether the recent crashes are testers still on 1.0.0 (expected) or a crash in 1.0.1 (would block the application). Need the issue list under the chart, which shows "Affected versions".
- Still missing: Play Console's own Dashboard count (the tester-service screen is not Google's count) and the Releases overview share on 1.0.1.

## 2026-12-18 — 1.0.1 confirmed crash-free so far — Coordinator

Done:
- Issue list: the only crash is the launch crash, on 1.0.0 only. Same 20 users as on 15 Dec (events 164 → 174), last one on 16 Dec. Nothing for 1.0.1. The small daily crashes were the last testers still on 1.0.0.

Open problems:
- Still missing: Play Console Dashboard (opted-in testers, "N of 14 days") and the Releases overview share on 1.0.1.
