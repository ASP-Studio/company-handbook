# app-001 — handover log

One short entry per finished stage, oldest first.

## 2026-11-30 — Start — Coordinator

Done:
- Director instruction: "start a new app cycle". Created app folder, status file and register row.

Decisions made, and why:
- Started research before Phase 2 (shared app template) is finished: research and Gate 1 + 2 do not need the template; the build stage does.

Open problems:
- Shared app template (Phase 2) must exist before stage 5 (build).

Next stage needs to know:
- First app of the company; no earlier apps to avoid repeating. No hint from the Director beyond the charter.

Files to read:
- company/charter.md, apps/register.md

## 2026-11-30 — Idea research — Market scout

Done:
- Researched 3 ideas (A Date Calculator, B Tile & Floor Calculator, C Game Score Keeper); wrote research.md and drafted gates/gate-1-2.md.

Decisions made, and why:
- Recommend B with banner ads + optional remove-ads purchase: weakest leader (4.14 from 406 ratings), low difficulty, maths checkable by hand.

Open problems:
- Play Store, AppGoblin, AppBrain and Chrome-Stats could not be opened directly in this session; figures are search-summary estimates, and search volume was not found.

Next stage needs to know:
- Awaiting Director's Gate 1 + 2 answer. Recheck the top competitors on the live store before Gate 3.

Files to read:
- apps/app-001/gates/gate-1-2.md, apps/app-001/research.md

## 2026-11-30 — Gate 1 + 2 decision — Coordinator

Done:
- Director answered two questions, then approved Idea A (Date Calculator) with changes. Recorded in status.md and company/decisions.md.

Decisions made, and why:
- Features IN: one screen for days between / add-subtract / weekdays only, live results; result in several units (days, weeks+days, months+days); shows its working with a clear "count the last day" switch; user-chosen weekend days and user-added days off (no built-in holiday lists); copy/share result as text; one banner ad, no pop-ups; offline, dark mode, large numbers, no sign-up.
- Features OUT (Director): deadline helper, home-screen countdowns. Also no "age" feature unless the Director asks.
- Monetization: banner ads only, as in the packet.

Open problems:
- Shared app template (Phase 2) still needed before the build.

Next stage needs to know:
- Design must make the 3 modes and the "count the last day" switch obvious; stand-out point vs rivals is a calm, ad-light, clear app.

Files to read:
- apps/app-001/status.md, apps/app-001/research.md (Idea A only), style/house-style.md

## 2026-11-30 — Design options — Designer

Done:
- Drew 3 options (A tabs/teal, B one scrolling page/indigo, C big result + mode switch/orange): main screen, key action, store icon each, as SVG in design/option-a, option-b, option-c. Drafted gates/design-gate.md.

Decisions made, and why:
- Recommend A: most familiar Android pattern, one job per screen, room for the working and the last-day switch.
- Main screens in light mode, key actions in dark mode, so both themes are shown. Banner ad strip is drawn as an honest grey placeholder at the bottom.
- Features per handover: no deadline helper, countdowns or age feature in any picture.

Open problems:
- Pictures are layout sketches; no SVG renderer was available here, so files were checked for valid XML but not viewed. Settings screen is not drawn.
- Awaiting Director's Design Gate answer; the house-style "Lessons from Design Gates" is still to be filled after it.

Next stage needs to know:
- After the answer: copy the chosen pictures to design/chosen/ and note requested changes. Shared app template (Phase 2) is still needed before the build.

Files to read:
- apps/app-001/gates/design-gate.md, apps/app-001/design/

## 2026-11-30 — Design Gate packet check — Coordinator

Done:
- Rendered and viewed all nine pictures; layout and text fit are fine. Checked the example maths against a calendar: all correct except the working-weeks line, fixed from "20 weeks and 3 working days" to "28 work weeks and 3 days" in all three key actions.
- Added one-picture previews per option (design/previews/) and linked them in the packet. Packet sent to the Director.

Next stage needs to know:
- Builder: working days expressed in weeks must use 5-day work weeks (or the user's own week length), not 7-day weeks.

## 2026-11-30 — Design options D and E — Designer

Done:
- Director asked for more infographics and less text. Drew two new options: D (rose; ring splitting 203 days into 143 / 58 / 2, timeline bar with month marks and flagged days off, icon chips) and E (green; month-by-month dot calendar Mar to Sep, stacked bar, bottom mode bar). Files in design/option-d and option-e; previews option-d.png and option-e.png. A, B, C unchanged. Packet updated with five columns.
- Rendered all pictures with a browser and looked at them; fixed overlaps. Numbers checked against a day-by-day count (203, 58, 2, 143).

Decisions made, and why:
- Recommend D: most infographic with least reading and still clear at phone size; A stays the safe fallback.
- Pattern, shape and labels carry meaning, not colour alone (hatch, hollow dot, diamond, On/Off with tick).

Open problems:
- E dots are small; check legibility on a real phone. Settings screen still not drawn.

Next stage needs to know:
- After the Director's choice, copy chosen pictures to design/chosen/ and fill "Lessons from Design Gates". Working days in weeks use 5-day work weeks.

Files to read:
- apps/app-001/gates/design-gate.md, apps/app-001/design/option-d/, option-e/

## 2026-11-30 — Options D and E check — Coordinator

Done:
- Viewed the rendered D and E pictures; numbers match the example, no clipped text. Packet updated with five options and sent to the Director.

Next stage needs to know:
- Small polish for whichever is chosen: the settings button looks like a target rather than a gear; in D the start and end markers use the same hollow circle although one is counted and one is not.

## 2026-11-30 — Design Gate decision — Coordinator

Done:
- Director approved option D. Copied to design/chosen/ with notes.md (build-time polish). House-style lesson added. Status set to paused.

Open problems:
- Build cannot start: the shared app template (Phase 2) does not exist yet.

Next stage needs to know:
- Builder: read design/chosen/ (pictures and notes.md) and the Gate 1 + 2 feature list in the earlier handover entry.

Files to read:
- apps/app-001/design/chosen/, apps/app-001/status.md

## 2026-12-01 — Phase 2 finished — Coordinator

Done:
- Shared template ready in `template/`; first Codemagic App check passed (Director). Status set to building.

Next stage needs to know:
- Builder: copy `template/` to `apps/app-001/app/` (package `com.aspstudio.datecalc`), follow `template/README.md`, set APP_DIR in `codemagic.yaml` to `apps/app-001/app`, set `adFreePurchaseEnabled` to false (ads only). Design: `design/chosen/` incl. notes.md.

Files to read:
- apps/app-001/status.md, apps/app-001/design/chosen/, template/README.md, the Gate 1 + 2 decision entry above
