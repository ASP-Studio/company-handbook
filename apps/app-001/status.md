# app-001 — Spin wheel picker (working name "Fair Spin: Wheel Picker")

| Field | Value |
| --- | --- |
| Status | closed-test (rolled out to closed testing; waiting for testers to be ordered and opted in) |
| Started | 2026-12-02 |
| Idea | A — Spin wheel decision picker |
| Monetization | Free with one banner ad only (remove-ads purchase dropped for now, Director "option B", 2026-12-02) |
| Design | Option B, Warm Coral (tap the wheel to spin; choices as coloured tags; result slides up from the bottom). Pictures in design/chosen/ |
| Uploaded to closed testing | 2026-12-03 (Director's local date; reported just after midnight) — monthly milestone reached |
| Earliest production-access application | Expected about 2026-12-17 if 12+ testers opt in on 2026-12-03; confirm once the opted-in count is seen |
| Live since | [date] |
| Gate 4 due | [date] |

## Gate answers

Recorded word for word, newest first.

| Date | Gate | Director's answer |
| --- | --- | --- |
| 2026-12-10 | Version 1.0.1 upload | "Fair Spin 1.0.1 uploaded" |
| 2026-12-10 | Crash details | Director pasted the stack trace: "Failed to create an instance of androidx.work.impl.WorkDatabase" (fix: code shrinking switched off; version 1.0.1; new release build needed) |
| 2026-12-10 | Crash report (Testers Community) | Director sent their email: Even Grid and Fair Spin "are crashing upon launch" (asked for the Play Console crash details) |
| 2026-12-03 | Tester start | "testers start in 5 hours" |
| 2026-12-03 | Release Part 10 | "testers ordered on" (no date given; recorded as the day of the message) |
| 2026-12-03 | Release Part 8 | "uploaded to closed testing" |
| 2026-12-02 | Codemagic "app-001: release" (second run) | "release build green" |
| 2026-12-02 | Monetization change (merchant account) | "option B" (ads only; no remove-ads purchase for now) |
| 2026-12-02 | Gate 3 | "Approve, $2.99, keep Fair Spin: Wheel Picker" |
| 2026-12-02 | Codemagic "app-001: check" | "green" |
| 2026-12-02 | Build (app id) | "Id ok" (confirms com.aspstudio.fairspin) |
| 2026-12-02 | Design Gate | "Approve B" |
| 2026-12-02 | Gate 1 + 2 (confirmed) | "Keep Fair Spin, continue here" |
| 2026-12-02 | Gate 1 + 2 | "approved idea A" (taken as approving the packet's recommendation for A: free with banner plus one-time remove-ads, and about $15 tester spend) |

## Open questions for the Director

- Privacy page: PR #4 was already merged on 2 Dec and holds only the research and design. The privacy page and the rest of app-001 are on the branch ccr-a7c5de6c-gyjxed, not on main. A new pull request to main is needed; the Coordinator opens it (Release did not open one).
- AdMob ids: app id and banner ad unit id, from the Director's AdMob account (Part 2 of the guide). Not yet in the app.
- Remove-ads product price: $2.99 (decided at Gate 3), to be entered in Play Console.
- Tester service: Testers Community, $15 for 15 testers. Director reads the refund terms before paying.
- Contact email: the Director types it into Play Console (never recorded here).
- Play account fee: paid (Director said "25$ was payed", 2026-12-02)
