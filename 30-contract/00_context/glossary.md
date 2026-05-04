# Glossary

| Term | Definition |
| :--- | :--- |
| **Form Code** | The specific Google Forms `formResponse` URL used for submission. |
| **Offline Queue** | A local storage structure in the browser that holds submissions that failed due to network issues. |
| **Batch Sync** | The process of manually or automatically sending multiple queued offline submissions to the server. |
| **API Gateway** | The backend service (FastAPI) that authenticates users and proxies requests to Google Forms. |
| **Entry ID** | The unique identifier used by Google Forms for each input field (e.g., `entry.123456`). |
| **Surveyor App** | The Flutter Web application used by field personnel. |
| **QR Trigger** | A specific form field marked with `[Scan QR]` that activates the camera scanner. |
| **JWT** | JSON Web Token used for session authentication between the app and the API Gateway. |
