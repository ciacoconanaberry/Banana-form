# Constraints

## Technical Constraints
- **Platform**: Must be built as a Flutter Web SPA; no native mobile distribution for MVP.
- **Backend**: FastAPI (Python) for the API Gateway.
- **Storage**: No server-side database; all persistent data must go to Google Forms or be cached in LocalStorage.
- **Security**: JWT-based authentication with a 24-hour expiration.
- **Deployment**: Static file hosting for Frontend, Docker container for Backend.

## Business Constraints
- **Timeline**: 4-week development window for the complete MVP.
- **Cost**: Minimize infrastructure costs by leveraging Google Forms as the primary data store.
- **Complexity**: Keep the UI/UX extremely simple for field use; avoid complex navigation or nested menus.

## Non-Functional Requirements
- **Lighthouse Score**: Accessibility and Best Practices score ≥ 90.
- **Latency**: API Gateway overhead should be < 200ms per request.
- **Queue Limit**: Maximum of 500 pending submissions in LocalStorage.
