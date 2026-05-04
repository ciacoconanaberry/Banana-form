# Test Vectors

The following test cases should be used to validate the system's compliance with the contracts.

## TV-01: Valid Login
- **Input**: `{ "username": "jaja", "password": "jakarta", "form_code": "https://docs.google.com/forms/..." }`
- **Expected**: `200 OK`, `status: success`, `data.token` present.

## TV-02: Invalid Password
- **Input**: `{ "username": "jaja", "password": "wrong", "form_code": "..." }`
- **Expected**: `401 Unauthorized`, `error.code: AUTH_INVALID`.

## TV-03: Malformed Form Code
- **Input**: `{ "username": "jaja", "password": "jakarta", "form_code": "http://evil.com" }`
- **Expected**: `400 Bad Request`, `error.code: VALIDATION_FAILED`.

## TV-04: Successful Submission (Online)
- **Header**: `Authorization: Bearer <valid_token>`
- **Input**: `{ "form_code": "...", "form_data": { "entry.1": "A" } }`
- **Expected**: `200 OK`, `status: success`, `data.submission_id` present.

## TV-05: Expired Token Submission
- **Header**: `Authorization: Bearer <expired_token>`
- **Input**: `{ "form_code": "...", "form_data": { "entry.1": "A" } }`
- **Expected**: `401 Unauthorized`, `error.code: TOKEN_EXPIRED`.
