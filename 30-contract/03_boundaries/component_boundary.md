# Component Boundary

## Frontend Components (Surveyor App)
- **UI Layer**: Widgets and Screens. No direct network calls.
- **State Management**: Holds `AuthStatus`, `FormState`, and `OfflineQueue`.
- **Service Layer**: 
    - `ApiClient`: Talks to API Gateway.
    - `ScannerService`: Talks to Browser Camera API.
    - `StorageService`: Talks to LocalStorage API.

## Backend Components (API Gateway)
- **Controller Layer**: FastAPI routes. Request/Response validation.
- **Service Layer**:
    - `AuthService`: Token generation and user lookup.
    - `ProxyService`: Data transformation and Google Forms transmission.
- **Infrastructure**:
    - `UserStore`: In-memory user credentials.
    - `HttpClient`: Async HTTP client for proxying.

## Shared Boundary
- **Schemas**: Shared Pydantic/JSON schemas define the exact format of communication between Frontend and Backend.
