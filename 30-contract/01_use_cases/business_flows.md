# Business Flows

## Flow 1: Successful Online Submission
1. **Login**: User enters credentials and Form Code. API Gateway returns JWT.
2. **Form Entry**: User fills Section 1 (General Info).
3. **Next Section**: User clicks "Next", fills Section 2 (Equipment Info).
4. **QR Scan**: User clicks "Scan QR" on Serial Number field, scans code, field populates.
5. **Review**: User navigates back/forth to check data.
6. **Submit**: User clicks "Submit" on final section.
7. **Processing**: API Gateway transforms data and forwards to Google Forms.
8. **Confirmation**: App shows "Submitted successfully", clears form, returns to Start.

## Flow 2: Offline Capture & Later Sync
1. **Action**: User clicks "Submit" while in a signal-dead zone.
2. **Failure**: Network request fails/times out.
3. **Queue**: System generates UUID, stores data in LocalStorage, increments offline badge.
4. **Notification**: App shows "Submission stored offline".
5. **Manual Sync**: User returns to base, taps offline badge, clicks "Submit Now".
6. **Syncing**: System iterates through queue, submitting each item to API Gateway.
7. **Cleanup**: Successfully submitted items are removed from LocalStorage.
