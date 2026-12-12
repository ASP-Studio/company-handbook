# Decision log

Newest first. Every Director decision is recorded here with the date and the reason.

| Date | Decision | Reason |
| --- | --- | --- |
| 2026-12-07 | Director: "testers ordered on 2026-12-07" — testers for app-002's 14-day closed test ordered (Testers Community, about $15, as approved at Gate 3) | Google requires 12+ testers opted in for 14 days before production access |
| 2026-12-05 | Director, app-002 Gate 3: "approve with changes" — remove the stopwatch (and its show/hide button), remove the hint, add a game rules screen, and make "Check" cost one rewarded ad | Even Grid ships with a rewarded ad on Check instead of Hint; no timer or best times |
| 2026-12-05 | Director: "option 1" — app-002's "check for mistakes" is free and marks the wrong cells; only hints cost an ad | Finding an old mistake is the most frustrating moment; charging for it risks bad reviews |
| 2026-12-05 | Director: "Approve A. no daily puzzle. include back, forward and reset buttons. when reset pressed the app should verify the action with user. include verification the user don't get the same puzzle again unless the user sold all the puzzles in the same level.  include watch an ad for a hint- 1 ad for 1 hint." — Gate 1 + 2 approved for app-002: binary grid logic puzzle, banner ad plus a rewarded "watch an ad for a hint" (1 ad = 1 hint), no daily puzzle, no purchases | Growing demand and no clear Android leader; easiest of the three to build and to prove correct. The rewarded hint was the Director's addition; it needs a second AdMob ad unit |
| 2026-12-04 | Director: "Start a new app cycle. I want this time to make logic&puzzle game" — app-002 is a light logic and puzzle game, bringing the charter's "later" games phase forward for this app. Excluded categories (real-time action, apps aimed at children) still apply | Director's choice of app type at the start of the cycle |
| 2026-12-03 | Director: "testers ordered on" — testers for app-001's 14-day closed test ordered (Testers Community, about $15, as approved at Gate 3) | Google requires 12+ testers opted in for 14 days before production access |
| 2026-12-02 | Director: "option B" — app-001 launches with ads only; the $2.99 remove-ads purchase is dropped for now (switched off in the app, removed from the listing and privacy policy). Changes the Gate 1 + 2 and Gate 3 monetization | Selling in-app needs a Google Payments merchant account, which can show the seller's name and address publicly; the purchase can return in a later update |
| 2026-12-02 | Director: "Approve, $2.99, keep Fair Spin: Wheel Picker" — Gate 3 approved for app-001; remove-ads costs $2.99 once; tester service Testers Community ($15) as recommended | Listing, policy answers and checks ready |
| 2026-12-02 | Director: "25$ was payed" — the one-time Google Play developer account fee is already paid | No account fee in any cycle budget from now on |
| 2026-12-02 | Director: "Id ok" — app-001's permanent Google Play app id is com.aspstudio.fairspin | It can never change after the first upload, so it needed the Director's confirmation |
| 2026-12-05 | Director: "Approve A. approve 4, 6, 8, 10 and 12 tiles per side" — app-002 uses design option A, Calm Teal; grid sizes 4, 6, 8, 10, 12 (14 dropped) | Recommended option; clearest for new players. 14 × 14 tiles too small to tap without zoom |
| 2026-12-12 | Director: "yes, go ahead with rate and share" — app-001 gets "Rate this app" and "Share this app" in Settings before the production application; no exit pop-up on Back | Tester service suggestions; gives true answers to "what did you change after testing"; no new data collected |
| 2026-12-02 | Director: "Approve B" — app-001 uses design option B, Warm Coral | Chosen over the recommended option A; the Director preferred the warmer, more playful look |
| 2026-12-02 | Director: "Keep Fair Spin, continue here" — app-001 stays the spin wheel picker approved at Gate 1 + 2; the duplicate Team Maker research from a second session is withdrawn and kept in `apps/idea-bank/` for a later cycle | The Gate 1 + 2 approval stands; Team Maker remains a good candidate for app-002 |
| 2026-12-02 | Director confirmed: "the privacy-policy website is switched on" (and later "Part 4 done, website shows") — Phase 2 setup complete | GitHub Pages now serves the privacy policies from docs/ |
| 2026-12-02 | Director: "approved idea A" — app-001 is the spin wheel picker, free with one banner ad plus a one-time remove-ads purchase; tester spend about $15 | Largest proven demand; leading apps lose ratings over aggressive ads and subscriptions |
| 2026-12-02 | Director: "Option A" — the emulator run is dropped from the Codemagic check; real-phone testing comes from Google Play's pre-launch report after the upload to closed testing, plus the screen tests and an optional try on the Director's phone | Codemagic's build machine has no working Android emulator; four attempts used about 90 free build minutes |
| 2026-12-01 | Director: "Start Phase 2" | Phase 1 finished; the shared template and cloud build line come before the first app cycle |
| 2026-11-30 | Added a **Design Gate** between Gate 1 + 2 and the build | A design is cheap to change as a picture and expensive to change once built |
| 2026-11-30 | Setup plan approved; Phase 0 and Phase 1 started | — |
| 2026-11-29 | The monthly milestone is the **upload to closed testing** after Gate 3 | Store review and the 14-day test should not create schedule pressure |
| 2026-11-29 | **Personal** Google Play account, with a **paid tester service** for each app's 14-day closed test | No registered business yet; no 12 personal testers available |
| 2026-11-29 | Budget about **$35–50 a month**, plus $25 once | Claude Pro plus paid testers; everything else free |
| 2026-11-29 | Each cycle starts with a **short instruction from the Director** | Keeps cost within the Claude Pro plan; no pay-per-use API account needed |
| 2026-11-29 | Apps are **English only** | Simpler listings and testing |
| 2026-11-29 | The Jev decision model is **not used** for now | It cannot write code or text, and decision steps here are few; may be reconsidered for sorting user reviews |
| 2026-11-29 | Core tools: **GitHub, Claude Code cloud sessions, Codemagic** | All cloud-based, no local installation |
