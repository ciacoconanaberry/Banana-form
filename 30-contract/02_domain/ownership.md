# Ownership

## Data Ownership Rules

1. **Submission Ownership**:
   - Every **Submission** is owned by the **User** who created it.
   - Submissions in the **OfflineQueue** are private to the device and the user session.

2. **Session Ownership**:
   - A **Session** is private to the browser instance.
   - Auth tokens are stored in the browser's secure context and belong to the logged-in user.

3. **Backend Ownership**:
   - The **API Gateway** owns the logic for verification and transformation.
   - **Google Forms** owns the final persistent record once successfully synced.

4. **Schema Ownership**:
   - The **Contract Repository** (this repo) is the source of truth for all domain entities and API schemas.
   - Implementation code (Frontend/Backend) must derive their models from these contracts.
