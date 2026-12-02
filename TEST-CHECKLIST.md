# VYBE pre-release test checklist

## Device and account tests
- [ ] Install debug build on a clean Android 8.0+ device/emulator.
- [ ] Confirm offline demo launches without Firebase settings.
- [ ] Create a demo post, like it, comment, share it, restart app and verify local data persists.
- [ ] Accept the adult-only Terms gate; verify posting is unavailable before acceptance.
- [ ] Configure Firebase and test email registration, sign-in, password reset and sign-out.
- [ ] Verify a newly created account receives the terms acceptance record.
- [ ] Sign in with a second test account on another device and verify posts/comments/likes sync.
- [ ] Verify a user can report a post and a user; check the `reports` collection.
- [ ] Verify blocking an account hides its posts in the blocking user's feed.
- [ ] Verify Firestore rules reject unauthenticated writes and oversized content.
- [ ] Submit an in-app deletion request and an external webpage deletion request; verify both appear in `deletionRequests`.
- [ ] Complete the operator's actual deletion procedure on a test account and verify all associated content/data is removed.
- [ ] Test on different screen sizes, slow networks, airplane mode, and process restart.

## Policy and release tests
- [ ] Publish a complete privacy policy and terms page with real publisher and contact information.
- [ ] Host a working external account-deletion page and place that exact URL in Play Console.
- [ ] Verify the moderation team can review reports and complete actions daily.
- [ ] Complete the Play Console Data safety, content rating, target audience, age-gating, and UGC declarations accurately.
- [ ] Generate a signed release AAB and test the signed build via an internal testing track.
- [ ] Prepare store icon, screenshots, feature graphic, short description, full description and support contact.
- [ ] Confirm the developer account, app name, branding and trademark clearance.

- [ ] For a new personal Play Console account, complete the required closed test with at least 12 continuously opted-in testers for 14 days, then apply for production access.
