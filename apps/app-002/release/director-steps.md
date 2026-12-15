# Even Grid: Binary Logic, Director steps for the closed testing release

Written 5 December 2026 by Release. Work through the parts in order. Each part says how long it takes, where to go, what you need, why, and what to reply when you are done.

Everything happens in a web browser: GitHub, AdMob, Play Console, Codemagic and the tester service's website. Nothing is installed on your computer.

Parts marked **Coordinator step** need nothing from you. The Coordinator does them and tells you.

**Overview**

| Part | What | Who |
| --- | --- | --- |
| 1 | Put the privacy page online | The Coordinator opens the pull request on your word, then you merge |
| 2 | Create the AdMob app and two ad units, send the ids | You, then Coordinator |
| 3 | Create the app in Play Console | You |
| 4 | Fill in the store listing | You |
| 5 | Answer Google's policy forms | You |
| 6 | Build the app file in Codemagic | You |
| 7 | Upload the app file to closed testing | You |
| 8 | Create the testers list | You |
| 9 | Order the testers and share the join link | You |
| 10 | Send the pre-launch report screenshot (a day after Part 7) | You |

There is no in-app purchase in this app, so there is no merchant account step and no product to create.

---

## Part 1: Put the privacy page online

**Time:** about 10 minutes, plus a short wait · **Where:** GitHub, in your browser (the company-handbook repository) · **You'll need:** nothing. The Coordinator opens the pull request when you tell the session to go ahead.

**Why:** Google Play needs a live privacy page before the app can go to testers. The page is published from the main branch, and the Even Grid page is not there yet.

**Coordinator step:** when you reply "open the privacy pull request", the Coordinator opens it and sends you the link.

1. Open the pull request link the Coordinator sends.
2. Press **Merge pull request**, then **Confirm merge**. Click through any extra messages GitHub shows.
3. Wait a few minutes. Then open this address in your browser: asp-studio.github.io/company-handbook/privacy/app-002.html
4. You should see a page titled "Privacy policy: Even Grid", with a section about accounts and personal data, and a section about ads.

**If something looks different:** if the address shows "page not found" after about 10 minutes, take a screenshot and send it in the session. The Coordinator will check the cause.

**When you're done:** reply "privacy page is live".

---

## Part 2: Create the AdMob app and the two ad units

**Time:** about 30 minutes · **Where:** admob.google.com, in your browser, signed in with the same Google account you use for Play Console · **You'll need:** nothing else. AdMob is free to join.

**Why:** the app shows one small banner at the bottom of the main screen, and one optional rewarded ad each time someone taps Check. The app needs two public ids from AdMob to show real ads. They are not secret, so you can paste them into the session.

1. Go to admob.google.com and sign in. If AdMob asks you to create an account, follow its steps. You may be asked to accept terms and to give address and payment details. Fill those in yourself; do not put them in the session.
2. In the left menu, open **Apps**, then press **Add app**.
3. Choose **Android**. When AdMob asks whether the app is listed on a store, choose **No**, because the app is not on Google Play yet. Type the app name: **Even Grid**. Press **Add**.
4. AdMob now shows the app's page with an **App ID**. It is a long code with a tilde (~) in the middle. Copy it.
5. In the app's settings, make sure the app is **not** marked as directed to children. The app is for teens and adults.
6. On the app's page, open **Ad units**, press **Add ad unit**, and choose **Banner**. Name it **Even Grid banner** and press **Create ad unit**. Copy the **Ad unit ID**. It has a slash (/) in the middle.
7. Go back to **Ad units**, press **Add ad unit** again, and choose **Rewarded**. Name it **Even Grid check** and keep the reward settings AdMob suggests. Press **Create ad unit**. Copy its **Ad unit ID** as well.
8. Paste the three ids in the session, with the labels "AdMob app id", "banner ad unit id" and "rewarded ad unit id". A screenshot of the ids is fine too, if you crop out your account name and email first.

**Coordinator step:** the Coordinator puts the three ids into the app, commits and pushes them to the branch, so the Codemagic release build (Part 6) uses them. You do nothing else here. The Coordinator tells you when the push is done.

**If something looks different:** if AdMob asks you to add a file to your website or to link the app to Google Play, skip it for now, note what it asked, and tell the session. Take a screenshot if you are not sure.

**When you're done:** reply "AdMob ids:" and paste the three values after it.

---

## Part 3: Create the app in Play Console

**Time:** about 15 minutes · **Where:** play.google.com/console · **You'll need:** your developer account (its fee is already paid), and your contact email. Type your email only into Play Console, never into the session.

**Why:** the app has to exist in Play Console before its app file can be uploaded. The first upload of every app is done by hand, which is what you will do in Part 7.

1. Open Play Console and choose your developer account.
2. Press **Create app**.
3. App name: **Even Grid: Binary Logic**. Before you save, type the same name once into the Play Store search on your phone. If another app has nearly the same name, tell the session. The alternative is "Even Grid: Binary Puzzle".
4. Default language: **English (United States)**.
5. Choose **Game** (not app), and **Free**. The app is free and has no purchases.
6. Tick the declarations after reading them, and press **Create app**.
7. The dashboard shows a checklist called **Set up your app**. Parts 4 and 5 follow that checklist.

**If something looks different:** if Play asks for a payments profile (your bank and tax details), you do not need one for this app, because there are no purchases. Skip it, and tell the session what Play asked. Do not put any bank or tax details into the session.

**When you're done:** reply "Play app created".

---

## Part 4: Fill in the store listing

**Time:** about 30 minutes · **Where:** Play Console, **Grow**, then **Store presence**, then **Main store listing** · **You'll need:** the text and pictures in this app's store folder. The text is in `apps/app-002/store/listing.md` (the Coordinator will send it in the session if you cannot open it).

**Why:** this is the page people see in the Play Store. Google needs it before testers can join.

1. Title: **Even Grid: Binary Logic**.
2. Short description: paste the short description from the listing text (the line under "Short description").
3. Full description: paste the full description from the listing text, exactly as written there.
4. App icon: upload the 512 by 512 icon picture, `icon-512.png`.
5. Feature graphic: upload the wide picture, `feature-graphic-1024x500.png`.
6. Phone screenshots: upload all eight in this order: the four light pictures (main screen, check, rules, settings), then the four dark ones. The order is written in the listing text. The light main screen must be the first one.
7. App category: **Games**, then **Puzzle**. If Play offers tags, pick **Puzzle**, **Logic**, **Brain games**, **Offline** (if offered) and **Single player**.
8. Contact email: type your contact email here. Leave the website field empty.
9. Press **Save**. Do not publish anything; the store page only goes public after the release.

**Optional check:** search the Play Store on your phone for "Even Grid" once, to see that nothing confusing comes up.

**If something looks different:** if Play Console rejects a picture for its size, take a screenshot and send it in the session.

**When you're done:** reply "store listing saved".

---

## Part 5: Answer Google's policy forms

**Time:** about 40 minutes · **Where:** Play Console, **Policy**, then **App content**. Each form has its own **Start** or **Manage** button · **You'll need:** the answers file, `apps/app-002/store/play-answers.md`. The Coordinator will send the answers form by form if you cannot open it.

**Why:** Google needs these answers before the app can go to testers. Most answers are simple.

1. **Privacy policy:** paste this address: asp-studio.github.io/company-handbook/privacy/app-002.html. It must be live (Part 1).
2. **App access:** choose "All functionality is available without special access". The app has no login.
3. **Ads:** choose **Yes**, the app contains ads. Both the small banner and the optional short ad (watched before each Check) are ads.
4. **Target audience:** tick **13 to 15**, **16 to 17** and **18 and over**. Do not tick any younger group. When asked whether the app appeals to children, answer **No**.
5. **Advertising ID:** choose **Yes**, the purpose is "Advertising or marketing".
6. **Data safety:** fill in the table from the answers file. Before you submit, search Google for "AdMob Play data disclosure" and compare its list with the table. If Google's list has extra items, tick those too. Ticking too much is safe; ticking too little is not.
7. **Content rating:** start the questionnaire and use your contact email. Choose the category **Game**. Answer each question as the answers file says. Google gives the age rating itself; the lowest rating is expected.
8. **Digital purchases** (if asked): answer **No**. The app has no purchases.
9. **Other forms** (government app, financial features, health, news, social, COVID-19): answer **No** to each, as the answers file says.
10. Check that every form in the list shows a green tick.

**If something looks different:** if a question is worded differently, or asks for something not in the answers, take a screenshot and send it in the session. Do not guess.

**When you're done:** reply "policy forms done".

---

## Part 6: Build the app file in Codemagic

**Time:** about 20 minutes, of which about 15 is waiting for the build · **Where:** codemagic.io, in your browser, in the team's Even Grid app · **You'll need:** nothing extra. Start only after the Coordinator says the ids are pushed (end of Part 2).

**Why:** Codemagic builds the signed app file (called an app bundle, ending in .aab) that Google Play accepts. The build uses your secret upload key, which is stored only in Codemagic.

1. Open Codemagic and the Even Grid app.
2. Press **Start new build**.
3. Choose the workflow **app-002: release**.
4. Choose the branch **ccr-c37e9647-zahzno**.
5. Press **Start new build** and wait about 15 minutes.
6. When the build shows green, open it and find **Artifacts**. Download the file ending in **.aab**.
7. Keep the file. You will upload it in Part 7.

**If something looks different:** if the build goes red, do not start it again. Copy the name of the step that failed and send it in the session. If the step is called "Make sure real ad ids are filled in" or "Make sure the real rewarded (Check) ad id is filled in", the ids did not reach the build, so tell the session.

**When you're done:** reply "release build green".

---

## Part 7: Upload the app file to closed testing

**Time:** about 20 minutes · **Where:** Play Console, **Testing**, then **Closed testing** · **You'll need:** the .aab file from Part 6, and the release notes below.

**Why:** the closed testing track is the one that testers join. The first upload of an app must be done by hand, which is why this part is manual.

**Release notes to paste** (English, United States): **First release**

1. Open **Testing**, then **Closed testing**. If Play asks you to create the track, do so and keep the name it suggests.
2. Countries: choose all countries, as for the first app.
3. Press **Create new release**.
4. Upload the .aab file. Wait for it to finish processing.
5. Use the release name Play suggests.
6. Paste the release notes: **First release**.
7. Press **Save**, then **Review release**, then **Start rollout to closed testing**. Confirm.
8. Do **not** touch anything under **Production**. Production is a later decision.

**If something looks different:** if Play says the release can't start yet, it will list the forms still unfinished. Go back to Parts 4 and 5, and then try again. If the list does not make sense, take a screenshot and send it in the session.

**When you're done:** reply "uploaded to closed testing", with today's date.

---

## Part 8: Create the testers list

**Time:** about 15 minutes · **Where:** Play Console, **Testing**, then **Closed testing**, then the **Testers** tab · **You'll need:** nothing yet. The list can start empty and be filled in after Part 9.

**Why:** Google only counts testers who are on this list and have joined. Google needs at least 12 testers opted in for 14 days before the app can apply for production access.

1. On the **Testers** tab, press **Create email list**.
2. Name it **Even Grid testers**.
3. Testers Community does not use an email list. In the separate **Google Groups** section of the Testers tab, add **testers-community@googlegroups.com** and save. (Lesson from 2026-12-08: adding only an email list left the app unreachable for their testers.) After saving, open **Publishing overview** and send the changes for review; once approved, publish them if a Publish button shows.
4. Save. Then copy the **join link** that Play shows for the closed track. Keep it ready for Part 9.

**If something looks different:** if Play asks for a group rather than emails, tell the session. Do not put any tester emails into the session or any file.

**When you're done:** reply "testers list created" and paste the join link.

---

## Part 9: Order the testers and share the join link

**Time:** about 30 minutes · **Where:** the Testers Community website (search for "Testers Community" and open its official site) · **You'll need:** a payment card of your own, and the join link from Part 8.

**Why:** the app needs at least 12 real testers who join through Google's join link for 14 days. The budget allows about $15 for 15 testers.

**Read the refund terms first.** The budget note says there is a money-back promise if Google refuses production access. Check the exact wording and any time limit. Tell the session what you found, in your own words, before you pay.

1. Open the official Testers Community website.
2. Read the refund and cancellation terms, and the tester rules. Tell the session what they say.
3. Choose the package for **15 testers** (about **$15**).
4. When the service asks for the app, paste the join link from Part 8. If it asks for tester emails or a Google group, follow its instructions.
5. Pay yourself. Keep the receipt. Do not paste the card details into the session.
6. Note the order date and any start date the service gives you.
7. Follow the service's instructions on where testers should join. Testers opt in through the join link.

**If something looks different:** if the service asks for something new that is not in these steps, stop and tell the session before you do it.

**When you're done:** reply "testers ordered on" and the date.

---

## Part 10: Pre-launch report screenshot (a day after Part 7)

**Time:** about 5 minutes · **Where:** Play Console, **Testing**, then **Pre-launch report** · **You'll need:** nothing.

**Why:** Google runs the app on real phones automatically after the upload. Any crash found there must be fixed before the production request.

1. Open the Pre-launch report for the Even Grid app. It may still say "in progress" for a while. If so, come back later.
2. When it is ready, take a screenshot of the summary at the top, and of any crash or warning it lists.
3. Send the screenshot in the session.

**Do not press anything under Production.** Production is the final click, which the Director makes later, at stage 11.

**When you're done:** reply "pre-launch screenshot sent".
