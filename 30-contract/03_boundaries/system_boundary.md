# System Boundary

The GForm Runtime MVP system interacts with external entities at the following boundaries:

## 1. User Boundary (Frontend)
- **Input**: User credentials, form data, QR code scans.
- **Output**: Rendered form, progress indicators, submission status, offline queue badge.
- **Technology**: Flutter Web (Material Design 3).

## 2. API Gateway Boundary (Application)
- **Input**: JWT-authenticated REST requests (`/auth/login`, `/forms/submit`).
- **Output**: JSON responses (Tokens, Submission IDs, Error details).
- **Security**: TLS 1.3, JWT Verification.

## 3. Google Forms Boundary (Infrastructure)
- **Input**: `x-www-form-urlencoded` data via `POST` to `formResponse`.
- **Output**: HTTP Status Codes (200 OK, 302 Redirect).
- **Direction**: Outbound from API Gateway to Google servers.

## 4. LocalStorage Boundary (Client-side)
- **Persistence**: Encoded JSON strings representing the **OfflineQueue**.
- **Scope**: Isolated to the browser's domain-specific storage.
