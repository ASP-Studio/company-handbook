# app-001 — Market research

**Prepared by:** Market scout, 2026-12-02
**Phase:** Now — focused utilities and niche productivity (company/charter.md)
**Earlier apps to avoid repeating:** none (this is the first app)
**Director's hint:** none ("start a new app cycle")

## How the figures were gathered, and how far to trust them

- This session could not open Google Play pages directly (the store and one third-party tracker were blocked by the session's network settings). All figures below come from **web-search snapshots** of Google Play listings and of the third-party trackers AppBrain, AppGoblin and Chrome-Stats.
- Google Play shows install counts only as bands ("100K+" means at least 100,000). Tracker counts are estimates. Where two sources disagree, both are given.
- Snapshot dates vary (some are from 2025). Every figure should be treated as "roughly right, not current to the day". Where a figure could not be found, the text says **not found**.
- Ideas looked at and dropped: board-game score keeper (leader rated 4.8–4.9 with over 500K installs and no ads — hard to beat), resistor colour-code calculator (leaders rated 4.8–4.9, ad-free), recipe scaler (no Android figures found; search results were almost all iPhone apps), tile calculator (no ratings or install figures found).

---

## Idea A — Spin wheel decision picker (recommended)

**Working name:** "Fair Spin: Wheel Picker" (final name at the store-listing stage; must not use "Wheel of Fortune" or any other trademark)

**Pitch:** A calm spin-the-wheel picker for everyday choices, with every feature free, a single small banner ad, and no ad ever placed between the user and the spin.

**The problem and who has it:** People want a quick, fair way to choose — what to eat, who goes first, which task to do, a name from a group, a prize at a small event. Teachers, game-night hosts, couples, friends and small teams use these apps. The popular apps interrupt each spin with full-screen ads, or lock wheels behind weekly subscriptions.

**Search words:** spin the wheel, random picker, wheel decides, decision wheel, spin wheel picker, random name picker, decision maker.

**Top competitors** (Google Play figures from search snapshots):

| App | Rating | Installs | Main weakness (from reviews) |
| --- | --- | --- | --- |
| Spin The Wheel Picker Decides (StayHau) | 4.1 (37.1K reviews) | 10M+ | Ads called "invasive and difficult to dismiss"; previously free wheels moved behind a weekly subscription; one reviewer reports refunds refused three times |
| Spin The Wheel: Random Picker (Pipi Chick Studio) | 4.3 in one snapshot; 4.5–4.8 in other regional listings (sources disagree) | 1M+ | Ads before each spin in the free version; weekly subscription to remove ads called a "cash grab"; users ask for dark mode |
| Spin Wheel – Random Picker Kit | 3.8 (2.41K reviews) | 500K+ | "Continuous ads"; users cannot save their wheels |

Other related listings: Spin Wheel & Random Picker (KIM KHAI) 4.4, 100K+, complaint of "20 ads just to play one round"; Spin The Wheel – Random Picker (Xinger) 4.6 from 68 reviews, 10K+, complaint of a 30-second ad before each spin.

**Why a new app can win:**
- Demand is proven and large (a 10M+ leader and several 100K–1M+ apps), yet the leaders are rated 3.8–4.4 and the complaints are almost all about the same thing: ads in the way of the spin and subscriptions. That is exactly the weakness the criteria ask for.
- Our template's ad setup is a single bottom banner with no ad on first launch. We can promise in the listing: no full-screen ads, no ads before a spin, every wheel free, dark mode included, wheels saved on the phone.
- A one-time purchase to remove ads directly answers the "weekly subscription" complaint.

**Suggested monetization:** Free with ads plus a one-time purchase to remove ads. The audience is large and casual (ads earn from volume), and a cheap one-time unlock is the clearest contrast to competitors' weekly subscriptions. Both parts already exist in the shared template.

**Difficulty:** Medium. The logic is simple (pick a random slice), but the spinning wheel animation, editing and saving several wheels, and making the result feel fair take more design and build care than a plain calculator.

**How correctness is checked:** Tests can spin many thousands of times and confirm each slice wins about equally often (or in proportion to any weight the user sets), and that the slice under the pointer is always the one announced.

**Risks:**
- Crowded category: many near-identical apps; being found in search will take a good title, icon and screenshots. Google Play also rejects apps it sees as copies with no extra value, so the listing must state the real differences.
- Teachers use these apps in class. The app must **not** be presented as a children's app (that would bring it under Google's Families rules and conflict with the charter). The target age in Play Console should be set to adults and teens.
- Banner income per user is low; earnings depend on volume.
- Must avoid gambling look and wording (no coins, prizes, "jackpot"), even though no money is involved.

---

## Idea B — Feet-and-inch fraction tape calculator

**Working name:** "Tape Fraction Calculator"

**Pitch:** A calculator that adds, subtracts, multiplies and divides tape-measure lengths like 5' 3 7/16" and gives the answer rounded to the nearest 1/16, 1/32 or 1/64 inch — offline, no sign-in.

**The problem and who has it:** Carpenters, DIYers, deck and furniture builders in the US and Canada measure in feet, inches and fractions. Ordinary calculators need conversion to decimals and back, which causes mistakes.

**Search words:** feet inch calculator, fraction calculator inches, tape measure calculator, construction calculator, feet and inches fraction.

**Top competitors** (Google Play figures from search snapshots):

| App | Rating | Installs | Main weakness (from reviews) |
| --- | --- | --- | --- |
| Tape Measure Calculator (RandN Programming / Desert Towers) | 4.4 (1.15K reviews; AppBrain 4.39 from 1,120) | 100K+ | "See tape measure" view stopped working on newer phones; history broken; one reviewer says it needs internet; one reports a wrong answer when adding 3' 11.5" + 11" |
| Tape Measure Calculator Pro (same developer, paid) | 4.9 (76 reviews) | 1K+ (AppBrain estimate about 1.8 thousand) | Same history bug reported on Pixel phones; price not found |
| Tape Calc: Feet Inch Fraction (witty apps) | Not found | 100+ | New (updated September 2026); no reviews found; well-featured, free core with one-time Pro and no ads |

Other related listings: Construction Calculator: Feet (feature claims only; rating and installs not found); Fraction Calculator: Ruler (ByteBrewLabs; rating and installs not found). The best-known name in this trade, Construction Master Pro, is a paid app from Calculated Industries; its Android rating and installs were not found.

**Why a new app can win:** The best-known free Android app is rated 4.4 and reviewers report bugs on newer phones and an apparent need for internet. The strongest newer rival has only 100+ installs, so the field is not settled. A clean, correct, fully offline calculator with a tape-style result display can compete on reliability.

**Suggested monetization:** Free with ads plus a one-time remove-ads purchase. Tradespeople are used to paying once for a tool (the leader sells a paid Pro version), and the free version with a banner keeps the door open for hobbyists.

**Difficulty:** Medium. The arithmetic and rounding are straightforward, but a comfortable keypad for typing feet, inches and fractions takes careful design.

**How correctness is checked:** Every answer can be compared with hand-worked examples and exact fraction arithmetic; a large test table is easy to write.

**Risks:**
- Smaller audience (mostly US and Canada, a trade niche); search volume figures were not found.
- Users will lose trust after a single wrong answer; rounding rules must be exact and explained.
- Several new competitors appeared in 2026, so the niche may fill up.

---

## Idea C — Concrete bag calculator

**Working name:** "Concrete Bag Calculator"

**Pitch:** Enter the size of a slab, footing, post hole or step, and see straight away how much concrete you need — in cubic yards, cubic metres and number of 40, 60 or 80 lb (20, 25 or 40 kg) bags.

**The problem and who has it:** Homeowners and small contractors pouring a patio, fence posts or a shed base want to know how many bags to buy. The most popular app recently removed the bag count from its main screen, which is the number many users want most.

**Search words:** concrete calculator, how many bags of concrete, concrete bag calculator, cement calculator, slab calculator.

**Top competitors** (Google Play figures from search snapshots):

| App | Rating | Installs | Main weakness (from reviews) |
| --- | --- | --- | --- |
| Concrete Calculator (Pixelsdo Mobile) | 4.8 (about 10.9K reviews) | 1M+ (AppBrain estimate 2 million) | Recent update stopped showing bag count on the main screen ("was a 5-star app until the latest update"); ads now "pop up every now and then" |
| Civil: Concrete Calculator (Futuretech Apps) | 4.4 | 100K+ | Users ask for an area calculator |
| Concrete Calculator (Calculation World) | 4.3–4.35 (654 ratings) | 50K+ | Users ask for bag quantities for premixed concrete; last updated August 2025 |

Also seen: Builder Calculator – Concrete, 4.19 from 773 ratings (2025 snapshot), installs not found.

**Why a new app can win:** The top app is strong (4.8, 1M+) but recent reviews show its users are unhappy about the bag count disappearing and about more pop-up ads. A focused app that always shows bags first, never uses pop-up ads, and covers the common shapes could catch those users and the second-tier apps' users.

**Suggested monetization:** Free with ads plus a one-time remove-ads purchase. The leader also sells an ad-free paid version, which shows people will pay once to remove ads in this category.

**Difficulty:** Low. A handful of shapes, simple volume formulas, and a fixed table of bag yields.

**How correctness is checked:** Volumes are simple geometry; results can be checked against hand calculations and against the yield printed on bag packaging.

**Risks:**
- The leader is rated 4.8 with 1M+ installs; if it restores the bag count, our main advantage weakens.
- Bag yields differ slightly between products; the app must state its assumptions, let users change the yield, and carry an "estimate only" note. We must not name concrete brands (trademarks).
- Seasonal demand (more in spring and summer).

---

## Comparison at a glance

| | A: Spin wheel | B: Tape fraction calculator | C: Concrete bag calculator |
| --- | --- | --- | --- |
| Size of demand (largest competitor installs) | 10M+ | 100K+ | 1M+ |
| Leader's rating | 4.1 | 4.4 | 4.8 |
| Clear weakness to attack | Intrusive ads, weekly subscriptions | Bugs on new phones, possible internet need | Bag count removed, more pop-up ads |
| Difficulty | Medium | Medium | Low |
| Ease of checking correctness | Good (statistical tests) | Very good | Very good |

## Recommendation

Choose **Idea A, the spin wheel decision picker, free with a banner ad plus a one-time remove-ads purchase**. It has by far the largest proven demand and its leaders are rated 3.8–4.4 mainly because of ads and subscriptions, which our template's single-banner, pay-once model answers directly.

(Close second: Idea B, for a smaller but less crowded niche with very easy correctness checks.)

## Figures that could not be found or verified

- Google Play search volume for any of the search words (no source available).
- Live, same-day ratings and installs for every app: all are search snapshots, some from 2025.
- Pipi Chick Studio's rating: 4.3 in one snapshot, 4.5–4.8 in others.
- Tape Calc (witty apps) rating; Construction Calculator: Feet rating and installs; Construction Master Pro Android figures; Tape Measure Calculator Pro price.
- Builder Calculator – Concrete installs.
- Income per user for banner ads in these categories.

## Sources

Google Play listings (seen through web search results; the store could not be opened directly from this session):

- Spin The Wheel Picker Decides — https://play.google.com/store/apps/details?id=com.randompicker.wheeldecides.randomnamepicker.spinthewheel
- Spin The Wheel: Random Picker (Pipi Chick Studio) — https://play.google.com/store/apps/details?id=com.random.randomspinwheel.randomselection
- Spin Wheel – Random Picker Kit — https://play.google.com/store/apps/details?id=com.spinthewheel.roulettedecision
- Spin Wheel & Random Picker (KIM KHAI) — https://play.google.com/store/apps/details?id=com.spinwheel.decision.randompicker
- Spin The Wheel – Random Picker (Xinger) — https://play.google.com/store/apps/details?id=org.xinger.spinthewheel
- Tape Measure Calculator — https://play.google.com/store/apps/details?id=com.RandNprograming.tapemeasurecalculator
- Tape Measure Calculator Pro — https://play.google.com/store/apps/details?id=com.deserttowersprogramming.tapemeasurecalculator
- Tape Calc: Feet Inch Fraction — https://play.google.com/store/apps/details?id=com.wittyapps.tapecalc
- Construction Calculator: Feet — https://play.google.com/store/apps/details?id=com.feetinchcalc.app
- Fraction Calculator: Ruler — https://play.google.com/store/apps/details?id=com.chronoslabs.fraction_calculator
- Concrete Calculator (Pixelsdo Mobile) — https://play.google.com/store/apps/details?id=com.pixelsdo.concretecalculator
- Concrete Calculator Pro (Pixelsdo Mobile) — https://play.google.com/store/apps/details?id=com.pixelsdo.concretecalculatorpro

Third-party trackers:

- AppBrain, Tape Measure Calculator — https://www.appbrain.com/app/tape-measure-calculator/com.RandNprograming.tapemeasurecalculator
- AppBrain, Tape Measure Calculator Pro — https://www.appbrain.com/app/tape-measure-calculator-pro/com.deserttowersprogramming.tapemeasurecalculator
- AppBrain, Concrete Calculator (Pixelsdo) — https://www.appbrain.com/app/concrete-calculator/com.pixelsdo.concretecalculator
- AppBrain, Concrete Calculator (Calculation World) — https://www.appbrain.com/app/concrete-calculator/calculation.world.concretecalculator
- AppBrain, Concrete Engineering Calc. (alternatives list with Civil: Concrete Calculator figures) — https://www.appbrain.com/app/concrete-engineering-calc/com.sis.UniversalConcreteCalculator
- Chrome-Stats, Concrete Calculator (Calculation World) — https://chrome-stats.com/d/calculation.world.concretecalculator
- Chrome-Stats, Builder Calculator – Concrete — https://chrome-stats.com/d/ainkstudio.bricksandconcrete
- Chrome-Stats, Civil: Concrete Calculator — https://chrome-stats.com/d/com.futuretech.concretecalculator

Dropped ideas (for the record):

- Chrome-Stats, Score Counter: Count Anything — https://chrome-stats.com/d/ua.napps.scorekeeper
- AppGoblin, Score Counter: Count Anything — https://appgoblin.info/apps/ua.napps.scorekeeper
- Google Play, Resistor Color Code Calculator (GermanFSD) — https://play.google.com/store/apps/details?id=com.germanfsd.resistorcolorcalculator
- AppBrain, Resistor Color Code Calculator (Brandon Cano) — https://www.appbrain.com/app/resistor-color-code-calculator/com.brandoncano.resistancecalculator
