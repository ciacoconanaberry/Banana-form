# Error Policy

## Standard Error Response Format
All API errors must return a consistent JSON structure:

```json
{
  "status": "error",
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable message",
    "details": []
  }
}
```

## Error Codes

| Code | HTTP Status | Meaning |
| :--- | :--- | :--- |
| **AUTH_INVALID** | 401 | Incorrect username or password. |
| **TOKEN_EXPIRED** | 401 | JWT token has expired. |
| **TOKEN_INVALID** | 401 | JWT signature verification failed. |
| **VALIDATION_FAILED** | 400 | Payload does not match schema. |
| **GATEWAY_ERROR** | 502 | Google Forms backend is unreachable or returned an error. |
| **RATE_LIMIT** | 429 | Too many requests from this user. |

## Client Handling
- **401**: Redirect user to Login screen and clear local token.
- **429**: Show "Too many attempts, please wait" toast.
- **502**: Automatically trigger **Offline Queueing**.
