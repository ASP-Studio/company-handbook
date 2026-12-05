# app-002 — Market research

**Prepared by:** Market scout, 2026-12-04
**Phase:** Games brought forward. The charter puts "light casual games and puzzles" in its later phase. The Director asked for a logic and puzzle game for this app (decision 2026-12-04). Real-time action games and apps aimed at children are still excluded.
**Earlier apps to avoid repeating:** app-001, Fair Spin: Wheel Picker (a utility, so there is no overlap)
**Director's hint:** "I want this time to make logic&puzzle game"

## How the figures were gathered, and how far to trust them

- This session could not open Google Play or the trackers directly (play.google.com, AppBrain, AppGoblin, Chrome-Stats and BlueStacks were all blocked by the session's network settings). All figures below come from **web-search snapshots** of these pages. Most come from the third-party tracker AppGoblin, plus a few from AppBrain and Google Play.
- AppGoblin and AppBrain install counts are **estimates**, not Google's own figures. Google Play itself shows only bands such as "1M+". Snapshot dates vary between 2025 and 2026. Where two sources disagree, both are given. Where a figure could not be found, the text says **not found**.
- Many review complaints found by search came from Apple's App Store versions of the same games. Each one is marked as iPhone where that applies.
- **An important pattern:** in logic puzzles, the well-made leaders are rated 4.4–4.8. That is higher than the usual guide of "below about 4.3". The weakness to attack is therefore not poor quality. It is **ads that interrupt play, expensive ad removal or weekly subscriptions, and puzzles that are locked or limited**. The ideas and the recommendation take this into account.
- **Looked at and dropped:**
  - Ball and water sorting games: huge demand, but crowded with very large, well-rated players (for example, Water Sort! Color Match Puzzle has about 31.4M installs and a 4.66 rating; Ball Sort Master has about 11M installs and 4.66). They are also bright and toy-like, which leans towards a children's look.
  - Star-placement puzzles of the "queens" type: good demand from the LinkedIn daily game "Queens", but the leader is rated 4.76 (about 307K installs). Generating fair region shapes with one solution is harder than for Idea A, and the audience overlaps with Idea A.
  - Path-linking puzzles in the style of the well-known "Flow" games: dominated by Big Duck Games' brand. A copy would be hard to tell apart and close to a branded game.
  - Light-switching puzzles: very easy to build, but the best-known name ("Lights Out") is a historic toy brand, and search demand figures were not found.

---

## Idea A — Two-colour grid logic puzzle (binary puzzle) (recommended)

**Working name:** "Even Grid: Binary Logic" (the final name comes at the store-listing stage). The names "Binairo" (registered in the US and, per Wikipedia, in the EU), "Takuzu" (EU, per Wikipedia), "Binero" (France) and LinkedIn's "Tango" must **not** be used in the name. Using generic words like "binary puzzle" in the description is normal practice.

**Pitch:** Fill a grid with two colours so that every row and column is balanced, with no three of a kind in a row. Unlimited fresh puzzles at five sizes, free, with one small banner ad and no ad between puzzles.

**The problem and who has it:** Adults who enjoy short logic puzzles, often on a commute or coffee break. The puzzle type became much better known after LinkedIn launched its daily "Tango" game in October 2024. LinkedIn gives only one puzzle a day, so players look for more. The existing Android apps are small, and some interrupt play with ads.

**Search words:** binary puzzle, takuzu, binairo, tango puzzle, logic grid puzzle, 0h h1, daily logic puzzle, unlimited tango. (Search-volume figures were not found.)

**Top competitors** (Android figures from search snapshots):

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Tic-Tac-Logic: X or O? (Conceptis) | 4.72 (2.2K ratings) | about 231K (AppGoblin estimate) | Strong, but it uses X and O symbols and Conceptis's paid-puzzle-pack model. Its exact pricing was not found |
| Rumba: Daily Binary Puzzle (Guriddo) | 4.46 (1.9K ratings); Google Play developer page shows 4.5 | about 114K (AppGoblin estimate) | Focused on one daily puzzle and leaderboards; ads and in-app purchases (per the iPhone listing). Written user complaints were not found |
| Binary Sudoku+ (Spark & Spiral) | 4.41 (145 ratings) | about 12K (AppGoblin estimate) | Small; weaknesses not found |

Also seen: Binary Twist (brennerd), 4.76 from 158 ratings, about 8.3K installs; Tango Game (gatch), 10K+ installs on Google Play, 94 reviews, with one reviewer criticising the ads and the quality of the hints (rating not found). Several brand-new rivals (2026) have under 100 installs.

**Why a new app can win:**
- Demand has grown recently, because of LinkedIn's game. Yet no Android app has clearly taken the lead: the biggest pure binary-puzzle app has about 114K installs. Compare that with the tens of millions for nonograms.
- The common complaint in this genre is ads that interrupt play. A banner-only app with unlimited puzzles and no daily cap answers both that and the "only one a day" limit.
- Puzzles are generated on the phone, so there is no level pack to write or license, and the supply never runs out.

**Suggested monetization:** Free with one bottom banner ad. The audience is casual and broad, so income comes from volume, and the template already has the banner. Hints come from logic, not ads: a "check for mistakes" button and a "show one logical step" hint, both free. (The options for a rewarded ad and for a paid version are discussed below the ideas.)

**Difficulty:** Low to medium. The rules are simple, and both generating puzzles and proving that each has exactly one solution are well understood for this puzzle type. The work goes into making play feel good: tapping to cycle colours, undo, the hint that explains one step, and a clear "solved" moment.

**How correctness is checked:** Very good. The Checker can generate thousands of puzzles at every size in an automatic test, and a solver can confirm that each one has **exactly one** solution, that it follows all the rules, and that the hint never suggests a wrong move.

**How to keep it clearly adult or general:** A calm, minimal look (two muted colours or black and white tiles, no mascots or cartoon characters). The wording uses "logic", "focus", "brain training" (not "kids" or "fun for all ages"). Store pictures show the grid, not characters. Target audience in Play Console: 18 and over (or 13 and over).

**Risks:**
- Smaller audience than nonograms. Search volume was not found.
- LinkedIn's popularity could fade. The puzzle type itself is older (from about 2009) and has steady fans.
- Several new rivals appeared in 2026, so the niche may fill up. Speed and polish matter.
- Trademarks: we must not use the names Binairo, Takuzu, Binero or Tango in the app name or icon.

---

## Idea B — Bridge-building island puzzle (hashi type)

**Working name:** "Island Links: Bridge Logic" (final name later). The Japanese genre name "Hashiwokakero" is associated with the puzzle publisher Nikoli. To be safe, we use "bridges puzzle" as the generic term and keep "hashi" out of the app name.

**Pitch:** Connect numbered islands with straight bridges so that each island has as many bridges as its number and all islands join into one group. Unlimited generated puzzles, banner-only ads, no subscriptions.

**The problem and who has it:** Adults who like calm, pen-and-paper-style logic. One of the two leading Android apps is reported to charge a weekly subscription to remove ads.

**Search words:** bridges puzzle, hashi, hashiwokakero, connect islands puzzle, logic bridges. (Search-volume figures were not found.)

**Top competitors** (Android figures from search snapshots):

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Hashi (Bridges) (Pipi Chick Studio) | 4.52 (about 17.7K ratings, AppBrain) | about 1.2M (AppBrain); about 150 new downloads a day | Contains ads. One reviewer says the premium (ad-free) version costs 115 kr **a week** (about $10 a week) and calls it "insane" |
| Hashi: Bridges (Conceptis) | 4.74 (6.6K ratings, AppGoblin) | about 394K (AppGoblin) | Strong and ad-free per its iPhone listing; free supply is a weekly bonus puzzle, and more puzzles are bought in packs (prices not found) |
| Hashi - Building Bridges (CPKI) | Not found | Not found | Seen only as a title on the developer page |

**Why a new app can win:** There is proven demand (1.2M+ installs for the leader), and a clear pricing complaint about weekly subscriptions, the same complaint that we answered in app-001. Unlimited free generated puzzles with a single banner would contrast with both a subscription and paid puzzle packs.

**Suggested monetization:** Free with one bottom banner ad, for the same reasons as Idea A.

**Difficulty:** Medium. Drawing and tapping bridges between islands on a phone screen needs careful design (fat fingers, crossing bridges, double bridges). Generating puzzles with exactly one solution needs a stronger solver than Idea A.

**How correctness is checked:** Good. A solver can confirm that every generated puzzle has exactly one solution and that the "solved" check accepts only correct boards. It takes a bit more test design than Idea A.

**How to keep it clearly adult or general:** A map or blueprint look with thin lines, muted colours and plain numbers. No cartoon islands or animals. The same audience setting as A.

**Risks:**
- Both leaders are rated 4.5 or higher, so we win on price and ads, not on quality alone.
- The touch controls are the hardest part to get right, and gameplay testing on a real phone matters more here.
- The genre name "hashi" in the description should be checked at the store-listing stage.

---

## Idea C — Picture grid logic puzzle (nonogram type)

**Working name:** "Grid Reveal: Number Logic" (final name later). "Picross" is a Nintendo trademark and must not be used. "Nonogram" is a generic genre word, but the largest competitor's brand is "Nonogram.com", so we keep it out of our name.

**Pitch:** Use the number clues beside each row and column to fill cells and reveal a hidden pattern. Every puzzle is solvable by logic alone, there is a banner ad only, and no ad interrupts play.

**The problem and who has it:** The largest audience of the three (adults who like number logic and a picture reward). The leader is reported to show frequent ads, and that is the main complaint.

**Search words:** nonogram, picture cross, griddlers, hanjie, paint by numbers logic, picture logic puzzle. (Search-volume figures were not found.)

**Top competitors** (Android figures from search snapshots):

| App | Rating | Installs | Main weakness |
| --- | --- | --- | --- |
| Nonogram.com – Puzzle Games (Easybrain) | 4.47 (about 859K ratings, AppGoblin); Google Play shows 50M+ downloads and about 900K reviews | about 64.7M (AppGoblin) | Ads are the main complaint. Quoted user: "30 seconds play, 2 minutes of ads" (source: an AI-written summary page, so treat it with care). Ad removal sold at $9.99–$14.99 on iPhone |
| Nonogram Color – Logic Puzzle (Easybrain) | 4.29 (about 86K ratings, AppGoblin) | about 10.5M (AppGoblin) | One iPhone reviewer: ads "so frequent and intrusive that I can't even play" |
| Other nonogram apps (several, under different "picture cross" names) | Not found | Not found | Not checked in detail |

**Why a new app can win:** The demand is by far the largest of the three, the main complaint is ads, and the second leader is rated below 4.3. Even a very small share of this audience is a lot of players.

**Suggested monetization:** Free with one bottom banner ad.

**Difficulty:** Medium to high. A picture puzzle needs good pictures, and we cannot copy them. Pictures generated by the computer tend to look like random noise, so we would either design a set of our own simple patterns or accept abstract patterns, which are less rewarding. Large grids are also hard to play on a phone (zoom and pan).

**How correctness is checked:** Good. A line-by-line solver can confirm that every puzzle can be solved by logic alone without guessing, and the Checker can test every puzzle automatically. The pictures themselves need a human eye.

**How to keep it clearly adult or general:** Geometric and pattern designs (tiles, symbols, simple objects), not cute animals or cartoon characters. Calm colours. The same audience setting as A.

**Risks:**
- We would compete with Easybrain, a very large studio with 64M+ installs. Being found in search will be hard.
- Picture quality decides whether players enjoy the game, and making pictures is creative work outside our generated-puzzle approach.
- The most work of the three ideas.

---

## Comparison at a glance

| | A: Binary grid | B: Bridges | C: Picture grid |
| --- | --- | --- | --- |
| Largest Android competitor (installs, estimate) | about 231K (similar type); about 114K (same type) | about 1.2M | about 64.7M |
| Leader's rating | 4.46–4.72 | 4.52–4.74 | 4.47 (sister app 4.29) |
| Weakness to attack | Daily limits, interrupting ads; no clear leader | Weekly subscription to remove ads; paid puzzle packs | Very frequent ads |
| Difficulty | Low to medium | Medium | Medium to high |
| Ease of checking correctness | Very good | Good | Good (pictures need a human eye) |

## Monetization notes (apply to all three)

- **Recommended: free with one banner ad only**, the same setup as app-001 and already in the template. No full-screen ads between puzzles, because these are the main complaint against the leaders.
- **Optional rewarded ad for hints ("watch an ad for a hint"):** allowed by Google for apps aimed at teens and adults, but it adds work and risk. It needs a second ad unit set up by the Director in AdMob, new code that the template does not have, handling for when no ad loads (for example, offline), and an extra point in the Data safety form and checks. It also brings back the "ads in the way of play" feeling. **Suggestion: leave it out of the first version.** Give free logical hints instead, and consider a rewarded ad in a later update at Gate 4 if income is low.
- **Paid ad-free version, or a remove-ads purchase:** both need a Google Payments merchant profile, which can show the seller's name and address publicly. This is the reason the purchase was dropped for app-001 (decision 2026-12-02). Not recommended unless the Director changes that decision.

## Games brought forward: extra care needed

- **Target audience and Families policy:** puzzle games are a category Google may see as "appealing to children". In Play Console we set the target audience to adults (18 and over, or 13 and over), and the look, icon, wording and screenshots must support that: no cartoon characters, no bright toy-like colours, no "for kids" wording. If Google judges the app as appealing to children anyway, it would come under the Families rules (stricter ad rules, certified ad networks only). Our designs keep clear of that.
- **Content rating:** the game questionnaire in Play Console will be slightly different from a utility's. There is no violence, gambling or chat, so a low rating is expected.
- **Gameplay testing:** a game must be fun, not only correct. Besides automatic tests, the Director (or the closed testers) should play a few puzzles at each size on a real phone, and the difficulty steps should feel fair. The designer should include a short "how to play" screen.
- **Ads and play:** the banner must never cover the grid or sit where a finger taps during play.

## Recommendation

Choose **Idea A, the two-colour binary grid puzzle, free with one banner ad**. It has fresh demand without a dominant Android leader, it is the quickest and safest to build from the template, and every puzzle can be proved to have exactly one solution by automatic tests.

(Close second: Idea B, which has larger proven demand and a clear pricing complaint to attack, but harder touch controls.)

## Figures that could not be found or verified

- Google Play search volume for any search word (no source available).
- Live, same-day ratings and installs: all are search snapshots or tracker estimates.
- Rumba's written user complaints; Tango Game (gatch) star rating; Binary Sudoku+ weaknesses.
- Tic-Tac-Logic and Conceptis Hashi puzzle-pack prices.
- Hashi - Building Bridges (CPKI) rating and installs.
- A Google Play review confirming an ad after every puzzle in Nonogram.com (the complaints found were on iPhone or in summary pages).
- Income per user for banner ads in puzzle games.
- Whether "hashi" or "nonogram" are registered trademarks anywhere (no registration found; only Binairo, Takuzu, Binero and Picross were found as trademarks).

## Sources

Google Play pages (seen through web search results; the store could not be opened directly from this session):

- Tango Game (gatch) — https://play.google.com/store/apps/details?id=com.gatch.tango
- Guriddo developer page (Rumba) — https://play.google.com/store/apps/developer?id=Guriddo
- CPKI developer page (Hashi - Building Bridges) — https://play.google.com/store/apps/developer?id=CPKI

Third-party trackers:

- AppGoblin, Rumba: Daily Binary Puzzle — https://appgoblin.info/apps/com.iwp.tango
- AppGoblin, Tic-Tac-Logic: X or O? — https://appgoblin.info/apps/com.conceptispuzzles.tictaclogic
- AppGoblin, Binary Twist — https://appgoblin.info/apps/com.brennerd.grid_puzzle.tango
- AppGoblin, Binary Sudoku+ — https://appgoblin.info/apps/io.github.benmiller3.symmetrix
- AppGoblin, Binairo - Binary Puzzle (TaoTao Studio) — https://appgoblin.info/apps/com.pangpang.binairio.takuzu
- AppBrain, Hashi (Bridges) (Pipi Chick Studio) — https://www.appbrain.com/app/hashi-bridges/ch.aorlinn.bridges
- AppGoblin, Hashi: Bridges (Conceptis) — https://appgoblin.info/apps/com.conceptispuzzles.hashi
- AppGoblin, Nonogram.com (Easybrain) — https://appgoblin.info/apps/com.easybrain.nonogram
- AppGoblin, Nonogram Color (Easybrain) — https://appgoblin.info/apps/com.easybrain.nonogram.color
- AppGoblin, Star Battle: Logic Puzzles (dropped idea) — https://appgoblin.info/apps/com.brennerd.grid_puzzle.star_battle
- AppGoblin, Queens: Logic Puzzles (dropped idea) — https://appgoblin.info/apps/com.brennerd.grid_puzzle.queens
- AppGoblin, Water Sort! Color Match Puzzle (dropped idea) — https://appgoblin.info/apps/game.water.sort.puzzle.android
- AppGoblin, Ball Sort Master (dropped idea) — https://appgoblin.info/apps/com.kds.balls.sort.puzzles

Apple App Store pages (for iPhone review complaints and prices only):

- Nonogram.com – Number Games — https://apps.apple.com/app/id1452992954
- Nonogram Color – Logic Games — https://apps.apple.com/ee/app/id1516617231?l=en-gb
- Hashi: Bridges (Conceptis) — https://apps.apple.com/us/app/-/id567583852
- Rumba: Daily Binairo+ Puzzle — https://apps.apple.com/app/id6740433202

Other:

- Takuzu (trademark notes for Binairo, Takuzu, Binero) — https://en.wikipedia.org/wiki/Takuzu
- BINAIRO US trademark record — https://trademark.justia.com/790/83/binairo-79083752.html
- Justuseapp, Nonogram.com review analysis — https://justuseapp.com/en/app/1452992954/nonogram-com-number-puzzle/reviews
- Marlvel summary page for Nonogram.com (AI-written; used only for the quoted complaint) — https://marlvel.ai/api/llm/apps/games/com-easybrain-nonogram
- LinkedIn puzzle games background (Zip, Queens, Tango) — https://www.tomsguide.com/computing/social-media/wordle-alternatives-linkedin-launches-3-new-puzzle-games
- Business Standard, LinkedIn Zip launch — https://business-standard.com/amp/technology/tech-news/linkedin-expands-casual-gaming-lineup-with-release-of-zip-how-to-play-125032100759_1.html
