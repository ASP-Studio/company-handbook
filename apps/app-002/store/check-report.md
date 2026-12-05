# app-002 Even Grid: check results

**Date:** 2026-12-05
**Checked by:** Checker (Haiku), on branch ccr-c37e9647-zahzno
**Kind of check:** Re-check after the Gate 3 changes (commit fc1e216). The first check of this build is kept in the git history.
**Build checked:** `apps/app-002/app/` as changed by the Builder in fc1e216.
**Codemagic "app-002: check":** pending. Director re-runs app-002: check (not yet run after these changes; the earlier green run was before them).
**Overall:** PASS for the app. The four Gate 3 changes are in place and tested. One serious problem in the store texts (not the app) must be fixed before the Gate 3 packet goes to the Director. Nothing here sends the app back to the Builder.

## The four Gate 3 changes

| # | Change | Result | Evidence |
| --- | --- | --- | --- |
| 1 | Stopwatch, eye button, best times and hint removed from the UI and settings | PASS | No timer, best-time, eye or hint text, key or setting in `lib/` (only the screen's own message timer). Settings shows only Appearance, Privacy policy and About. Screenshots 1, 2 and 3 (light and dark) show none of them. Old saved games with the removed fields still load (tested). |
| 2 | Rules button (book icon in the app bar) opens a rules screen | PASS | Icon sits left of Settings in 1-main and 2-check. Rules screen (4-rules light and dark) states the three rules correctly: equal numbers in every row and column; no more than two of one shape side by side; no two rows and no two columns the same. Back returns to the main screen (tested). Works at the largest font in dark mode (tested). |
| 3 | Check asks first, needs a completed rewarded ad, no check if closed early, "Check needs an internet connection" when no ad loads | PASS | Asks first: "Watch a short ad to check your tiles?" with "Not now" (tested: no ad shown before agreeing). Completed ad: wrong tiles marked only then (tested). Closed early: "Watch the whole ad to check your tiles." and no check (tested). No ad: dialog "Check needs an internet connection" and no check (tested). Check button carries the Ad badge (screenshots). |
| 4 | Winning a correct grid detected without an ad | PASS | Solving is noticed by itself with no ad shown (tested). Solved dialog shows no time. |

## What was re-run here

- Code check (analysis): no issues found.
- Automated and screen tests (`flutter test`): 88 passed, 0 failed, 1 skipped. The skipped one is the store screenshot file, which runs only with its flag. (Was 95 before, because the stopwatch and hint tests were removed.)
- Store screenshot test with its flag (`flutter test --tags screenshots --run-skipped --update-goldens test/store_screenshots_test.dart`): 2 passed (light and dark). Note: `--tags screenshots` alone still skips it; the `--run-skipped` flag is also needed.
- The 8 pictures it made are byte-for-byte identical to the committed ones in `apps/app-002/store/screenshots/`.
- Flutter 3.50.1 at `/opt/flutter/bin`. All runs used a scratch copy, so the repository was not changed by these runs.
- Android test build: not run here. Codemagic run pending (see above).

## Works correctly

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 1 | Core function correct for normal, edge and wrong inputs | PASS | Rules, solver, generator, taps, undo and redo, check and reset all have tests. Stopwatch and hint tests removed with their features. |
| 2 | Automated tests cover the core logic, and all pass | PASS | 88 passed, 0 failed. |
| 3 | Data kept after closing and reopening | PASS (by test) | Puzzle in progress, settings and played-puzzle list survive a restart. Best times are no longer kept (feature removed). |
| 4 | Works with no internet, except ads | PASS (by test) | Puzzles are made on the phone. Check without internet gives the internet message. Not run offline on a phone. |
| 5 | Screen tests open every screen without errors | PASS | Main screen, all five sizes, check (earned, skipped, no ad, not now), reset, Rules (light, dark, largest font), settings, privacy, solved without ad, largest font on a small phone. |
| 6 | No crashes in Google Play's pre-launch report | NOT YET | Checked after upload to closed testing. |

## Looks right

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 7 | Matches the approved design, or differences listed | PASS, with differences | See "Differences from the approved design". |
| 8 | Readable in light and dark mode | PASS (by picture) | Checked in all new and changed pictures. |
| 9 | Small and large phone, main orientation | PARTLY | Tests on a typical phone and a small phone. No real phone check yet. |
| 10 | Text readable at the largest font size | PASS (by test) | Small phone at double text size, and the Rules screen in dark mode. |
| 11 | Buttons and touch targets large enough | PARTLY | Five action buttons are 64 dp or taller. Grid tiles at 10 x 10 and 12 x 12 are below the 48 dp guide (accepted by the Director at the Design Gate). |

## Ads and the ad-free option

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 12 | Ads never cover main controls or the key action | PASS (by test) | Banner slot is below the buttons, clear of the grid. A real banner is not drawn in the pictures. |
| 13 | No ad the moment the app opens for the first time | PASS | Covered by the screen tests, which passed. |
| 14 | Test ads only in test builds | PASS (by code) | Test ad ids used in every non-release build. The release workflow refuses to build while the real ids are empty. |
| 15 | Ad-free purchase removes ads, survives reinstall | N/A | No purchase in this app. Settings shows no purchase entry. |

## Store and privacy

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 16 | No accounts, and no personal data beyond what the ad provider needs | PASS | No sign-in. Privacy policy text matches the app (no best times, Check instead of hint). |
| 17 | Privacy policy link works, in the app and on the listing | NOT YET | Link goes live only after the merge to main. The Store stage must check it after the merge. |
| 18 | App name, icon and text use no other company's brand | PASS | No change since the first check. |
| 19 | Every library's licence allows commercial use | PASS | No library change in fc1e216 (pubspec unchanged). |

## Problems found

| Severity | Problem | Plain words |
| --- | --- | --- |
| Serious (store texts, not the app) | Store listing, Play answers and the Gate 3 packet still describe the old app | `store/listing.md` still promises a stopwatch with best times, an optional hint ad and "Hint" buttons. `store/play-answers.md` still describes a hint ad and best times. `gates/gate-3.md` still says 95 tests and a hint ad. These must be corrected before the Director sees Gate 3 (Store and compliance stage, through the Coordinator). Not changed here: the Checker does not edit the store texts. |
| Minor | "Check needs an internet connection" also appears if the ad consent was not given | Where consent is needed and refused, no ad can load, so the same message shows. Harmless, but the wording may mislead. The Builder may reword it later. |
| Minor | Release build needs the real rewarded ad id | Until the Director creates the rewarded ad unit and the id is filled in, a release build would always show the internet message. The release workflow already refuses to build with an empty id, so this is a release-stage item. |
| Minor | Real-phone checks still open | Check with a real rewarded ad (with and without internet), banner placement, large phone, touch on the grid. Director's phone step. |
| Minor (carried over) | Undo and redo history is lost when the app closes | Not re-tested in this check. Builder disclosed it earlier. |
| Minor (carried over) | Grid tiles at 10 x 10 and 12 x 12 below the 48 dp guide | Accepted at the Design Gate. |
| Pre-launch | Crash report not yet available | Check after upload to closed testing. |

No problem in the app itself is serious.

## Differences from the approved design (Design Gate, option A Calm Teal)

Intended by Gate 3 (the design files still show the old features):
- `design/chosen/main-screen.svg` and `key-action.svg` show the stopwatch, the eye button, the "Best" time and the Hint button. These are removed.
- Reset and Check wording differs from the mock-ups (carried over from the first check): reset body and button text are slightly different; the Check message is "1 tile is wrong. It is marked in red." and the "Free to use" line is not in the app. Behaviour is as approved, now with the ad.
- The Rules screen and the Check ad confirmation are new (Gate 3 request), not in the mock-ups.
- Dark mode is not in the mock-ups (they show light only); the dark pictures were checked by eye.

## Store screenshots

Saved in `apps/app-002/store/screenshots/` (1080 x 1920, phone size, light and dark), regenerated and identical to the committed set:
- 1-main-light.png, 1-main-dark.png (main screen)
- 2-check-light.png, 2-check-dark.png (wrong tile marked)
- 3-settings-light.png, 3-settings-dark.png (settings)
- 4-rules-light.png, 4-rules-dark.png (rules screen, new)
