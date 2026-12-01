# Phase 2 setup: your steps

Phase 2 gives the company its shared app template and its cloud build line. The agents have prepared everything in the repository. These four short parts connect it to the services, and only you can do them.

**Total time:** about 30–40 minutes, plus about 15 minutes of waiting for a build. You can do one part per sitting.

---

## Part 1 — Approve the Phase 2 changes

**Time:** about 3 minutes · **Where:** GitHub in your browser · **You'll need:** nothing

**Why:** the template and build settings must be on the main branch before Codemagic and GitHub Pages can use them.

1. Open the link to the Phase 2 pull request that the Coordinator gave you in the session.
2. Scroll to the bottom and press **Merge pull request**, then **Confirm merge**.
3. You should see a purple **Merged** label.

**When you're done:** reply "Part 1 done".

---

## Part 2 — Connect Codemagic to the handbook

**Time:** about 10 minutes · **Where:** codemagic.io in your browser · **You'll need:** your GitHub sign-in

**Why:** Codemagic builds and tests the apps in the cloud. Its free plan includes 500 build minutes a month.

1. Go to **codemagic.io** and choose **Sign up** (or **Log in**), then **Continue with GitHub**.
2. Read and accept Codemagic's terms if asked. Choose the free personal plan; do not enter a card.
3. When GitHub asks which repositories Codemagic may use, choose the **ASP-Studio** organization and **Only select repositories**, then pick **company-handbook**. Press **Install** or **Authorize**.
4. Back in Codemagic, press **Add application**, choose **GitHub**, select **company-handbook**, and if asked for a project type choose **Flutter App (via codemagic.yaml)**. Press **Finish** or **Add application**.
5. You should see the company-handbook app page, with a **Start new build** button.

**When you're done:** reply "Part 2 done".

---

## Part 3 — Make the company's upload key

**Time:** about 15 minutes · **Where:** Codemagic in your browser · **You'll need:** your password manager

**Why:** Google Play only accepts apps signed with your company's own key. Codemagic makes the key in the cloud, and you store it in Codemagic's encrypted settings. It never goes into the repository.

**A. Choose the key password**

1. In your password manager, create a new entry called **ASP Studio upload key**, with a strong password of at least 12 characters (letters and numbers only are fine). Keep it there; you'll type it three times below.

**B. Give the password to Codemagic**

2. On the company-handbook app page in Codemagic, open the **Environment variables** tab.
3. Add a variable: **Variable name** `UPLOAD_KEY_PASSWORD`, **Variable value** your new password, **Group** `upload_key` (type it in and create it). Tick **Secret** (or **Secure**). Press **Add**.

**C. Make the key**

4. Press **Start new build**. Choose branch **main** and workflow **One-time: make upload key**. Press **Start new build**.
5. Wait about 2 minutes until the build shows a green tick.
6. In the build's **Artifacts** list, download **asp-upload-key.jks**.

**D. Store the key in Codemagic**

7. Open **Team settings** (or your personal account settings), then **codemagic.yaml settings**, then **Code signing identities**, then the **Android keystores** tab.
8. Upload **asp-upload-key.jks** and fill in:
   - **Reference name:** `asp_upload_key`
   - **Keystore password:** your key password
   - **Key alias:** `upload`
   - **Key password:** your key password again
9. Press **Add keystore**. You should see **asp_upload_key** in the list.
10. If your password manager can store files, attach **asp-upload-key.jks** to the entry from step 1. Then delete the downloaded copy from your device. If the key is ever lost, Google can replace it through Play Console support, so this isn't a disaster.

**When you're done:** reply "Part 3 done". Never send the password itself in the session.

---

## Part 4 — First template check, and the privacy policy website

**Time:** about 5 minutes, plus about 15 minutes of waiting · **Where:** Codemagic and GitHub in your browser · **You'll need:** nothing

**Why:** this run confirms the template builds and passes its tests in the cloud. The website gives every app a public privacy policy page, which Google Play requires.

**A. Run the template check**

1. On the company-handbook app page in Codemagic, press **Start new build**. Choose branch **main** and workflow **Template: check**. Press **Start new build**.
2. While it runs, go on with step 3.

**B. Turn on the website**

3. On GitHub, open the **company-handbook** repository, then **Settings**, then **Pages** (in the left menu).
4. Under **Build and deployment**, set **Source** to **Deploy from a branch**. Set **Branch** to **main** and the folder to **/docs**. Press **Save**.
5. After a few minutes, open **asp-studio.github.io/company-handbook**. You should see a page titled **ASP Studio**.

**C. Check the build**

6. Back in Codemagic, the template check should end with a green tick after about 15 minutes.
7. If it shows a red cross, open the failed step and take a screenshot of the last lines.

**When you're done:** reply "Part 4 done", and say whether the build was green or red. If it was red, send the screenshot.

---

**If something looks different** in any part: take a screenshot and send it in the session. Codemagic and GitHub sometimes rename buttons.
