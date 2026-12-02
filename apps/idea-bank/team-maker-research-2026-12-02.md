# app-001 — idea research

**Date:** 2026-12-02
**Role:** Market scout
**Director's hint:** none ("Start a new app cycle"). First app, so the aim is low build difficulty and easy correctness checks, with real income potential.

## How the research was done, and its limits

- This session could not open Google Play or AppBrain pages directly (both are outside the session's allowed network). All ratings, review counts and install counts below come from **web search snapshots of the Play Store listings** and of AppBrain. They vary by country page and date, so they are approximate. Where no figure was found, this file says so.
- No keyword-volume tool was available, so "search words" are the phrases competing apps use in their titles, which is where Play Store search traffic lands. They are not measured volumes.
- Ideas checked and dropped before the shortlist:
  - **Date calculator (days between dates):** strong leaders already (one at about 4.6 stars, 15.7K reviews, 1M+ installs; another at 4.6 stars, 500K+ installs). Hard to beat.
  - **Board game score counter:** the leader "Score Counter: Count Anything" is ad-free and rated about 4.7 to 4.9 with 100K to 500K+ installs. Hard to beat.
  - **Unit price comparison for shopping:** weak leaders (3.9 and 4.0 stars, 10K+ installs each), but demand looks small and it sits close to the excluded finance category.

---

## Idea A — Team Maker (random and balanced teams)

**Pitch:** Type in who is playing, tap once, get fair teams; save your regular group for next week.

**Problem and who has it:** Anyone organising a pickup football or basketball game, a five-a-side league, a quiz night, a workplace event or an office game needs to split a group into fair teams quickly, without arguments. Pulling names from a hat is slow, and "captains pick" leaves the same people picked last.

**Search words:** "random team generator", "team generator", "team maker", "make teams", "split into teams", "team picker".

**Top competitors**

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Random Team Generator / Team Generator: Random Teams (L&H Applications) | about 3.6–3.9 (about 150–190 reviews) | 100K+ | Ads; reviews report lost player names, a balancing feature greyed out after an update, and the ad-removal purchase failing on some phones |
| Make Teams PRO (ALCales) | about 4.4 (843 reviews) | not found | Paid "PRO" app; no free entry point found in the results |
| Random Team Generator (Sefa Dönmez) | not found | not found | Ads plus a limit of 3 free shuffles a day |

Others: TeamGen (JD Mobile), Teams Maker (od.teammaker, last updated 2020), Random Team Generator (App4That, about 1,000 installs, last updated 2020).

**Why a new app can win:** The most-installed app is rated below 4.0 and its reviews name concrete faults (lost lists, broken balancing, broken purchase). Several others are old or limit free use. A clean app that does three things well (random teams, skill-balanced teams, "keep these two apart / together"), remembers groups, and never limits shuffles has a clear gap to fill.

**Monetization:** Free with a small banner ad, plus a one-time purchase to remove ads. Matches the charter's current phase, is already built into the shared template, and is the same model the leader uses, so users expect it. A banner does not get in the way of a one-tap tool.

**Difficulty:** Low. A list of names, a few options and one result screen. Everything stays on the phone.

**Correctness check:** Easy. Every person appears in exactly one team; team sizes differ by at most one; with skill levels, team totals are as close as possible; "keep apart" and "keep together" rules are always honoured. All can be tested automatically.

**Risks:**
- The leader may fix its bugs; the edge then rests on design and reliability.
- Names typed by the user are personal-ish information. They stay only on the phone and are never sent anywhere, which must be stated clearly in the privacy policy and Play's data-safety form.
- Teachers may use it in class; the app must be presented for general use, not aimed at children, to stay out of the excluded category.

---

## Idea B — Paint & Wallpaper Calculator

**Pitch:** Measure your walls, mark doors and windows, and see exactly how many litres or gallons of paint, or rolls of wallpaper, to buy.

**Problem and who has it:** Homeowners and renters doing a room makeover over-buy or run out of paint and wallpaper. Online calculators exist but are awkward on a phone in a half-empty room.

**Search words:** "paint calculator", "wall paint calculator", "how much paint", "wallpaper calculator", "paint estimator".

**Top competitors**

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Wall Paint Calculator (whiteflower10001) | 4.0 (159 reviews) | 50K+ (one search snapshot; not confirmed in a second) | Ads; reviews report wrong area results, zero gallons in some cases, and confusing units |
| Paint Calculator (ru.sotnik) | 3.7 (265 ratings) | about 100K (AppBrain) | Built for painting steel structures, not rooms; one review says it gave no result |
| Paint & Wallpaper Calculator (sk.bbmedia) | not found | not found | No ratings or installs found |

Others: Paint Calc (arqmedia), Paint and Tile Cost Calculator, Paint & Tiles Estimator. No ratings or installs found for these.

**Why a new app can win:** The leaders are rated 4.0 or lower, and reviews complain that the maths is wrong, which is exactly what a simple, carefully tested app can get right. Paint plus wallpaper in one clean, room-by-room app, with metric and US units, is not well served.

**Monetization:** Free with ads plus a one-time remove-ads purchase. Usage is occasional (one project at a time), so a paid-only app would struggle to be found; ads earn from the occasional user.

**Difficulty:** Low to medium. The arithmetic is simple; the screens for several walls, doors and windows, and two unit systems, take more care.

**Correctness check:** Easy for the arithmetic (worked examples by hand). Coverage per litre differs by paint, so the app must show its assumption and let the user change it.

**Risks:**
- Demand looks modest (installs found are in the 50K–100K range).
- Users may blame the app if their paint covers less than the default figure.
- People use it rarely, so ad income per user will be low.

---

## Idea C — Baking Converter (cups to grams by ingredient)

**Pitch:** Convert a recipe's cups and spoons to grams for the actual ingredient, flour, sugar, butter and more, and back again.

**Problem and who has it:** Home bakers following American recipes in cups, or European recipes in grams. A cup of flour and a cup of sugar weigh very different amounts, so a plain unit converter gives wrong results.

**Search words:** "cups to grams", "baking converter", "cooking converter", "kitchen converter", "cooking conversions".

**Top competitors**

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Kitchen converter (Nicolas Ancel) | about 4.6 (about 310–319 reviews) | 10K+ (Play); AppBrain says about 22K | Few flour types; reviewers want more ingredients |
| Cooking Unit Converter (umitapp) | about 4.4 (about 200 reviews) | not found | Recent reviews say adverts make it unusable |
| Cooking Conversions (Eric Wiener) | about 4.1–4.2 (105 reviews) | not found | No major complaint found; small user base |

Others: Baking and Cooking Converter (3.5, 30 reviews, a full-screen ad with no close button reported); Baking Measurements & Temp App (4.2, 52 reviews, intrusive ads).

**Why a new app can win:** The space is fragmented: no app found with large install counts, and the commonest complaint is heavy advertising. A tidy, light-ad converter with a good ingredient list can compete.

**Monetization:** Free with a banner plus a one-time remove-ads purchase. Kitchen use is repeat use, so the remove-ads purchase is attractive here.

**Difficulty:** Medium. The app is simple, but it needs a table of ingredient weights from a source free to use (for example the US government's public food data), and checking that table takes time.

**Correctness check:** Medium. The conversion is simple, but each ingredient weight has to be checked against a reliable reference, and published figures differ slightly.

**Risks:**
- Ingredient data must come from a source we may legally reuse; wrong weights lead to bad reviews.
- The best competitor is already rated about 4.6, so winning needs a better ingredient list, not just fewer ads.

---

## Recommendation

**Idea A, Team Maker, free with a banner ad plus a one-time remove-ads purchase.** It has the clearest proof of demand (the leader has 100K+ installs while rated below 4.0, with named faults), and it is the easiest of the three to build and to test automatically, which suits the company's first trip through the pipeline.

---

## Sources

Store listings (via web search snapshots):

- [Random Team Generator / Team Generator: Random Teams (L&H Applications)](https://play.google.com/store/apps/details?id=com.dir.norma.teamgenerator&hl=en_US)
- [Make Teams PRO (ALCales)](https://play.google.com/store/apps/details?id=com.alcales.maketeams&hl=en)
- [Random Team Generator (Sefa Dönmez)](https://play.google.com/store/apps/details?id=com.sefadonmez.randomteamgenerator)
- [TeamGen (JD Mobile)](https://play.google.com/store/apps/details?id=com.jdmobile.teamgen&hl=en)
- [Teams Maker (od.teammaker)](https://play.google.com/store/apps/details?id=com.od.teammaker&hl=en)
- [Random Team Generator (App4That)](https://play.google.com/store/apps/details?hl=en_US&id=com.randomteamgenerator)
- [Wall Paint Calculator](https://play.google.com/store/apps/details?id=com.whiteflower10001.Wall_Paint_Calculator&hl=en_US)
- [Paint Calculator (ru.sotnik)](https://play.google.com/store/apps/details?id=ru.sotnik.metallPainting&hl=en_IN) and [its AppBrain page](https://www.appbrain.com/app/paint-calculator/ru.sotnik.metallPainting)
- [Paint & Wallpaper Calculator (sk.bbmedia)](https://play.google.com/store/apps/details?id=sk.bbmedia.handwerkerrechner.maler)
- [Paint Calc (arqmedia)](https://play.google.com/store/apps/details?id=com.arqmedia.paintcalc&hl=en_US)
- [Kitchen converter (Nicolas Ancel)](https://play.google.com/store/apps/details?id=com.nancel.kitchenconverter) and [its AppBrain page](https://www.appbrain.com/app/kitchen-converter/com.nancel.kitchenconverter)
- [Cooking Unit Converter](https://play.google.com/store/apps/details?id=com.umitapp.cookingconverter&hl=en_US)
- [Cooking Conversions](https://play.google.com/store/apps/details?id=com.cookingconversions&hl=en) and [its AppBrain page](https://www.appbrain.com/app/cooking-conversions/com.cookingconversions)
- [Baking and Cooking Converter](https://play.google.com/store/apps/details?id=com.bunnybuns.bakingconverter&hl=en_US)
- [Baking Measurements & Temp App](https://play.google.com/store/apps/details?id=com.andromo.dev64890.app856546&hl=en_CA&gl=US)

Dropped ideas:

- [Date Calculator (ng-labs)](https://play.google.com/store/apps/details?id=com.ng_labs.dateandtime&hl=en-US), [Date Calculator (Noel Chew)](https://play.google.com/store/apps/details?id=com.leonw.datecalculator&hl=en_US)
- [Score Counter: Count Anything](https://play.google.com/store/apps/details?id=ua.napps.scorekeeper&hl=en_US)
- [Unit Price Comparison (Paul Koepke)](https://play.google.com/store/apps/details?id=com.paulkoepke.unitpricecomparison&hl=en_US), [Unit Price Calculator (Intemodino)](https://play.google.com/store/apps/details?id=air.com.intemodino.compareprices&hl=en_US)

Company files: `company/charter.md`, `company/budget.md`, `company/decisions.md`.
