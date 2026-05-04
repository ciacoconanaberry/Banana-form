# Value Objects

Value objects in the system represent immutable data types with no identity of their own.

## 1. GoogleFormURL
- **Validation**: Must start with `https://docs.google.com/forms/`.
- **Purpose**: Target for the form submission proxy.

## 2. JWT (JSON Web Token)
- **Structure**: Header, Payload (sub, exp, iat), Signature.
- **Expiration**: 24 hours.

## 3. Timestamp
- **Format**: ISO 8601 with timezone (e.g., `2026-04-30T10:30:00Z`).

## 4. AuthCredentials
- **Username**: Non-empty string.
- **Password**: Securely transmitted non-empty string.

## 5. QRData
- **Format**: Plain text or URL extracted from a scanned QR code.
