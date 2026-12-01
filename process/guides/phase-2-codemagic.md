# Connect Codemagic and run the first app check

**Time:** about 10 minutes, then about 15 minutes of waiting · **Where:** codemagic.io, in your browser (phone or computer) · **You'll need:** your GitHub login

**Why:** Codemagic is where our apps are built and tested in the cloud. This first check proves that the shared app template builds into a real Android app. It's free: personal Codemagic accounts get 500 build minutes a month on Codemagic's Mac machines, and our setup uses only those.

## Part 1: Sign in and connect the repository

1. Open **codemagic.io** and choose **Sign up** (or **Log in**), then **Continue with GitHub**.
2. GitHub asks whether to let Codemagic use your account. Choose **Authorize**.
3. If Codemagic asks you to create a **team**, skip it and stay on your **personal account**. The free minutes only apply to personal accounts.
4. Choose **Add application** (or **Add your first app**), then **GitHub**.
5. If **company-handbook** is not in the list, choose the option to configure GitHub access. On the GitHub page that opens, choose the **ASP-Studio** organisation, select **Only select repositories**, pick **company-handbook**, and press **Install** (or **Save**). Then go back to Codemagic.
6. Select **company-handbook**. If asked for the project type, choose **Flutter App**. If asked how it is configured, choose **codemagic.yaml** (not the Workflow Editor).
7. If Codemagic asks for a card or a paid plan at any point, **stop** and tell me. Nothing in this guide needs payment.

## Part 2: Run the first check

8. On the app's page in Codemagic, press **Start new build**.
9. For **Branch**, choose **ccr-be16ce36-er7oha** (the branch where Phase 2 was saved). If you have already merged Phase 2 into **main**, choose **main** instead.
10. For **Workflow**, choose **App check**. Leave everything else as it is, and press **Start new build**.
11. Wait about 10–20 minutes. You can close the page and come back.
12. When it finishes you'll see either a **green tick** (passed) or a **red cross** (failed). If it passed, the **Artifacts** section lists a file ending in **.apk** and four screenshots.

**If something looks different, or the build fails:** take a screenshot of the page (for a failure, of the first red step) and send it in the session.

**When you're done:** reply "first check passed", or "first check failed" with the screenshot.

---

Coming later, not now: the AdMob account, the Google Play developer account and the upload key. Each will have its own guide when the first app is ready for release.
