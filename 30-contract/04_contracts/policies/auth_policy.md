# Authentication Policy

## 1. Token Specification
- **Type**: JSON Web Token (JWT).
- **Algorithm**: HS256 (HMAC with SHA-256).
- **Signing Key**: Managed securely on the API Gateway (never exposed to frontend).

## 2. Token Payload
```json
{
  "sub": "username",
  "name": "Full Name",
  "role": "surveyor",
  "form_url": "https://...",
  "iat": 1714464000,
  "exp": 1714550400
}
```

## 3. Lifecycle
- **Issuance**: Upon successful `/auth/login`.
- **Validity**: 24 hours from issuance.
- **Renewal**: No automatic renewal. User must re-login after expiry.
- **Revocation**: Client-side logout clears the token from LocalStorage. Server-side revocation is not implemented in MVP.

## 4. Transmission
- **Header**: `Authorization: Bearer <token>`
- **Transport**: MUST use HTTPS (TLS 1.2+).
