# Design Gate — app-001 (Date Calculator): choose a design

**Date sent:** 2026-11-30

## Summary

- **Recommendation:** option D (ring and timeline), because you asked for more picture and less text, and D does that best while staying calm and easy to read. One ring shows at a glance how the days split into working days, weekends and days off, and one timeline bar shows where they fall between the two dates. If you prefer the plain, most familiar layout, A is the safe second choice.
- **Your answer:** choose one option, mix them ("D with A's tabs"), or ask for new options.
- **New since the first packet:** options D and E, drawn after you asked for more infographics and less text. A, B and C are unchanged.

All five options contain the same features you approved: days between two dates, add or subtract days, weekdays only, results that update as you type, the result in several units, "how we counted" with the weekday names of both dates, a clearly labelled "Count the last day too" switch, weekend days and your own days off (set in Settings), Copy and Share buttons, and one small banner ad strip at the bottom. The grey strip marked "Ad: banner placeholder" shows where the ad would sit. It never covers the controls, and there are no pop-ups. Deadline helper, countdowns and the age calculator are not in any option.

## Options

| | Option A: Tabs (teal) | Option B: One scrolling page (indigo) | Option C: Big result and mode switch (orange) | Option D: Ring and timeline (rose) | Option E: Calendar of dots (green) |
| --- | --- | --- | --- | --- | --- |
| What makes it different | Three tabs at the top (Between, Add / Subtract, Weekdays). One job per screen, the most standard Android layout. | No modes at all. Three cards stacked on one page, each with its own answer. You scroll rather than tap. | A large coloured result card at the top and a three-way switch below it. The number is the first thing you see. | A big number, then a ring that splits all the days into working days, weekends and days off, and a timeline bar from the first date to the last with month marks and your days off flagged. Short icon chips replace most sentences. | A big number, then a small calendar made of dots for every month from March to September. Working days, weekends and days off look different (filled dot, hollow dot, diamond). A coloured bar below sums it up. Modes sit in a bottom bar. |
| Main screen | [view](../design/option-a/main-screen.svg) | [view](../design/option-b/main-screen.svg) | [view](../design/option-c/main-screen.svg) | [view](../design/option-d/main-screen.svg) | [view](../design/option-e/main-screen.svg) |
| Key action | [view](../design/option-a/key-action.svg) | [view](../design/option-b/key-action.svg) | [view](../design/option-c/key-action.svg) | [view](../design/option-d/key-action.svg) | [view](../design/option-e/key-action.svg) |
| All three on one picture | [view](../design/previews/option-a.png) | [view](../design/previews/option-b.png) | [view](../design/previews/option-c.png) | [view](../design/previews/option-d.png) | [view](../design/previews/option-e.png) |
| Store icon | [view](../design/option-a/icon.svg) | [view](../design/option-b/icon.svg) | [view](../design/option-c/icon.svg) | [view](../design/option-d/icon.svg) | [view](../design/option-e/icon.svg) |

The main screens are shown in light mode and the key actions in dark mode, so you see both. Every option works in both. The key action in each picture is the same example: weekdays only, last day counted, with two of your own days off taken away, giving 143 working days.

## Trade-offs in one line each

- **A:** simplest and least surprising; one extra tap to switch job, and the three jobs do not share dates unless we add that.
- **B:** no tapping between modes and all three answers visible at once; the page is long, so the working and the switch are further down, and it is the busiest of the three.
- **C:** the most striking result and the easiest to read at a glance; the big card uses a lot of screen, and the strong orange is the boldest colour choice.
- **D:** the clearest picture of where the days went, with very little reading; the ring and the timeline take space, so the screen is fuller than A, and the rose colour is a bold choice.
- **E:** the most visual, you can see every single day, and it makes the weekends and days off easy to spot; the dots are small on a phone, so it is harder to read than D, and the bottom mode bar sits just above the ad strip.

## Notes

- Follows the house style: Material Design, one accent colour per app on a neutral background, light and dark mode, one banner at the bottom, large readable text, no text in the icon.
- Controls are drawn at least 48 dp tall. The pictures are sketches of layout, not final screens; exact spacing is set at build time.
- Colours were chosen for readable contrast in both modes. Final contrast is checked at the Checker stage.
- Example dates are only for illustration. The icons are original shapes: a calendar page (A), two dates joined by an arc (B), a plus sign (C), a ring with a clock (D), a grid of dots with one diamond (E).
- D and E use less text. Colour is never the only signal: weekends are hatched or hollow, days off are diamonds, and the switch shows a tick and the word On or Off. Weekend and day-off figures follow your Settings.
- In the examples, D and E show the same numbers as A to C: 202 days between the dates (203 with the last day counted), 143 working days after 58 weekend days and 2 days off.
- Weekend days default to Saturday and Sunday and can be changed in Settings. Days off are entered by the user; there are no built-in holiday lists.
- The example screens show only the settings link, not the Settings screen itself; Settings follows the house style (theme, privacy policy, version, weekend days, days off).
