# app-002 Even Grid: check results

**Date:** 2026-12-05
**Checked by:** Checker (Haiku), on branch ccr-c37e9647-zahzno
**Build checked:** `apps/app-002/app/` as built by the Builder (Codemagic "app-002: check" reported green by the Director, 2026-12-05; the Codemagic run itself was not seen here)
**Overall:** PASS. No serious problem found. Several items can only be confirmed on a real phone, after upload, or after the merge to main, and they are marked below. Nothing here sends the app back to the Builder.

## What was re-run here

- Code check (analysis): no issues found.
- Automated and screen tests: 95 passed, 0 failed, 1 skipped. The skipped one is the store screenshot test, which runs only with its own flag.
- Store screenshot test run with its flag: 2 passed (light and dark). The six pictures it makes are byte-for-byte identical to the committed ones, so the picture set is reproducible.
- Android test build: not run here (no Android toolkit in this container). The Director's green Codemagic run covers it.
- Flutter 3.50.1 was found at `/opt/flutter/bin`. All runs used a copy in the scratchpad, so the repository was not changed by these runs.

## Works correctly

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 1 | Core function correct for normal, edge and wrong inputs | PASS | Rules, solver (checked against brute force), generator (exactly one solution per puzzle at every size), tile taps, undo and redo, check, hint and reset all have tests, including wrong and damaged input. |
| 2 | Automated tests cover the core logic, and all pass | PASS | 95 of 95 passed here. |
| 3 | Data kept after closing and reopening | PASS (by test) | Puzzle in progress, best times, settings, stopwatch choice and played-puzzle list survive a restart in tests. Undo and redo history is not kept (see problem 2). |
| 4 | Works with no internet, except ads | PASS (by test and code) | Puzzles are made on the phone. Hint without internet shows "Hints need an internet connection". Not run offline on a phone. |
| 5 | Screen tests open every screen without errors | PASS | Main screen, all five sizes in light and dark, check, reset confirmation, hint ad flow, settings, privacy screen, and the largest-font small-phone run. |
| 6 | No crashes in Google Play's pre-launch report | NOT YET | Checked after upload to closed testing, as the checklist says. |

## Looks right

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 7 | Matches the approved design, or differences listed | PASS, with differences | See "Differences from the approved design". |
| 8 | Readable in light and dark mode | PASS (by picture) | Both modes checked in the screenshots. Text contrast was not measured as a number. |
| 9 | Small and large phone, main orientation | PARTLY | Tests run on a typical phone (1080 x 2400) and a small phone (720 x 1280). No separate large-phone run. Real phone check needed. |
| 10 | Text readable at the largest font size | PASS (by test) | Small phone at double text size, 12 x 12 grid, no overflow. |
| 11 | Buttons and touch targets large enough | PARTLY | The five buttons and the size numbers are 48 dp or taller. Grid tiles are about 62 dp (6 x 6), 47 dp (8 x 8), 38 dp (10 x 10), 32 dp (12 x 12) on a wide phone, and smaller on narrow ones. Sizes 10 and 12 are below the 48 dp guide. The Director approved these sizes at the Design Gate (problem 3). |

## Ads and the ad-free option

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 12 | Ads never cover main controls or the key action | PASS (by test) | Test checks the banner slot sits below the buttons, clear of the grid. The real banner is not drawn in the screenshots, so a real-phone look is still needed. |
| 13 | No ad the moment the app opens for the first time | PASS | Covered by a test (no ads on the very first launch). |
| 14 | Test ads only in test builds | PASS (by code) | Test ad ids are used in every non-release build. Release builds need the real ids, and the release workflow refuses to build while they are empty. |
| 15 | Ad-free purchase removes ads, survives reinstall | N/A | No purchase in this app (switched off at Gate 1 + 2). The Settings screen shows no purchase entry, as intended. |

## Store and privacy

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 16 | No accounts, and no personal data beyond what the ad provider needs | PASS | No sign-in. The app makes no network calls except for ads. Privacy policy text matches this. |
| 17 | Privacy policy link works, in the app and on the listing | NOT YET | The link points to the GitHub Pages address, which goes live only after the merge to main. Could not be opened from here. The Store stage must check it after the merge. |
| 18 | App name, icon and text use no other company's brand | PASS | No third-party brand in the app text or icon. Google appears only as the ad provider, accurately. A trademark search for the name was not done here. |
| 19 | Every library's licence allows commercial use | PASS | Same six libraries as the template table (no new ones); the licence list in the README matches pubspec.yaml. |

## Problems found

| Severity | Problem | Plain words |
| --- | --- | --- |
| Minor | Grid tiles on 10 x 10 and 12 x 12 are below the 48 dp touch guide | Accepted by the Director at the Design Gate. Watch it on a real phone; it is the one place a finger may miss. |
| Minor | Undo and redo history is lost when the app is closed | The puzzle, the time and the tiles are kept, but the list of earlier moves is not. Builder disclosed this. The Director may want it kept; a choice, not a fault. |
| Minor | Privacy policy link is not live yet | Needs the merge to main, then a check by the Store stage. |
| Minor | Real-phone checks still open | Real rewarded ad (with and without internet), banner placement, large phone, touch on a real screen. Director's phone step. |
| Pre-launch | Crash report not yet available | Check after upload to closed testing. |

No serious problem.

## Differences from the approved design (Design Gate, option A Calm Teal)

- Layout matches: size numbers in a row at the top with "Best" time, timer and hide-stopwatch eye, grid, the tile legend, and five labelled buttons (Back, Forward, Reset, Check, Hint with Ad badge). Colours and shapes match: teal circles, sand diamonds, red frame with cross for wrong tiles.
- Reset confirmation: the question matches. The wording of the body and the button differs. Design: "Your tiles are cleared. The given tiles and the stopwatch stay." and a button "Start". App: "Your tiles will be cleared. The fixed tiles and your stopwatch stay." and a button "Start again". Harmless; wording only.
- Check message: the design mock-up says "3 tiles look wrong" with "Marked with a red frame and a cross. Free to use." The app says "1 tile is wrong. It is marked in red." The "Free to use" line is not in the app. Wording only; the behaviour is as approved.
- Dark mode: the design shows option A in light only. The app's dark version is the Builder's version of the same look, which the Design Gate said would come with both modes. Looks consistent in the screenshots.
- Banner: the design shows a 320 x 50 banner under the buttons. Not visible in the screenshots (test ads are not drawn); the layout is confirmed by test only.
- Mock-up numbers (stopwatch 02:41, a sample puzzle) differ from the sample puzzles in the screenshots. These are sample values, not a fault.

## Store screenshots

Saved in `apps/app-002/store/screenshots/` (1080 x 1920, phone size, light and dark):
- 1-main-light.png, 1-main-dark.png (main screen)
- 2-check-light.png, 2-check-dark.png (wrong tile marked)
- 3-settings-light.png, 3-settings-dark.png (settings)
