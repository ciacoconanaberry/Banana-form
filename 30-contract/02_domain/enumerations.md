# Enumerations

## 1. SubmissionStatus
- `PENDING`: Stored locally, waiting for sync.
- `SYNCING`: Currently being transmitted.
- `SYNCED`: Successfully received by backend.
- `FAILED`: Permanently failed or requires manual intervention.

## 2. FieldType
- `SHORT_ANSWER`: Simple text input.
- `DATE`: Date picker input.
- `TIME`: Time picker input.
- `DROPDOWN`: Selection from a list.
- `RADIO`: Single choice selection.
- `QR_SCAN`: Read-only text field populated by camera.

## 3. AuthStatus
- `AUTHENTICATED`: Valid JWT present.
- `UNAUTHENTICATED`: No token or expired token.
- `LOGGING_IN`: Request in progress.
