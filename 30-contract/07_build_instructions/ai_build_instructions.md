# AI Build Instructions

This document provides critical guidelines for AI agents responsible for implementing the Frontend and Backend components of the GForm Runtime MVP.

## Core Directives

1. **Contract-First Implementation**:
   - **DO NOT** deviate from the schemas defined in `30-contract/05_schemas/`.
   - Use the **Pydantic models** provided in `30-contract/09_generated_models/pydantic/` directly in the Backend code.
   - Use the **OpenAPI specification** in `30-contract/04_contracts/api/openapi.yaml` to generate Frontend API clients.

2. **Backend Development (FastAPI)**:
   - Implement the `AuthService` and `ProxyService` as stateless components.
   - Use an async HTTP client (e.g., `httpx`) for proxying to Google Forms.
   - Ensure the transformation logic matches `30-contract/04_contracts/integrations/mapping_rules.md`.

3. **Frontend Development (Flutter Web)**:
   - Prioritize **Mobile-First** design using Material Design 3.
   - Implement the `OfflineQueue` logic exactly as described in `30-contract/01_use_cases/state_lifecycle.md`.
   - Ensure camera permissions for QR scanning are handled gracefully.

4. **Forbidden Assumptions**:
   - **DO NOT** assume a server-side database exists.
   - **DO NOT** add user registration features.
   - **DO NOT** use Google OAuth; stick to the specified JWT-based login.

## Success Criteria for Implementation
- The Frontend should load from cache and allow form entry without an internet connection.
- Submissions should appear correctly in the target Google Sheet after sync.
- The Offline Badge must accurately reflect the number of pending local items.
