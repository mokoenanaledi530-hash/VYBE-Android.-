# VYBE moderation operations (required before public launch)

The in-app Report post and Report user actions create Firestore documents in `reports`. Account blocks are stored at `users/{uid}/blocked/{blockedUid}`. Reports are private to the operator; ordinary users cannot read them through the client.

## Daily operating routine

1. Assign a named human moderator and a backup. Publish a monitored support/safety email address.
2. Review the Firebase Console `reports` collection at least daily during launch and more frequently when usage grows. Prioritise threats, exploitation, doxxing, targeted harassment, and any content involving a minor.
3. Open the reported post/user, document the decision, and take action: remove the post, restrict or terminate the account, or record why no action was taken. Use the Firebase Console with an administrator account; do not grant moderator access to ordinary users.
4. A user block hides the blocked account's posts from the blocking user's feed. A block is not a substitute for reviewing a report.
5. Review deletion requests in the `deletionRequests` collection. Verify ownership, remove the account's posts, comments, likes, reports and block records as required, delete the user profile and Firebase Authentication account, then record completion outside the app. Do not leave a deletion request open after completion.
6. Keep a minimal moderation audit record with the request/report ID, date, action and moderator. Retain only what is necessary for safety, fraud prevention or legal obligations and disclose any retention in the privacy policy.

## Before launch

- Replace every publisher, email, domain and Firebase placeholder.
- Test reports and deletion requests using real test accounts.
- Decide response-time targets and staff the process; an unmonitored report collection is not effective moderation.
- Keep the 18+ gate enabled and do not market the app to children.
- Publish the complete Terms of Use and Privacy Policy, and keep them aligned with the app's actual data practices.
