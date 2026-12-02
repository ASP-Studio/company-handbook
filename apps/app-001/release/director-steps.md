# Fair Spin: Director steps for the closed testing release

Written 2 December 2026 by Release. Work through the parts in order. Each part says how long it takes, where to go, what you need, why, and what to reply when you are done.

Everything happens in a web browser: GitHub, AdMob, Play Console, Codemagic and the tester service's website. Nothing is installed on your computer.

Part 1 and Part 2 need a short Coordinator step in between. Those steps are marked "Coordinator step" so you know there is nothing for you to do there.

**Overview**

| Part | What | Who |
| --- | --- | --- |
| 1 | Put the privacy page online | You |
| 2 | Create the AdMob app and banner ad, give the two ids back | You, then Coordinator |
| 3 | Create the app in Play Console | You |
| 4 | Fill in the store listing | You |
| 5 | Answer Google's policy forms | You |
| 6 | Create the remove-ads product | You |
| 7 | Build the app file in Codemagic | You |
| 8 | Upload the app file to closed testing | You |
| 9 | Create the testers list in Play Console | You |
| 10 | Order the testers and share the join link | You |
| 11 | Send the pre-launch report screenshot (a day after Part 8) | You |

---

## Part 1: Put the privacy page online

**Time:** about 10 minutes, plus a short wait · **Where:** GitHub, in your browser (the company-handbook repository, owner ASP-Studio) · **You'll need:** the link to a new pull request. The Coordinator will send it to you.

**Why:** Google Play needs a live privacy page before the app can go to testers. The page is published from the main branch, and the app-001 pages are not on the main branch yet.

**Please note:** the pull request you merged earlier (number 4) only held the research and design. The privacy page is in a newer pull request, which the Coordinator opens. Use the link it sends you.

1. Open the pull request: https://github.com/ASP-Studio/company-handbook/pull/5
2. Scroll through the list of changed files. You don't need to check each one.
3. Press **Merge pull request**, then **Confirm merge**. Click through any extra messages GitHub shows.
4. Wait a minute. Then open this address in your browser: asp-studio.github.io/company-handbook/privacy/app-001.html
5. You should see a page titled "Privacy policy: Fair Spin", with sections called "No accounts, no personal data" and "Ads".

**If something looks different:** if the address shows "page not found" after a few minutes, take a screenshot and send it in the session. Do not wait longer than 10 minutes; the Coordinator will check the cause.

**When you're done:** reply "privacy page is live".

---

## Part 2: Create the AdMob app and the banner ad

**Time:** about 30 minutes · **Where:** admob.google.com, in your browser, signed in with the same Google account you use for Play Console · **You'll need:** nothing else. AdMob is free to join.

**Why:** the app shows one small banner ad at the bottom of the main screen. The app needs two public ids from AdMob to show real ads. They are not secret, so you can paste them into the session.

1. Go to admob.google.com and sign in. If AdMob asks you to create an account, follow its steps. You will be asked to accept terms and may be asked for address and payment details. Fill those in yourself; do not put them in the session.
2. In the left menu, open **Apps**, then press **Add app**.
3. Choose **Android**. When AdMob asks whether the app is listed on a store, choose **No**, because the app is not on Google Play yet. Type the app name: **Fair Spin: Wheel Picker**. Press **Add**.
4. AdMob now shows the app's page with an **App ID**. It is a long code with a tilde (~) in the middle. Copy it.
5. On that page, open **Ad units**, press **Add ad unit**, and choose **Banner**.
6. Name it **Fair Spin banner** and press **Create ad unit**.
7. Copy the **Ad unit ID**. This one has a slash (/) in the middle.
8. In the app's settings, make sure the app is **not** marked as directed to children. The app is for teens and adults.
9. Paste both ids in the session, with the labels "AdMob app id" and "banner ad unit id".

**Coordinator step:** the Coordinator puts the two ids into the app, and then commits and pushes them to the branch, so Codemagic builds with them. You do nothing else here.

**If something looks different:** if AdMob asks you to add a file to your website or to link the app to Google Play, skip it for now, note what it asked, and tell the session. Take a screenshot if you are not sure.

**When you're done:** reply "AdMob ids:" and paste the two values after it.

---

## Part 3: Create the app in Play Console

**Time:** about 15 minutes · **Where:** play.google.com/console · **You'll need:** your developer account (its fee is already paid), and your contact email. Type your email only into Play Console, never into the session.

**Why:** the app has to exist in Play Console before its app file can be uploaded. The first upload of every app must be done by hand, which is what you will do in Part 8.

1. Open Play Console and choose your developer account.
2. Press **Create app**.
3. App name: **Fair Spin: Wheel Picker**.
4. Default language: **English (United States)**.
5. Choose **App** (not game), and **Free**. The app is free. Its one optional purchase is inside the app and is set up in Part 6.
6. Tick the declarations after reading them, and press **Create app**.
7. The dashboard shows a checklist called **Set up your app**. Parts 4 to 6 follow that checklist.

**If something looks different:** if Play Console asks for a payments profile (your bank and tax details), skip it for now and tell the session. You will need it for the purchase in Part 6. Do not put any bank or tax details into the session.

**When you're done:** reply "Play app created".

---

## Part 4: Fill in the store listing

**Time:** about 30 minutes · **Where:** Play Console, **Grow**, then **Store presence**, then **Main store listing** · **You'll need:** the text and pictures from the store folder of this app. The Coordinator will send you the text (title, short and full description) and the picture files.

**Why:** this is the page people see in the Play Store. Google needs it before testers can join.

1. Title: paste the title from the listing text. It is "Fair Spin: Wheel Picker".
2. Short description: paste the short description from the listing text.
3. Full description: paste the full description from the listing text.
4. App icon: upload the 512 by 512 icon picture.
5. Feature graphic: upload the wide picture (1024 by 500).
6. Phone screenshots: upload the three light pictures first (main screen, result, My wheels), then the three dark pictures. The main screen must be the first one.
7. App category: **Tools**. If Play offers tags, pick **Utilities** and **Productivity**.
8. Contact email: type your contact email here. Leave the website field empty.
9. Press **Save**. Do not publish anything; the store page only goes public after the release.

**Optional check:** open the Play Store app on your phone and search for "Fair Spin: Wheel Picker" once. If another app has exactly that name, tell the session.

**If something looks different:** if Play Console rejects a picture for its size, take a screenshot and send it in the session.

**When you're done:** reply "store listing saved".

---

## Part 5: Answer Google's policy forms

**Time:** about 40 minutes · **Where:** Play Console, **Policy**, then **App content**. Each form has its own **Start** or **Manage** button · **You'll need:** the answers table for this app. The Coordinator will send you the answers, which are written out form by form.

**Why:** Google needs these answers before the app can go to testers. Most answers are simple.

1. **Privacy policy:** paste this address: asp-studio.github.io/company-handbook/privacy/app-001.html. It must be live (Part 1).
2. **App access:** choose "All functionality is available without special access". The app has no login.
3. **Ads:** choose **Yes**, the app contains ads.
4. **Target audience:** tick **13 to 15**, **16 to 17** and **18 and over**. Do not tick any younger group. When asked whether the app appeals to children, answer **No**.
5. **Advertising ID:** choose **Yes**, the purpose is "Advertising or marketing".
6. **Data safety:** fill in the table from the answers document. Before you submit, search Google for "AdMob Play data disclosure" and compare its list with the table. If Google's list has extra items, tick those too. Ticking too much is safe; ticking too little is not.
7. **Content rating:** start the questionnaire and use your contact email. Choose the category "Utility, productivity, communication, or other". Answer each question as the answers document says. Google gives the age rating itself; the lowest rating is expected.
8. **Other forms** (government app, financial features, health, news, social, COVID-19): answer **No** to each, as the answers document says.
9. Check that every form in the list shows a green tick.

**If something looks different:** if a question is worded differently, or asks for something not in the answers, take a screenshot and send it in the session. Do not guess.

**When you're done:** reply "policy forms done".

---

## Part 6: Create the remove-ads product

**Time:** about 15 minutes · **Where:** Play Console, **Monetise** (or **Monetize**), then **Products**, then **In-app products** · **You'll need:** the price, which is decided: $2.99.

**Why:** the app offers one purchase, "Remove ads", which hides the banner. The app can only offer it once this product exists and is Active.

**Possible blockers:**
- Play may ask for a **payments profile** before you can create a product. Set it up in Play Console's payment settings with your own details. Do not put those details in the session.
- Play may refuse to create in-app products until an app file has been uploaded. If so, leave this part and come back to it after Part 8. This is normal.

1. Press **Create product**.
2. Product ID: **remove_ads**. Type it exactly like this, in lower case, with an underscore. The app looks for this exact name.
3. Name: **Remove ads**.
4. Description: "Remove the small banner ad. Pay once; no subscription."
5. Price: **$2.99** (US dollars). Let Play set the prices for other countries automatically.
6. Press **Save**, then **Activate**.
7. Check the product list: the status must say **Active**.

**If something looks different:** if Play shows a message you don't understand, copy it into the session. Do not try random fixes.

**When you're done:** reply "remove_ads active", or "remove_ads blocked" with Play's message.

---

## Part 7: Build the app file in Codemagic

**Time:** about 20 minutes, of which about 15 is waiting for the build · **Where:** codemagic.io, in your browser, in the team's Fair Spin app · **You'll need:** nothing extra. Start only after the Coordinator says the ids are pushed (end of Part 2).

**Why:** Codemagic builds the signed app file (called an app bundle, ending in .aab) that Google Play accepts. The build uses your secret upload key, which is stored only in Codemagic.

1. Open Codemagic and the Fair Spin app.
2. Press **Start new build**.
3. Choose the workflow **app-001: release**.
4. Choose the branch **ccr-a7c5de6c-gyjxed**.
5. Press **Start new build** and wait about 15 minutes.
6. When the build shows green, open it and find **Artifacts**. Download the file ending in **.aab**.
7. Keep the file. You will upload it in Part 8.

**If something looks different:** if the build goes red, do not start it again. Copy the name of the step that failed. If the step is called "Make sure real ad ids are filled in", the ids did not reach the build, so tell the session.

**When you're done:** reply "release build green".

---

## Part 8: Upload the app file to closed testing

**Time:** about 20 minutes · **Where:** Play Console, **Testing**, then **Closed testing** · **You'll need:** the .aab file from Part 7, and the release notes below.

**Why:** the closed testing track is the one that testers join. The first upload of an app must be done by hand, which is why this part is manual.

**Release notes to paste** (English, United States): **First release**

1. Open **Testing**, then **Closed testing**. If Play asks you to create the track, do so and keep the name it suggests.
2. Press **Create new release**.
3. Upload the .aab file. Wait for it to finish processing.
4. Use the release name Play suggests.
5. Paste the release notes: **First release**.
6. Press **Save**, then **Review release**, then **Start rollout to closed testing**. Confirm.
7. Do **not** touch anything under **Production**. Production is a later decision.

**If something looks different:** if Play says the release can't start yet, it will list the forms still unfinished. Go back to Parts 4 to 6, and then try again. If the list does not make sense, take a screenshot and send it in the session.

**When you're done:** reply "uploaded to closed testing", with today's date.

---

## Part 9: Create the testers list in Play Console

**Time:** about 15 minutes · **Where:** Play Console, **Testing**, then **Closed testing**, then the **Testers** tab · **You'll need:** nothing yet. The list can start empty and be filled in after Part 10.

**Why:** Google only counts testers who are on this list and have joined. Google needs at least 12 testers opted in for 14 days before the app can apply for production access.

1. On the **Testers** tab, press **Create email list**.
2. Name it **Fair Spin testers**.
3. Add the tester emails or Google group the tester service gives you (Part 10), or leave the list empty for now.
4. Save. Then copy the **join link** that Play shows for the closed track. Keep it ready for Part 10.

**If something looks different:** if Play asks for a group rather than emails, tell the session. Do not put any tester emails into the session or any file.

**When you're done:** reply "testers list created" and paste the join link.

---

## Part 10: Order the testers and share the join link

**Time:** about 30 minutes · **Where:** the Testers Community website (search for "Testers Community" and open its official site) · **You'll need:** a payment card of your own, and the join link from Part 9.

**Why:** the app needs at least 12 real testers who join through Google's join link for 14 days. The budget allows about $15 for 15 testers.

**Read the refund terms first.** The budget note says there is a money-back promise if Google refuses production access. Check the exact wording and any time limit. Tell the session what you found, in your own words, before you pay.

1. Open the official Testers Community website.
2. Read the refund and cancellation terms, and the tester rules. Tell the session what they say.
3. Choose the package for **15 testers** (about **$15**).
4. When the service asks for the app, paste the join link from Part 9. If it asks for tester emails or a Google group, follow its instructions.
5. Pay yourself. Keep the receipt. Do not paste the card details into the session.
6. Note the order date and any start date the service gives you.
7. Follow the service's instructions on where testers should join. Testers opt in through the join link.

**If something looks different:** if the service asks for something new that is not in these steps, stop and tell the session before you do it.

**When you're done:** reply "testers ordered on" and the date.

---

## Part 11: Pre-launch report screenshot (a day after Part 8)

**Time:** about 5 minutes · **Where:** Play Console, **Testing**, then **Pre-launch report** · **You'll need:** nothing.

**Why:** Google runs the app on real phones automatically after the upload. Any crash found there must be fixed before the production request.

1. Open the Pre-launch report for the Fair Spin app. It may still say "in progress" for a while. If so, come back later.
2. When it is ready, take a screenshot of the summary at the top, and of any crash or warning it lists.
3. Send the screenshot in the session.

**Do not press anything under Production.** Production is the final click, which the Director makes later, at stage 11.

**When you're done:** reply "pre-launch screenshot sent".
