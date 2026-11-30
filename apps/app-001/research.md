# app-001 — Idea research

**Stage:** idea research (Market scout) · **Date:** 2026-11-30 · **Phase:** focused utilities, "Now" monetization only

## How this research was done, and its limits

- This session could not open Google Play pages directly, or the tracker sites AppGoblin, AppBrain and Chrome-Stats. All figures below come from **web search result summaries** of those tracker sites. They are third-party snapshots taken on different dates, and install counts are lower bounds (for example "167.7K+").
- **Not verified:** live Play Store ratings and installs, the wording of recent Play reviews for most apps, and how often people search each phrase. Google does not publish search volume, and no keyword tool was available. The search words listed come from the names competitors use, which shows the words they target, not how many people search them.
- Before Gate 3, the Store and compliance stage should check the top competitors on the live store listing.
- First app, so low difficulty and low policy risk weigh most. Ideas that were checked and set aside: tally counter (the leaders are strong: about 2.9M installs at 4.84 stars, and about 703K at 4.64), knitting row counter (leader at about 1M installs and 4.79), concrete calculator (leader at about 1.8M and 4.87), chess clock (Chess.com's app at about 9.8M and 4.59), and paint calculator (the demand found was very small).

---

## Idea A — Date Calculator (days between dates, add or subtract days)

**Pitch:** A clean, fast date calculator: days between two dates, a date plus or minus N days, weekdays only, and "how old is something", with no full-screen ads.

**Problem and who has it:** People need to count days for deadlines, notice periods, trips, warranties, project plans and anniversaries. Doing it by hand or with a calendar invites mistakes. The users are office workers, students, travellers and anyone planning ahead.

**Search words:** date calculator, days between dates, day counter, add days to date, date difference, age calculator, workday calculator.

**Top competitors (third-party estimates):**

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Date Calculator (ng-labs) | 4.57–4.59 from about 15K ratings | about 1.2M+ | Strong app. Its share of 1-star ratings rose over the tracking period, and one review asks the developer to fix add and subtract. |
| Date & Time Calculator (GBSoft) | 4.24 from about 3.8K ratings | about 1.1M+ | Ad-supported (100% ad revenue, per tracker). First released in 2015. Review text not found. |
| Age & Date Calculator (Blackfinch) | 4.17 from about 1.9K ratings | about 738K+ | Ad-supported. Below 4.3. Review text not found. |

In this category, reviews of *other* date and age calculator apps (not the three above) complain about full-screen pop-up ads at start-up and during calculations.

**Why a new app can win:** There is clear demand: three apps above about 700K installs each. Two of the top three are below 4.3, and the category has a known ad complaint. A tidy app with only banner ads and a weekday option has a real angle. **Against it:** a newcomer has to compete for ranking with apps that have thousands of ratings.

**Monetization:** free with banner ads only (no full-screen ads), because short, repeated use suits small banners. A one-time "remove ads" purchase can come later.

**Difficulty:** low. Correctness is easy to check against any calendar. The only care points are leap years and month ends.

**Risks:** crowded field, so discovery is the main risk. If an "age" feature is added, the app must not store birth dates (it would not need to). Low policy risk.

---

## Idea B — Tile & Floor Calculator (recommended)

**Pitch:** Enter the room and tile sizes and get the number of tiles and boxes, with a waste allowance, in metric or imperial units. Works offline, no sign-up, no clutter.

**Problem and who has it:** DIY renovators and small contractors need to know how many tiles or boxes to buy for a floor or wall. Buying too few means a second trip and maybe a mismatched batch. Buying too many wastes money. The maths is simple but easy to get wrong with units, gaps and waste.

**Search words:** tile calculator, floor tile calculator, flooring calculator, tiles calculator floor and wall, tile estimator.

**Top competitors (third-party estimates):**

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Floor & Wall Tiles Calculator (Dear Apps Corner) | 4.14 from 406 ratings | about 168K+ | The leader is below 4.3 with few ratings. Fully ad-funded. Review text not found. |
| MeasureSquare Tile Calculator | 2.50 from 30 ratings | about 18.7K+ | Last updated January 2017, so it is outdated. |
| Tile Calculator (Ruthenium Alpha) | no rating yet | about 4.6K+ | Small and unproven. Built with a beginner app-maker tool, per its package name. |

On iOS, a reviewer of a similar app complained that it "only uses the total space" and ignores layout and cuts. Newer iOS apps add waste settings and cut lists. On Android, the gap looks open.

**Why a new app can win:** The leader is weak (4.14 from only 406 ratings) and the runner-up is abandoned. So a careful, well-reviewed app could reach the top results with far fewer ratings than in Ideas A or C. Clear features to add: wall and floor modes, several rectangles per room, a waste percentage, tiles per box, and metric or imperial units.

**Monetization:** free with banner ads, plus an optional one-time "remove ads" purchase. Users come back during a renovation, and contractors may pay to remove ads. If the Director wants the very simplest first build, start with ads only and add the purchase at Gate 4.

**Difficulty:** low. It is area and division maths, which is fully checkable by hand. Most of the effort goes into clear input screens.

**Risks:** smaller market than A (the leader has about 168K installs, not 1M). Some users will want a visual layout or cut plan, which is medium difficulty and should wait for a later version. Wrong results could cost users money, but careful tests and a "check before you buy" note cover this. Low policy risk.

---

## Idea C — Game Score Keeper (board and card games)

**Pitch:** Track scores for any board or card game: players, rounds, a full round history, undo, and a running total, with no ads in the middle of a game.

**Problem and who has it:** Families and friends playing card games, dominoes or board games keep score on paper, which gets lost and miscounted.

**Search words:** score keeper, score counter, scoreboard, point counter, game score tracker.

**Top competitors (third-party estimates):**

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Score Counter: Count Anything (napps) | 4.9 (about 4.2K ratings) | about 500K+ on Play, about 765K–800K per trackers | Very strong, updated July 2026. Hard to beat. |
| Score Keeper (Dave Danner) | 3.61 from 174 ratings | 100K+ (about 187K per one tracker) | Last updated December 2020, and below 4.3. |
| KeepScore (Martini) | 3.7 (developer page) | not found | Review text not found. |

Reviews of another score app (ScoreKeeper by Jester Dev) complain about missing round history, missing undo and redo, and ads that cannot be removed.

**Why a new app can win:** Several mid-tier apps are dated or poorly rated, and the review complaints point to clear features. But the leader is excellent, so winning needs a sharper focus, such as round-by-round history and target-score alerts.

**Monetization:** free with banner ads plus a one-time "remove ads" purchase, because people play repeatedly and full-screen ads mid-game annoy them.

**Difficulty:** low to medium (players, rounds, history, undo, saving games on the phone).

**Risks:** a strong leader at 4.9. The app must not use game brand names (for example, specific card game titles) in the listing. Low policy risk.

---

## Recommendation

**Idea B, Tile & Floor Calculator, free with banner ads plus an optional one-time "remove ads" purchase.** It has the weakest competition found (a 4.14 leader with only 406 ratings, and an abandoned runner-up), it is low difficulty, and it is fully checkable by hand, which suits a first app that is meant to prove the pipeline. Idea A has more demand but a more crowded top. It is a good second app once we have experience.

---

## Sources

All accessed 2026-11-30 through web search summaries. Direct page access to play.google.com, appgoblin.info, appbrain.com and chrome-stats.com was blocked in this session.

- AppGoblin — Floor & Wall Tiles Calculator: https://appgoblin.info/apps/com.whiteflower10001.Tile_Calculator
- AppGoblin — MeasureSquare Tile Calculator: https://appgoblin.info/apps/com.measuresquare.tile_calc
- AppGoblin — Tile Calculator (Ruthenium Alpha): https://appgoblin.info/apps/appinventor.ai_rutheniumalpha.TileCalculator
- App Store — Tile Calculator, Flooring calc (review on total-area-only): https://apps.apple.com/us/app/id1512725104
- App Store — TilePlan – Flooring Calculator: https://apps.apple.com/us/app/id6757448714
- AppGoblin — Date Calculator (ng-labs): https://appgoblin.info/apps/com.ng_labs.dateandtime and /trends
- Chrome-Stats — Date Calculator (ng-labs): https://chrome-stats.com/d/com.ng_labs.dateandtime
- AppGoblin — Date & Time Calculator (GBSoft): https://appgoblin.info/apps/com.gbsoft.datescalculator
- AppGoblin — Age & Date Calculator (Blackfinch): https://appgoblin.info/apps/com.blackfinch.dateagecalculator
- JustUseApp — reviews of The Date Calculator PRO and Date and Time Calculator (ad complaints): https://justuseapp.com/en/app/1045043882/the-date-calculator-pro/reviews , https://justuseapp.com/en/app/552798167/date-and-time-calculator/reviews
- AppGoblin / Chrome-Stats / APKCombo — Score Counter: Count Anything: https://appgoblin.info/apps/ua.napps.scorekeeper , https://chrome-stats.com/d/ua.napps.scorekeeper , https://apkcombo.com/score-counter-count-anything/ua.napps.scorekeeper/
- AppBrain / Chrome-Stats — Score Keeper (Dave Danner): https://www.appbrain.com/dev/Dave+Danner/ , https://chrome-stats.com/d/codepath.apps.demointroandroid
- Google Play developer page — KeepScore (Martini): https://play.google.com/store/apps/developer?id=Martini
- Chrome-Stats — ScoreKeeper (review complaints; the search summary did not make clear which listing the quoted reviews belong to): https://chrome-stats.com/d/pl.patraa.scorekeeper
- AppGoblin — tally counters (A Counter, Strichliste, others): https://appgoblin.info/apps/de.cliff.strichliste , https://appgoblin.info/apps/com.dilongdann.counter
- AppGoblin — My Row Counter: https://appgoblin.info/apps/com.row_counter
- AppGoblin — Concrete Calculator (Pixelsdo): https://appgoblin.info/apps/com.pixelsdo.concretecalculator
- AppGoblin — Chess Clock (Chess.com): https://appgoblin.info/apps/com.chess.clock
- AppGoblin — Paint Calculator Pro: https://appgoblin.info/apps/com.paintcalculatorpro
