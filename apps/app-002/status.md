# app-002 — logic and puzzle game (working name to follow)

| Field | Value |
| --- | --- |
| Status | closed-test (1.0.1 launch-crash fix available to testers since 2026-12-10, on 83% of installs, still no crashes recorded for it on 2026-12-18; waiting for the Play Console Dashboard count and the remaining testers to update) |
| Started | 2026-12-04 |
| Idea | A — two-colour binary grid logic puzzle (working name "Even Grid: Binary Logic"); unlimited generated puzzles at five sizes, each with exactly one solution; no daily puzzle; back, forward and reset (reset asks for confirmation); no repeat of a played puzzle at a size until all puzzles of that size are solved |
| Monetization | Free with one banner ad, plus an optional "watch an ad to check" (1 ad = 1 Check). No purchases |
| Design | Option A, Calm Teal (light; teal circles and sand diamonds; size numbers always visible at the top; five labelled buttons under the grid). Sizes 4, 6, 8, 10, 12 per side. Pictures in design/chosen/ |
| Uploaded to closed testing | 2026-12-07 — monthly milestone reached |
| Earliest production-access application | 14 days after 12+ testers have opted in; Tester service shows day 9 of 16 on 2026-12-18 (counting from about 2026-12-10), so about 2026-12-24 at the earliest; service run ends about 2026-12-25. Confirm with the Play Console Dashboard |
| Live since | [date] |
| Gate 4 due | [date] |

## Gate answers

Recorded word for word, newest first.

| Date | Gate | Director's answer |
| --- | --- | --- |
| 2026-12-18 | Crashes and ANRs issue list (screenshot, no words) | One issue only: "androidx.startup.StartupException.<init>", Crash, affected versions "1 (1.0.0)" only, 20 users, 174 events, last occurred 40 hours ago; data last updated Thursday 10:00 AM. Chart (Dec 4–17) shows the last crashes on 16 Dec |
| 2026-12-18 | Testers Community dashboard (screenshot) | Days 9 of 16, testers 15 of 15, reports 0 of 2 ready, status Active / In Progress |
| 2026-12-18 | Crashes and ANRs chart (screenshot, no words) | Last 14 days, Dec 4–18, user-perceived crashes and ANRs: affected users peak 21 around 9 Dec, then small peaks (1–5 users) continuing up to the right edge of the chart (about 17–18 Dec). Issue list and app versions not shown; app name not shown |
| 2026-12-15 | Records merge | "yes. open a pull request to bring the main copy of the records up to date" (pull request #11 opened) |
| 2026-12-15 | Releases overview (screenshot) | Release 2 (1.0.1), closed testing "Even Grid Test", "Available to testers on Google Play", full rollout, 178 of 178 countries, last updated 10 Dec 2026 9:09 PM; install base 83.33% on 1.0.1; version code 1 (1.0.0) inactive |
| 2026-12-15 | Testers Community dashboard (screenshot) | Days 6 of 16, testers 15 of 15, reports 0 of 2 ready, status Active / In Progress, submitted 7 Dec 2026 |
| 2026-12-15 | Android vitals (screenshot) | Crashes and ANRs, last 28 days: one issue, "androidx.startup.StartupException.<init>", Crash, affected versions "1 (1.0.0)" only, 20 users, 164 events, last occurred 7 hours ago; data updated 15 Dec 10:00. No crash recorded for 1.0.1 |
| 2026-12-10 | Version 1.0.1 upload | "uploaded app-002 to new releas" (version code 2; Play showed two expected warnings: larger download, no deobfuscation file) |
| 2026-12-10 | Crash details | Director pasted the stack trace: "Failed to create an instance of androidx.work.impl.WorkDatabase" (fix: code shrinking switched off; version 1.0.1; new release build needed) |
| 2026-12-10 | Crash report (Testers Community) | Director sent their email: Even Grid and Fair Spin "are crashing upon launch" (asked for the Play Console crash details) |
| 2026-12-08 | Testers Community re-check | "\"re-check passed" (testing starts automatically) |
| 2026-12-08 | Testers fix | "testers group added" |
| 2026-12-08 | Testers Community notice | Director sent their email: "our testers can't access it" (fix sent: add their Google Group, all countries, send changes for review, publish, then "Re-check my app now") |
| 2026-12-07 | Records merge (done) | "Confirm merge" (pull request #9 merged 2026-12-07) |
| 2026-12-07 | Records merge | "open the records merge" (pull request #9 opened) |
| 2026-12-07 | Release Part 9 | "testers ordered on 2026-12-07" |
| 2026-12-07 | Release Part 8 | "testers list created" |
| 2026-12-07 | Release Part 4 (pictures) | "pictures uploaded" (icon, feature graphic and 8 screenshots, sent in the session) |
| 2026-12-07 | Release Part 4 (redone) | "store listing saved" (the descriptions had been empty; pasted again from the session) |
| 2026-12-07 | Release Part 7 | "uploaded to closed testing" |
| 2026-12-06 | Release Parts 3–5 | "Play app created" (covers create app, store listing, store settings and App content forms, as asked in the session) |
| 2026-12-06 | Codemagic "app-002: release" (Part 6) | "release build green" |
| 2026-12-05 | Release Part 2 | "admob ids in the attached pics" (two AdMob screenshots: app id, banner unit, rewarded unit; filled in) |
| 2026-12-05 | Release Part 1 (done) | "privacy page is live" (pull request #8 merged) |
| 2026-12-05 | Release Part 1 | "open the privacy pull request" (pull request #8 opened) |
| 2026-12-05 | Codemagic "app-002: check" (after Gate 3 changes) | "green" |
| 2026-12-05 | Gate 3 | "approve with changes: / 1. remove the counter clock, the eye button and the related functionality / 2. remove the hint button and the related functionality / 3. need to add  button to open screen with game rules / 4. make "Check" for ad (1 ad)" (line breaks shown as " / ") |
| 2026-12-05 | Codemagic "app-002: check" | "green" |
| 2026-12-05 | Build (app id) | "Id ok" (confirms com.aspstudio.evengrid) |
| 2026-12-05 | Design Gate | "Approve A. approve 4, 6, 8, 10 and 12 tiles per side" |
| 2026-12-05 | Check for mistakes | "option 1" (check is free and marks the wrong cells) |
| 2026-12-05 | Question (after Gate 1 + 2) | "isn't "check for mistakes" and hint the same?" (answered: no — check looks back at filled cells, hint gives the next move; recommended keeping check free; Director may choose otherwise) |
| 2026-12-05 | Question (after Gate 1 + 2) | "question: are there several options for the grid size?" (answered: yes, five sizes; suggested 6×6, 8×8, 10×10, 12×12, 14×14; final choice shown at the Design Gate) |
| 2026-12-05 | Gate 1 + 2 | "Approve A. no daily puzzle. include back, forward and reset buttons. when reset pressed the app should verify the action with user. include verification the user don't get the same puzzle again unless the user sold all the puzzles in the same level.  include watch an ad for a hint- 1 ad for 1 hint." ("sold" read as "solved"; spend about $15 for testers as in the packet) |
| 2026-12-05 | Gate 1 + 2 (question) | "question: do you recommend to do a reset, backward and forward buttons to this kind of puzzle?" (answered: yes to undo and redo, unlimited; reset with a confirmation; waiting for the decision) |
| 2026-12-05 | Gate 1 + 2 (question) | "question: how could the app verify it doesn't generate the puzzle which was generated in past?" (answered: phone keeps a short fingerprint of each played puzzle and skips repeats; daily puzzles tested in advance for years of dates with no repeat; waiting for the decision) |
| 2026-12-04 | Gate 1 + 2 (question) | "what will be unique in the dayli puzzle?" (answered: same puzzle for every player on a date, made offline from the date; streak and calendar of solved days; no online leaderboard; waiting for the decision) |
| 2026-12-04 | Gate 1 + 2 (question) | "question: option a - does each game has time limit?" (answered: no time limit; recommended an optional stopwatch with best times, which can be hidden; waiting for the decision) |
| 2026-12-04 | Gate 1 + 2 (question) | "question: option a - how many puzzles will it include?" (answered: unlimited, generated on the phone; five sizes; waiting for the decision) |
| 2026-12-04 | Cycle start (app type) | "Start a new app cycle. I want this time to make logic&puzzle game" |

## Open questions for the Director

- 2026-12-18: need from Play Console for Even Grid: (1) Android vitals, Crashes and ANRs: any crash for version 1.0.1 (code 2)? (2) Dashboard: testers opted in and "N of 14 days". (3) Releases overview: share of installs now on 1.0.1. Records pull request #11 was merged into main (seen 2026-12-18).
- App id: com.aspstudio.evengrid, confirmed by the Director ("Id ok", 2026-12-05).
- Rewarded ad: the Director will need to create a second ad unit (rewarded) in AdMob, besides the banner. A step-by-step guide comes at the release stage.
- Defaults applied unless the Director says otherwise at the Design Gate: optional stopwatch with best time per size (can be hidden); the "check for mistakes" button stays free and marks the wrong cells (Director confirmed "option 1", 2026-12-05); when no ad can load (for example offline) the hint button explains that hints need an internet connection.
