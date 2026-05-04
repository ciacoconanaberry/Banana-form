# Exception Flows

## EF-01: Authentication Failure
- **Condition**: User enters incorrect username/password.
- **Action**: API Gateway returns 401 Unauthorized.
- **App Behavior**: Display "Invalid username or password" toast, stay on Login screen.

## EF-02: QR Scan Timeout/Failure
- **Condition**: Camera cannot focus or no QR detected for 30 seconds.
- **Action**: Scanner modal shows timeout warning.
- **App Behavior**: Allow user to retry scan or provide manual entry fallback (if enabled by policy).

## EF-03: Storage Full
- **Condition**: LocalStorage reaches 500 pending submissions.
- **Action**: Submission attempt triggers "Storage Full" error.
- **App Behavior**: Warning: "Queue limit reached. Please sync data before taking more surveys."

## EF-04: Batch Sync Partial Success
- **Condition**: During "Submit Now", some items succeed and others fail (e.g., flaky connection).
- **Action**: Loop continues until first hard failure.
- **App Behavior**: Update badge to reflect remaining items. Show "Partial sync: 5/10 items sent."
