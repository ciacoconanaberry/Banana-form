# Contract Checklist

Use this checklist to verify that the implementation adheres to the defined contracts.

## 1. Authentication
- [ ] `/auth/login` returns `200 OK` with a valid JWT for `jaja`/`jakarta`.
- [ ] `/auth/login` returns `401 Unauthorized` for incorrect credentials.
- [ ] JWT contains the `form_url` in the payload.
- [ ] JWT has a `exp` (expiration) claim set to 24 hours.

## 2. Form Submission
- [ ] `/forms/submit` requires a valid Bearer token.
- [ ] Gateway correctly transforms JSON fields into `x-www-form-urlencoded` for Google Forms.
- [ ] Gateway handles Google Forms 302/200 responses as success.
- [ ] Gateway returns `502 Bad Gateway` if Google Forms is unreachable.

## 3. Data Integrity
- [ ] Form codes starting with anything other than Google Forms URL pattern are rejected.
- [ ] UUIDs are generated for every new submission.
- [ ] Timestamps are in UTC ISO 8601 format.
