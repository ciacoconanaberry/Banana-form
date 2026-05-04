# Mapping Rules

## App-to-Google Mapping

| App Field Type | Google Form Entry Format | Mapping Logic |
| :--- | :--- | :--- |
| **Short Answer** | `entry.XXXX` | Direct string copy. |
| **Date** | `entry.XXXX_year`, `entry.XXXX_month`, `entry.XXXX_day` | Split ISO 8601 `YYYY-MM-DD` into components. |
| **Time** | `entry.XXXX_hour`, `entry.XXXX_minute` | Split ISO 8601 `HH:MM` into components. |
| **Dropdown** | `entry.XXXX` | Selected option string. |
| **Radio** | `entry.XXXX` | Selected option string. |
| **QR Scan** | `entry.XXXX` | Scanned text string. |

## Complex Field Examples

### Date Mapping
- **Input**: `2026-04-30`
- **Output**:
    - `entry.1001_year`: `2026`
    - `entry.1001_month`: `04`
    - `entry.1001_day`: `30`

### Time Mapping
- **Input**: `14:30`
- **Output**:
    - `entry.2001_hour`: `14`
    - `entry.2001_minute`: `30`

*Note: The exact `entry.XXXX` IDs must be extracted from the Google Form's HTML source or pre-configured in the Target Form setup.*
