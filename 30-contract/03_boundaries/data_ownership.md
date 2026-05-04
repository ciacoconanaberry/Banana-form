# Data Ownership and Location

| Data Category | Primary Location | Secondary/Cache | Lifetime |
| :--- | :--- | :--- | :--- |
| **User Credentials** | API Gateway (In-Memory) | - | App Runtime |
| **Active Session (JWT)** | Browser LocalStorage | App Memory | 24 Hours |
| **Draft Form Data** | App Memory | - | Until Clear/Submit |
| **Offline Submissions** | Browser LocalStorage | - | Until Synced |
| **Synced Submissions** | Google Sheets | - | Permanent |
| **Target Form URL** | API Gateway | Browser LocalStorage | Permanent |

## Data Flow Rules
- Data **MUST NOT** be stored in the API Gateway permanently (no database).
- Data **MUST NOT** be cached in the API Gateway; it is a stateless proxy.
- LocalStorage is the **SOVEREIGN** location for data when the device is offline.
