# Entities

## 1. User
- **ID**: Unique string (username).
- **Name**: Full name of the surveyor.
- **Role**: Functional role (e.g., "surveyor").

## 2. Submission
- **ID**: UUID v4 generated at submission time.
- **FormCode**: The target Google Forms URL.
- **Data**: Key-value map of field values (e.g., `{"entry.123": "Value"}`).
- **Timestamp**: ISO 8601 creation time.
- **Status**: The current state (Pending, Synced, Failed).

## 3. Form Definition (Virtual)
*Note: In MVP, the schema is hardcoded or derived from the UI, but conceptually:*
- **Title**: Form title.
- **Sections**: List of form sections.
- **Fields**: List of fields per section.

## 4. Field Entry
- **Key**: The Google Form `entry.XXXX` ID.
- **Value**: The user-provided content.
- **Label**: Human-readable field name.
