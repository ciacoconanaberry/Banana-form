# Validation Policy

## 1. Client-Side Validation
- **Required Fields**: Basic check for non-empty values before allowing navigation to the next section or submission.
- **Format Check**: 
    - Date must follow `YYYY-MM-DD`.
    - Time must follow `HH:MM` (24h format).
- **QR Code**: Validated for successful decoding and non-empty content.

## 2. Server-Side Validation (API Gateway)
- **Token**: JWT must be present, non-expired, and signed by the valid key.
- **Payload Schema**: The `form_data` must be an object with string values.
- **Form URL**: The `form_code` must match the URL pattern for Google Forms.

## 3. Strictness
- **MVP Rule**: Fields are generally treated as optional strings unless specified as "Required" in the PRD (Username, Password, Form Code).
- **Integrity**: Any field with `entry.XXXX` keys that does not follow the naming convention is rejected.
