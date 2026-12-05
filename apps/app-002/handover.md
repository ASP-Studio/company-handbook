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
