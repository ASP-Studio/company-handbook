# Design Gate — app-001 (Date Calculator): choose a design

**Date sent:** 2026-11-30

## Summary

- **Recommendation:** option A (tabs), because it is the most familiar Android pattern, keeps each of the three jobs on its own clear screen, and leaves room for the working and the "count the last day" switch without crowding.
- **Your answer:** choose one option, mix them ("A with C's colours"), or ask for new options.

All three options contain the same features you approved: days between two dates, add or subtract days, weekdays only, results that update as you type, the result in several units, "how we counted" with the weekday names of both dates, a clearly labelled "Count the last day too" switch, weekend days and your own days off (set in Settings), Copy and Share buttons, and one small banner ad strip at the bottom. The grey strip marked "Ad: banner placeholder" shows where the ad would sit. It never covers the controls, and there are no pop-ups. Deadline helper, countdowns and the age calculator are not in any option.

## Options

| | Option A: Tabs (teal) | Option B: One scrolling page (indigo) | Option C: Big result and mode switch (orange) |
| --- | --- | --- | --- |
| What makes it different | Three tabs at the top (Between, Add / Subtract, Weekdays). One job per screen, the most standard Android layout. | No modes at all. Three cards stacked on one page, each with its own answer. You scroll rather than tap. | A large coloured result card at the top and a three-way switch below it. The number is the first thing you see. |
| Main screen | [view](../design/option-a/main-screen.svg) | [view](../design/option-b/main-screen.svg) | [view](../design/option-c/main-screen.svg) |
| Key action | [view](../design/option-a/key-action.svg) | [view](../design/option-b/key-action.svg) | [view](../design/option-c/key-action.svg) |
| All three on one picture | [view](../design/previews/option-a.png) | [view](../design/previews/option-b.png) | [view](../design/previews/option-c.png) |
| Store icon | [view](../design/option-a/icon.svg) | [view](../design/option-b/icon.svg) | [view](../design/option-c/icon.svg) |

The main screens are shown in light mode and the key actions in dark mode, so you see both. Every option works in both. The key action in each picture is the same example: weekdays only, last day counted, with two of your own days off taken away, giving 143 working days.

## Trade-offs in one line each

- **A:** simplest and least surprising; one extra tap to switch job, and the three jobs do not share dates unless we add that.
- **B:** no tapping between modes and all three answers visible at once; the page is long, so the working and the switch are further down, and it is the busiest of the three.
- **C:** the most striking result and the easiest to read at a glance; the big card uses a lot of screen, and the strong orange is the boldest colour choice.

## Notes

- Follows the house style: Material Design, one accent colour per app on a neutral background, light and dark mode, one banner at the bottom, large readable text, no text in the icon.
- Controls are drawn at least 48 dp tall. The pictures are sketches of layout, not final screens; exact spacing is set at build time.
- Colours were chosen for readable contrast in both modes. Final contrast is checked at the Checker stage.
- Example dates are only for illustration. The icons are original shapes: a calendar page (A), two dates joined by an arc (B), a plus sign (C).
- Weekend days default to Saturday and Sunday and can be changed in Settings. Days off are entered by the user; there are no built-in holiday lists.
- The example screens show only the settings link, not the Settings screen itself; Settings follows the house style (theme, privacy policy, version, weekend days, days off).
