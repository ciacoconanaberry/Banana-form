# State Lifecycle: Submission

The following states track the lifecycle of a form submission from creation to final synchronization.

## 1. DRAFT
- **Definition**: Form data currently being entered by the user.
- **Location**: In-memory app state.
- **Transition**: Moves to PENDING (Offline) or SYNCED (Online) upon clicking Submit.

## 2. PENDING (Offline)
- **Definition**: Submission failed initial network attempt and is stored locally.
- **Location**: Browser LocalStorage.
- **Transition**: Moves to SYNCING when the user triggers a manual sync.

## 3. SYNCING
- **Definition**: Data is currently being transmitted to the API Gateway.
- **Location**: Network Transit.
- **Transition**: Moves back to PENDING on failure, or SYNCED on success.

## 4. SYNCED (Final)
- **Definition**: Data successfully accepted by Google Forms backend.
- **Location**: Google Spreadsheet (Final Destination).
- **Action**: Removed from local application state and storage.

## 5. FAILED (Hard Error)
- **Definition**: API Gateway rejected the submission (e.g., invalid schema).
- **Location**: LocalStorage (marked as error).
- **User Action**: Requires manual correction or deletion from the offline dialog.
