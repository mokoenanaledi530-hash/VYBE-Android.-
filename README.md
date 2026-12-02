# VYBE Android social app

VYBE is a dark, neon-styled Android social MVP built with Kotlin, Jetpack Compose, Firebase Authentication and Cloud Firestore. It includes an offline demo mode, email/password registration and sign-in, password reset, a public text feed, post creation, likes, comments, search, discovery challenges, sharing, reports, user blocks, terms acceptance, and deletion-request initiation.

## Important project status

This is a complete **starter project/source tree**, not a signed Play Store release. The source has not been compiled or tested on a physical Android device in this environment. It is intentionally Firebase-ready but ships with placeholder Firebase configuration, so it opens in offline demo mode until you add your own Firebase project details.

Do not publish the placeholder build as a multi-user social network. First configure Firebase, deploy the Firestore rules, host the legal pages, test moderation and deletion end-to-end, and build/sign the release AAB from Android Studio.

## Requirements

- Android Studio with Android SDK Platform 36 installed.
- JDK 17.
- Internet connection for Gradle dependencies.
- A Firebase project on the Spark (no-cost) plan for the initial text-only backend.
- A Google Play Console developer account for public Play distribution. Google currently lists a one-time US$25 registration fee; this is separate from app development costs.

Google Play requires new Android apps to target API 36 as of 31 August 2026. This project is configured with `targetSdk = 36` and `compileSdk = 36`.

## 1. Open the Android project

1. Extract the ZIP.
2. Open the `VYBE-Android` folder in Android Studio.
3. Allow Gradle to sync and install Android SDK Platform 36 if prompted.
4. Run the app on an emulator or Android device. With untouched Firebase placeholders it runs in offline demo mode; demo posts, likes, comments and blocks are stored locally on that device.
5. To build a debug APK from a terminal, run `./gradlew assembleDebug` on macOS/Linux or `gradlew.bat assembleDebug` on Windows. The included bootstrap script downloads Gradle 8.13 on first use; Android SDK Platform 36 and network access are still required. The debug APK is written under `app/build/outputs/apk/debug/`.

## 2. Configure Firebase online mode

1. Create a Firebase project at https://console.firebase.google.com/.
2. Add an Android app with package name `com.vybe.social` (do not use the debug application ID ending `.debug` when registering the production app).
3. In Firebase Authentication, enable the **Email/Password** provider.
4. Create a Cloud Firestore database.
5. Open the Firebase project settings and copy the Android app's API key, App ID and project ID into:
   - `app/src/main/res/values/strings.xml`
6. Replace the three `REPLACE_WITH_...` values. The project uses FirebaseOptions directly and does not need `google-services.json`.
7. Deploy the rules in `firestore.rules` to Firestore before allowing user-generated content. You can paste the rules into Firebase Console → Firestore Database → Rules, or use the Firebase CLI.
8. Create a Firebase **Web app** in the same project and copy its public web config into `docs/account-deletion.html` (the page uses the same Firebase Authentication and Firestore project).

Do not put service-account credentials, private keys, or administrator secrets in the Android app or HTML page. The Firebase web API key is a public client identifier; Firestore Security Rules are the security boundary.

Firebase Spark includes no-cost quotas for common services, but it is not unlimited. Monitor usage in Firebase Console. Firestore service can be paused for the rest of the month if Spark quotas are exceeded. Storage, phone authentication, Cloud Functions and other services may require billing; this MVP avoids image/video uploads and phone verification.

## 3. Host the legal and deletion pages

The `docs/` folder contains:
- `privacy-policy.html` and `terms-of-use.html` (HTML pages corresponding to the Markdown drafts)
- `account-deletion.html` (external request page; it becomes functional after Firebase Web config is inserted)

Before publication, replace `YOUR_SUPPORT_EMAIL`, publisher details, and all Firebase web placeholders. Host the pages on an active, public, non-geofenced HTTPS URL, for example with GitHub Pages. Enter the Privacy Policy URL and Account Deletion URL in the relevant Google Play Console fields. The app also includes the Terms & Safety content in-app; make sure the hosted legal text matches the final app text.

## 4. Moderation and account deletion are operational responsibilities

The app provides report and block controls and writes reports to Firestore. The operator must monitor the `reports` collection and take timely action. Read `docs/moderation-playbook.md` before launch.

The app and external webpage create deletion requests in `deletionRequests`. A request is not deletion by itself. The operator must verify the account owner, delete the account and associated user data, delete the Firebase Authentication account, and record completion. The in-app Profile screen offers the request path; the external webpage supplies the path for users who have uninstalled the app.

## 5. Build a release Android App Bundle

1. In Android Studio select **Build → Generate Signed Bundle / APK → Android App Bundle**.
2. Create and securely back up a release upload key. Never share the keystore or passwords.
3. Choose the `release` build variant and produce the `.aab`.
4. Test the signed build on supported devices before uploading to Play Console.
5. Complete the Play Console app content, Data safety, target audience/age gate, content rating, privacy policy, account deletion URL, store listing, screenshots, and testing track requirements. New personal Play Console accounts must complete a closed test with at least 12 testers opted in continuously for 14 days before applying for production access.

The package name is `com.vybe.social`. Version starts at `1.0.0` / version code `1`. Keep the signing key safe for future updates.

## 6. Current MVP limits

- Text posts only; photo/video upload and direct messaging are intentionally excluded from this first low-cost build.
- Offline demo mode is local to one device and is not a multi-user service.
- Discovery challenges are starter prompts, not a personalised recommendation engine.
- The app records reports, but human review/action must be staffed by the publisher.
- Account deletion is initiated through a request queue; the publisher must complete the deletion workflow described in the moderation playbook.
- The app title and package identifier are provisional. Public Play Store listings already use the VYBE name; do a proper brand/trademark clearance and rename the app/package before public release.
- VYBE is a working project foundation, not a guarantee of Google Play approval or trending success.
