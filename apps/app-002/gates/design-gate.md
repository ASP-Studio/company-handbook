# Design Gate — app-002: choose a design

**Date sent:** 2026-12-05

## Summary

- **Recommendation:** option A (Calm Teal), because it is the clearest for a first-time player, has the easiest size picker (five numbers always visible), and its teal circle and sand diamond are easy to tell apart even without colour.
- **Your answer:** choose one option, mix them ("A with C's colours"), or ask for new options.
- **Grid sizes (please confirm):** 4, 6, 8, 10 and 12 squares per side. I suggest dropping 14, see the size check below.
- **Same in all options:** back, forward and reset buttons (reset asks "Start this puzzle again?"), a free "check for mistakes" that marks wrong tiles with a red frame and a cross, "Watch an ad for a hint", an optional stopwatch with best time per size (the eye icon hides it), and one banner ad at the very bottom that never covers the grid or buttons. Each tile type has its own shape as well as its own colour, so colour-blind players can tell them apart.

## Options

| | Option A: Calm Teal | Option B: Ink and Paper | Option C: Warm Dusk |
| --- | --- | --- | --- |
| What makes it different | Light, quiet look. Teal circles and sand diamonds. Size numbers in a row at the top. Five labelled buttons under the grid. | Dark mode first, near black and white with a soft blue accent. Light tiles with a solid dot, dark tiles with an open ring. Size chosen from a drop-down at the top. Big "hint" button and a bottom bar. | Warm cream look. Red triangles and blue circles on large rounded tiles. Round buttons and size picker in a panel at the bottom. Shown on a 6 x 6 grid, so tiles are biggest. |
| Main screen | [view](../design/option-a/main-screen.svg) | [view](../design/option-b/main-screen.svg) | [view](../design/option-c/main-screen.svg) |
| Key action (check for mistakes) | [view](../design/option-a/key-action.svg) | [view](../design/option-b/key-action.svg) | [view](../design/option-c/key-action.svg) |
| Reset question | [view](../design/option-a/reset-confirmation.svg) | [view](../design/option-b/reset-confirmation.svg) | [view](../design/option-c/reset-confirmation.svg) |
| Store icon | [view](../design/option-a/store-icon.svg) | [view](../design/option-b/store-icon.svg) | [view](../design/option-c/store-icon.svg) |

## Size check: is a 14 x 14 grid tappable?

On a typical phone 360 to 412 dp wide, the grid is about 320 to 380 dp wide:

| Grid | Tile size on a narrow phone | On a wide phone | Verdict |
| --- | --- | --- | --- |
| 6 x 6 | about 53 dp | about 62 dp | Very comfortable |
| 8 x 8 | about 40 dp | about 47 dp | Comfortable |
| 10 x 10 | about 32 dp | about 38 dp | Fine |
| 12 x 12 | about 27 dp | about 32 dp | Tight on narrow phones, workable |
| 14 x 14 | about 23 dp | about 27 dp | Too small to tap reliably; Android advises at least 48 dp for touch targets |

Even the smaller sizes are below 48 dp, which is normal for puzzle grids, but 14 x 14 would cause mis-taps. **Proposed size set: 4, 6, 8, 10, 12.** The 4 x 4 is a quick warm-up and a gentle start for new players. If you prefer to keep 14 x 14, it would need pinch-to-zoom, which adds work and testing; say so and I will include it.

## Notes

- No mascots, adult and calm in all three. None of the banned names appear anywhere, and no outside brand artwork is used.
- All three support dark mode; B is shown in dark and A and C in light. Whichever you choose, the app will have both a light and a dark version.
- Text colours were chosen for good contrast; buttons are at least 48 dp tall in A and B, and 48 to 56 dp round in C. The grid tiles are the only smaller touch targets (see size check).
- The pictures are mock-ups with an example puzzle; the tiles shown are not a real solved puzzle.
- "Given tiles" (the fixed starting tiles) show a thin frame so players know they cannot change them.
