# Software Architecture Document (SAD)

## GForm Runtime MVP v1.0

---

### Document Information

| Field                 | Details                      |
| --------------------- | ---------------------------- |
| **Document Version**  | 1.0                          |
| **Date Created**      | April 30, 2026               |
| **Last Updated**      | April 30, 2026               |
| **Author**            | Architecture Team            |
| **Status**            | Approved                     |
| **Related Documents** | 01_prd.md, api-contract.yaml |

---

## Table of Contents

1. [Architecture Overview](#1-architecture-overview)
2. [Architectural Goals and Constraints](#2-architectural-goals-and-constraints)
3. [System Architecture](#3-system-architecture)
4. [Component Architecture](#4-component-architecture)
5. [Data Architecture](#5-data-architecture)
6. [Security Architecture](#6-security-architecture)
7. [Deployment Architecture](#7-deployment-architecture)
8. [Technology Stack Details](#8-technology-stack-details)
9. [Cross-Cutting Concerns](#9-cross-cutting-concerns)
10. [Architecture Decision Records](#10-architecture-decision-records)
11. [Quality Attributes](#11-quality-attributes)
12. [Appendices](#12-appendices)

---

## 1. Architecture Overview

### 1.1 System Context

GForm Runtime MVP is a web-based system that provides an alternative frontend for Google Forms with enhanced features for field surveyors. The system follows a **three-tier architecture** with clear separation between presentation, application, and data layers.

### 1.2 High-Level Architecture Pattern

┌─────────────────────────────────────────────────────────────────┐
│ PRESENTATION TIER │
│ │
│ ┌─────────────────────────────────────────────────────────┐ │
│ │ Surveyor Web App (Flutter Web) │ │
│ │ Single Page Application (SPA) │ │
│ │ │ │
│ │ ┌──────────┐ ┌──────────┐ ┌────────────────────┐ │ │
│ │ │ UI │ │ State │ │ Service Layer │ │ │
│ │ │ Widgets │ │ Mgmt │ │ (API/Offline) │ │ │
│ │ └──────────┘ └──────────┘ └────────────────────┘ │ │
│ └─────────────────────────────────────────────────────────┘ │
│ │ │
└──────────────────────────────┼─────────────────────────────────────┘
│ HTTPS/REST
│
┌──────────────────────────────┼─────────────────────────────────────┐
│ APPLICATION TIER │
│ │ │
│ ┌───────────────────────────▼──────────────────────────────┐ │
│ │ API Gateway (FastAPI) │ │
│ │ │ │
│ │ ┌──────────┐ ┌──────────┐ ┌────────────────────┐ │ │
│ │ │ Auth │ │ Form │ │ Middleware │ │ │
│ │ │ Service │ │ Proxy │ │ (Rate/CORS/Log) │ │ │
│ │ └──────────┘ └──────────┘ └────────────────────┘ │ │
│ └──────────────────────────────────────────────────────────┘ │
│ │ │
└──────────────────────────────┼─────────────────────────────────────┘
│ HTTPS/REST
│
┌──────────────────────────────┼─────────────────────────────────────┐
│ DATA TIER │
│ │ │
│ ┌───────────────────────────▼──────────────────────────────┐ │
│ │ External Services │ │
│ │ │ │
│ │ ┌──────────────────┐ ┌────────────────────────┐ │ │
│ │ │ Google Forms │ │ Browser LocalStorage │ │ │
│ │ │ API │ │ (Offline Data) │ │ │
│ │ └──────────────────┘ └────────────────────────┘ │ │
│ └──────────────────────────────────────────────────────────┘ │
│ │
└───────────────────────────────────────────────────────────────────┘

### 1.3 Key Architectural Drivers

| Driver                      | Description                             | Impact                                 |
| --------------------------- | --------------------------------------- | -------------------------------------- |
| **Offline-First**           | Must work without internet connectivity | Local storage, sync mechanisms         |
| **Mobile-First**            | Primary users on mobile devices         | Responsive design, touch optimization  |
| **QR Integration**          | Camera-based QR scanning                | Browser API usage, permission handling |
| **Google Forms Compatible** | Must submit to Google Forms backend     | Proxy pattern, format transformation   |
| **Simple Authentication**   | Independent user management             | JWT-based auth, in-memory user store   |
| **Rapid MVP Development**   | 4-week timeline                         | Minimal dependencies, proven patterns  |

---

## 2. Architectural Goals and Constraints

### 2.1 Goals

| Goal                    | Priority | Measurement                                     |
| ----------------------- | -------- | ----------------------------------------------- |
| **Offline Reliability** | Critical | 100% data preservation during connectivity loss |
| **Mobile Usability**    | Critical | Usable on 320px+ screens                        |
| **Performance**         | High     | Page load < 3s on 4G, FCP < 2s                  |
| **Security**            | High     | JWT auth, HTTPS, no password storage            |
| **Simplicity**          | High     | Minimal components, easy to maintain            |
| **Deployability**       | Medium   | Deployable as static files + container          |
| **Testability**         | Medium   | Clear separation for unit testing               |

### 2.2 Constraints

| Constraint                    | Type      | Description                                   |
| ----------------------------- | --------- | --------------------------------------------- |
| **Flutter Web Only**          | Technical | No native mobile SDK to avoid 20GB+ size      |
| **No External Auth Provider** | Business  | Self-managed user login, separate from Google |
| **Browser Storage Only**      | Technical | No server-side database for MVP               |
| **REST API Only**             | Technical | HTTP/HTTPS communication, no WebSockets       |
| **Single User Type**          | Business  | Only "surveyor" role in MVP                   |
| **Single Form Code**          | Business  | Pre-configured Google Form URL                |
| **4-Week Timeline**           | Project   | Limited development time for MVP              |

### 2.3 Key Non-Functional Requirements

| Category      | Requirement               | Target                              |
| ------------- | ------------------------- | ----------------------------------- |
| Performance   | First Contentful Paint    | < 2 seconds                         |
| Performance   | Time to Interactive       | < 3 seconds                         |
| Performance   | QR detection time         | < 1 second                          |
| Reliability   | Offline data preservation | 100%                                |
| Reliability   | API Gateway uptime        | 99.5%                               |
| Security      | Authentication            | JWT with 24h expiry                 |
| Security      | Data in transit           | TLS 1.3                             |
| Usability     | Minimum screen width      | 320px                               |
| Usability     | Touch target size         | 44x44px                             |
| Compatibility | Browser support           | Chrome 90+, Safari 14+, Firefox 88+ |

---

## 3. System Architecture

### 3.1 Architecture Style: Layered + Service-Oriented

The system combines a **layered architecture** within each component with a **service-oriented** communication pattern between components.

**Layers within Flutter Web App**:
┌─────────────────────────────────────────┐
│ Presentation Layer │
│ (Widgets, Screens, Navigation) │
├─────────────────────────────────────────┤
│ State Management Layer │
│ (Providers, State, Business Logic) │
├─────────────────────────────────────────┤
│ Service Layer │
│ (API Client, Storage, Scanner) │
├─────────────────────────────────────────┤
│ Infrastructure Layer │
│ (HTTP, LocalStorage, Camera API) │
└─────────────────────────────────────────┘

text

**Layers within API Gateway**:
┌─────────────────────────────────────────┐
│ Controller Layer │
│ (Route Handlers, Request Validation) │
├─────────────────────────────────────────┤
│ Service Layer │
│ (Auth Logic, Form Proxy, Rate Limiter)│
├─────────────────────────────────────────┤
│ Infrastructure Layer │
│ (HTTP Client, JWT Library, Logging) │
└─────────────────────────────────────────┘

text

### 3.2 System Interaction Patterns

#### Pattern 1: Online Request-Response

Surveyor App → [POST /forms/submit] → API Gateway → [POST formResponse] → Google Forms
Surveyor App ← [200 OK] ← API Gateway ← [200 OK] ← Google Forms

text

#### Pattern 2: Offline Store-and-Forward

Surveyor App → [Save to localStorage] → (connection lost)
... time passes ...
Surveyor App → [Retrieve from localStorage] → [POST /forms/submit] → API Gateway

text

#### Pattern 3: Token-Based Authentication

Surveyor App → [POST /auth/login {credentials}] → API Gateway
Surveyor App ← [200 OK {JWT token}] ← API Gateway
Surveyor App → [GET/POST {Authorization: Bearer JWT}] → API Gateway

text

### 3.3 Process View

#### Form Submission Sequence (Online)

```mermaid
sequenceDiagram
    actor User
    participant FE as Surveyor Web App
    participant API as API Gateway
    participant GF as Google Forms
    participant LS as LocalStorage

    User->>FE: Fill form & click Submit
    activate FE

    FE->>FE: Validate form data
    FE->>FE: Check network connectivity

    alt Online
        FE->>API: POST /forms/submit
        activate API

        API->>API: Validate JWT token
        API->>API: Transform form data

        API->>GF: POST formResponse
        activate GF
        GF-->>API: 200 OK
        deactivate GF

        API-->>FE: 200 OK {success}
        deactivate API

        FE-->>User: Show success message
        FE->>FE: Clear form data

    else Offline
        FE->>FE: Generate UUID
        FE->>LS: Store submission
        activate LS
        LS-->>FE: Confirmed
        deactivate LS

        FE->>FE: Increment offline count
        FE-->>User: Show offline notification
        FE-->>User: Update badge "Offline: X"
    end

    deactivate FE
Batch Synchronization Sequence
```

sequenceDiagram
actor User
participant FE as Surveyor Web App
participant LS as LocalStorage
participant API as API Gateway
participant GF as Google Forms

    User->>FE: Click "Submit Now"
    activate FE

    FE->>LS: Get pending submissions
    activate LS
    LS-->>FE: Return submissions list
    deactivate LS

    FE-->>User: Show sync progress

    loop For each submission
        FE->>FE: Check network

        alt Online
            FE->>API: POST /forms/submit
            activate API
            API->>GF: POST formResponse
            activate GF
            GF-->>API: 200 OK
            deactivate GF
            API-->>FE: 200 OK
            deactivate API

            FE->>LS: Remove synced submission
            activate LS
            LS-->>FE: Confirmed
            deactivate LS

            FE->>FE: Update progress

        else Offline
            FE->>FE: Stop sync, keep remaining
            FE-->>User: Show partial sync message
        end
    end

    FE->>FE: Update offline count
    FE-->>User: Show final sync status

    deactivate FE

3.4 Container Diagram (C4 Model - Level 1)
┌──────────────────────────────────────────────────────────────────────┐
│ User's Mobile Browser │
│ │
│ ┌────────────────────────────────────────────────────────────────┐ │
│ │ Surveyor Web App [Container] │ │
│ │ Flutter Web SPA │ │
│ │ │ │
│ │ Authenticates users, renders form, scans QR codes, │ │
│ │ stores offline submissions, manages sync │ │
│ └────────────┬──────────────────────────────┬────────────────────┘ │
│ │ │ │
│ │ HTTPS │ Browser API │
│ │ │ │
└───────────────┼──────────────────────────────┼────────────────────────┘
│ │
│ │
┌───────────────┼──────────────────────────────┼────────────────────────┐
│ ▼ ▼ │
│ ┌────────────────────────┐ ┌──────────────────────────┐ │
│ │ API Gateway [Container]│ │ Browser Storage │ │
│ │ FastAPI Application │ │ [Container] │ │
│ │ │ │ │ │
│ │ - Authentication │ │ - localStorage API │ │
│ │ - Form Proxy │ │ - IndexedDB (future) │ │
│ │ - Rate Limiting │ │ - Camera API │ │
│ │ - Request Logging │ │ │ │
│ └────────────┬─────────────┘ └──────────────────────────┘ │
│ │ │
│ │ HTTPS │
│ │ │
│ ▼ │
│ ┌────────────────────────────────────┐ │
│ │ Google Forms API [External] │ │
│ │ Third-party Service │ │
│ └─────────────────────────────────────┘ │
│ │
│ Deployment Environment │
└───────────────────────────────────────────────────────────────────────┘

4. Component Architecture
   4.1 Flutter Web App - Component Breakdown
   4.1.1 Component Diagram (C4 Level 2)
   text
   ┌─────────────────────────────────────────────────────────────────┐
   │ Surveyor Web App │
   │ │
   │ ┌─────────────────────────────────────────────────────────────┐│
   │ │ UI Components ││
   │ │ ││
   │ │ ┌──────────┐ ┌──────────┐ ┌───────────┐ ┌──────────┐ ││
   │ │ │ Login │ │ Form │ │ QR │ │ Offline │ ││
   │ │ │ Screen │ │ Screen │ │ Scanner │ │ Dialog │ ││
   │ │ └──────────┘ └──────────┘ └───────────┘ └──────────┘ ││
   │ └─────────────────────────────────────────────────────────────┘│
   │ │ │
   │ ┌─────────────────────────────────────────────────────────────┐│
   │ │ State Management (Providers) ││
   │ │ ││
   │ │ ┌──────────┐ ┌──────────┐ ┌───────────┐ ││
   │ │ │ Auth │ │ Form │ │ Offline │ ││
   │ │ │ Provider │ │ State │ │ Storage │ ││
   │ │ └──────────┘ └──────────┘ └───────────┘ ││
   │ └─────────────────────────────────────────────────────────────┘│
   │ │ │
   │ ┌─────────────────────────────────────────────────────────────┐│
   │ │ Service Layer ││
   │ │ ││
   │ │ ┌──────────┐ ┌──────────┐ ┌───────────┐ ┌──────────┐ ││
   │ │ │ API │ │ QR │ │ Storage │ │Connectivity│ ││
   │ │ │ Client │ │ Scanner │ │ Service │ │ Service │ ││
   │ │ └──────────┘ └──────────┘ └───────────┘ └──────────┘ ││
   │ └─────────────────────────────────────────────────────────────┘│
   │ │
   └───────────────────────────────────────────────────────────────────┘
   4.1.2 Component Specifications
   Component: AuthProvider

Aspect Detail
Responsibility Manage authentication state and JWT tokens
Dependencies ApiClient, SharedPreferences
State isAuthenticated, token, username, formCode
Methods login(), logout(), getToken(), isTokenValid()
Events Notifies listeners on auth state change
text
Interface:

- login(username, password, formCode) → Future<bool>
- logout() → void
- getToken() → String?

* \_validateToken() → bool
* \_persistToken() → Future<void>
* \_loadPersistedToken() → Future<void>
  Component: FormStateProvider

Aspect Detail
Responsibility Manage form data, sections, and navigation
Dependencies None
State currentSection, formData, sections
Methods nextSection(), previousSection(), updateField(), clearForm()
text
Interface:

- nextSection() → void
- previousSection() → void
- updateField(sectionId, fieldId, value) → void
- clearForm() → void
- getCurrentSectionData() → Map<String, dynamic>
- getAllFormData() → Map<String, dynamic>
  Component: OfflineStorageProvider

Aspect Detail
Responsibility Manage offline submission queue and sync
Dependencies SharedPreferences, ApiClient, ConnectivityService
State offlineCount, pendingSubmissions, isSyncing
Methods addSubmission(), syncAll(), clearQueue(), getQueueSize()
text
Interface:

- addSubmission(formData) → Future<void>
- syncAll() → Future<SyncResult>
- clearQueue() → Future<void>
- getPendingCount() → int
- getPendingSubmissions() → List<Submission>

* \_saveToStorage() → Future<void>
* \_loadFromStorage() → Future<void>
* \_removeFromStorage(id) → Future<void>
  Component: ApiClient

Aspect Detail
Responsibility HTTP communication with API Gateway
Dependencies http package, AuthProvider
State baseUrl, headers
Methods login(), submitForm(), get()
text
Interface:

- login(username, password, formCode) → Future<AuthResponse>
- submitForm(formData, formCode) → Future<SubmitResponse>
- get(endpoint) → Future<Response>

* \_handleResponse(response) → dynamic
* \_handleError(error) → Exception
* \_getAuthHeaders() → Map<String, String>
  Component: QRScannerService

Aspect Detail
Responsibility Camera access and QR code decoding
Dependencies mobile_scanner package, Camera API
State isScanning, hasPermission
Methods scanQRCode(), checkPermission(), requestPermission()
text
Interface:

- scanQRCode() → Future<String?>
- checkPermission() → Future<bool>
- requestPermission() → Future<bool>
- stopScanning() → void

* \_onQRDetected(barcode) → void
* \_handleCameraError(error) → void
  Component: ConnectivityService

Aspect Detail
Responsibility Monitor network connectivity status
Dependencies connectivity_plus package
State isOnline, connectionType
Methods checkConnectivity(), onConnectivityChanged()
text
Interface:

- checkConnectivity() → Future<bool>
- getConnectionType() → ConnectionType
- onConnectivityChanged() → Stream<bool>
  4.2 API Gateway - Component Breakdown
  4.2.1 Component Diagram (C4 Level 2)
  text
  ┌─────────────────────────────────────────────────────────────────┐
  │ API Gateway (FastAPI) │
  │ │
  │ ┌─────────────────────────────────────────────────────────────┐│
  │ │ Route Layer ││
  │ │ ││
  │ │ ┌──────────────────┐ ┌──────────────────┐ ││
  │ │ │ Auth Routes │ │ Form Routes │ ││
  │ │ │ - POST /login │ │ - POST /submit │ ││
  │ │ │ - POST /logout │ │ - GET /status │ ││
  │ │ └──────────────────┘ └──────────────────┘ ││
  │ └─────────────────────────────────────────────────────────────┘│
  │ │ │
  │ ┌─────────────────────────────────────────────────────────────┐│
  │ │ Middleware Layer ││
  │ │ ││
  │ │ ┌──────────┐ ┌──────────┐ ┌───────────┐ ┌──────────┐ ││
  │ │ │ CORS │ │ JWT │ │ Rate │ │ Error │ ││
  │ │ │ Handler │ │ Auth │ │ Limiter │ │ Handler │ ││
  │ │ └──────────┘ └──────────┘ └───────────┘ └──────────┘ ││
  │ └─────────────────────────────────────────────────────────────┘│
  │ │ │
  │ ┌─────────────────────────────────────────────────────────────┐│
  │ │ Service Layer ││
  │ │ ││
  │ │ ┌──────────┐ ┌──────────┐ ┌───────────┐ ││
  │ │ │ Auth │ │ Form │ │ Logger │ ││
  │ │ │ Service │ │ Proxy │ │ Service │ ││
  │ │ └──────────┘ └──────────┘ └───────────┘ ││
  │ └─────────────────────────────────────────────────────────────┘│
  │ │ │
  │ ┌─────────────────────────────────────────────────────────────┐│
  │ │ Infrastructure ││
  │ │ ││
  │ │ ┌──────────┐ ┌──────────┐ ┌───────────┐ ││
  │ │ │ User │ │ HTTP │ │ JWT │ ││
  │ │ │ Store │ │ Client │ │ Library │ ││
  │ │ └──────────┘ └──────────┘ └───────────┘ ││
  │ └─────────────────────────────────────────────────────────────┘│
  │ │
  └───────────────────────────────────────────────────────────────────┘
  4.2.2 Component Specifications
  Component: Auth Service

Aspect Detail
Responsibility Handle user authentication and JWT management
Technology PyJWT, Pydantic models
Input LoginRequest {username, password, form_code}
Output TokenResponse {token, username, form_url}
Errors 401 Unauthorized, 400 Bad Request
text
Class Structure:
class AuthService: + authenticate(username, password) → User | None + generate_token(username) → str + verify_token(token) → dict + get_user(username) → User | None

class UserStore: + validate(username, password) → bool + get_user(username) → User

class User: - username: str - password_hash: str - role: str
Component: Form Proxy Service

Aspect Detail
Responsibility Proxy form submissions to Google Forms
Technology httpx async client
Input FormSubmission {form_data, form_code}
Output SubmitResponse {status, message, submission_id}
Errors 502 Bad Gateway, 503 Service Unavailable
text
Class Structure:
class FormProxyService: + submit_form(form_data, form_code) → SubmitResponse + validate_form_code(form_code) → bool - \_transform_to_google_format(form_data) → dict - \_send_to_google_forms(data, url) → Response - \_handle_google_response(response) → SubmitResponse

class GoogleFormsClient: + post_form(url, data) → Response + check_form_availability(url) → bool
Component: Rate Limiter

Aspect Detail
Responsibility Limit API requests per user
Technology In-memory counter with time windows
Limits 50 requests/minute per user
Burst 10 requests/second
text
Class Structure:
class RateLimiter: + check_rate_limit(user_id) → bool + get_remaining_requests(user_id) → int - \_cleanup_old_entries() → void - \_get_window_key() → str

class RateLimitExceeded(Exception): - user_id: str - retry_after: int
Component: Middleware Components

Component Technology Responsibility
CORSMiddleware FastAPI built-in Handle cross-origin requests
JWTAuthMiddleware Custom middleware Validate JWT on protected routes
ErrorHandler FastAPI exception handlers Global error handling and formatting
RequestLogger Custom middleware Log all requests with timing
text
Middleware Chain:
Request → CORS → Rate Limiter → JWT Auth → Route Handler → Response
↓
Response ← Error Handler ← Request Logger ← ← ← ← ← ← ← ← ←
4.3 Component Interaction Matrix
AuthProvider FormState OfflineStorage ApiClient QRScanner Connectivity
LoginScreen ✓ - - - - -
FormScreen ✓ ✓ ✓ ✓ ✓ ✓
QRScannerModal - ✓ - - ✓ -
OfflineDialog - - ✓ ✓ - ✓
AppBar ✓ - ✓ - - - 5. Data Architecture
5.1 Data Models
5.1.1 User Model
dart
// Flutter/Dart
class User {
final String username;
final String name;
final String role;
final String? token;
final DateTime? tokenExpiry;
}
python

# Python/Pydantic

class User(BaseModel):
username: str
name: str
role: str
password_hash: Optional[str] = None # Never exposed to frontend
5.1.2 Form Data Model
dart
// Flutter/Dart
class FormData {
String formCode;
Map<String, Map<String, dynamic>> sections;
DateTime createdAt;
}

class FormField {
String entryId;
String label;
FieldType type; // text, date, time, selection, qr_scan
dynamic value;
List<String>? options;
bool isQRScannable;
}

enum FieldType {
shortAnswer,
date,
time,
selection,
qrScan
}
python

# Python/Pydantic

class FormSubmission(BaseModel):
form_data: Dict[str, str]
form_code: str

    @validator('form_code')
    def validate_google_forms_url(cls, v):
        if not v.startswith('https://docs.google.com/forms/'):
            raise ValueError('Invalid Google Forms URL')
        return v

5.1.3 Offline Submission Model
dart
// Flutter/Dart
class OfflineSubmission {
final String id;
final String formCode;
final Map<String, dynamic> formData;
final DateTime timestamp;
int retryCount;
SubmissionStatus status;

Map<String, dynamic> toJson() => {
'id': id,
'form_code': formCode,
'form_data': formData,
'timestamp': timestamp.toIso8601String(),
'retry_count': retryCount,
'status': status.toString(),
};

factory OfflineSubmission.fromJson(Map<String, dynamic> json) {
return OfflineSubmission(
id: json['id'],
formCode: json['form_code'],
formData: json['form_data'],
timestamp: DateTime.parse(json['timestamp']),
retryCount: json['retry_count'] ?? 0,
status: SubmissionStatus.values.firstWhere(
(e) => e.toString() == json['status'],
orElse: () => SubmissionStatus.pending,
),
);
}
}

enum SubmissionStatus {
pending,
syncing,
synced,
failed
}

5.1.4 API Models
python

# Request Models

class LoginRequest(BaseModel):
username: str = Field(..., min_length=1)
password: str = Field(..., min_length=1)
form_code: str = Field(..., min_length=1)

# Response Models

class TokenResponse(BaseModel):
status: str = "success"
data: TokenData

class TokenData(BaseModel):
token: str
username: str
form_url: str
expires_in: int = 86400

class SubmitResponse(BaseModel):
status: str = "success"
data: SubmitData

class SubmitData(BaseModel):
message: str
timestamp: str
submission_id: str

class ErrorResponse(BaseModel):
status: str = "error"
error: ErrorDetail

class ErrorDetail(BaseModel):
code: str
message: str
details: Optional[List[FieldError]] = None
5.2 Data Storage Design
5.2.1 Browser LocalStorage Schema
text
Storage Keys:
├── auth_token : String (JWT token)
├── auth_username : String
├── auth_expiry : String (ISO 8601 datetime)
├── form_code : String (Google Forms URL)
├── pending_submissions : JSON String (Array of OfflineSubmission)
└── app_preferences : JSON String (App settings)

pending_submissions Structure:
[
{
"id": "uuid-v4",
"form_code": "https://docs.google.com/forms/...",
"form_data": {
"entry.1234567890": "value1",
"entry.0987654321": "value2"
},
"timestamp": "2026-04-30T10:30:00+07:00",
"retry_count": 0,
"status": "pending"
}
]
5.2.2 In-Memory User Store (API Gateway)
python

# Simple in-memory dictionary

USERS = {
"jaja": {
"username": "jaja",
"password_hash": "hashed_jakarta", # In production: bcrypt hash
"name": "Jaja Surveyor",
"role": "surveyor",
"created_at": "2026-04-01T00:00:00Z"
}
}
5.2.3 Data Flow for Offline Storage
text
Submission Attempt
↓
Is Online? → Yes → Send to API → Success? → Yes → Done
↓ ↓ ↓
No No No
↓ ↓ ↓
└──────────────┴──────────→ Store in localStorage
↓
Update badge count
↓
Show notification
5.3 Data Transformation
Google Forms Format Transformation
text
Frontend Form Data:
{
"section1": {
"date_field": "2026-04-30",
"time_field": "14:30"
}
}

↓ Transform ↓

Google Forms Format:
{
"entry.1234567890": "2026-04-30",
"entry.0987654321": "14:30"
}
Transformation Logic:

python

# API Gateway transformation

def transform_to_google_format(form_data: Dict[str, Any]) -> Dict[str, str]:
"""
Transform nested form data to flat Google Forms format
"""
google_format = {}

    for section_key, section_data in form_data.items():
        for field_key, field_value in section_data.items():
            # Map internal field IDs to Google Forms entry IDs
            entry_id = FIELD_ID_MAPPING.get(field_key)
            if entry_id:
                google_format[entry_id] = str(field_value)

    return google_format

5.4 Data Validation Rules
Field Type Validation Rule Implementation
Username Required, non-empty, min 1 char Frontend + Backend
Password Required, non-empty, min 1 char Backend only
Form Code Required, starts with Google Forms URL Frontend + Backend
Date Valid date format (YYYY-MM-DD) Frontend widget constraint
Time Valid time format (HH:MM) Frontend widget constraint
Selection Must be one of the provided options Frontend widget constraint
QR Scanned Required if field is [Scan QR] Frontend button constraint 6. Security Architecture
6.1 Security Layers
text
┌─────────────────────────────────────────────────────────────┐
│ Security Layers │
│ │
│ Layer 1: Network Security │
│ ┌─────────────────────────────────────────────────────────┐ │
│ │ - HTTPS (TLS 1.3) for all communications │ │
│ │ - HSTS headers │ │
│ │ - Certificate validation │ │
│ └─────────────────────────────────────────────────────────┘ │
│ │
│ Layer 2: Application Security │
│ ┌─────────────────────────────────────────────────────────┐ │
│ │ - JWT token authentication │ │
│ │ - CORS configuration │ │
│ │ - Rate limiting │ │
│ │ - Input validation & sanitization │ │
│ │ - Content Security Policy │ │
│ └─────────────────────────────────────────────────────────┘ │
│ │
│ Layer 3: Data Security │
│ ┌─────────────────────────────────────────────────────────┐ │
│ │ - Passwords never stored in frontend │ │
│ │ - Tokens stored in secure storage │ │
│ │ - No sensitive data in localStorage │ │
│ │ - Form data transmitted only over HTTPS │ │
│ └─────────────────────────────────────────────────────────┘ │
│ │
└─────────────────────────────────────────────────────────────┘
6.2 Authentication Flow
text
┌──────────┐ ┌──────────────┐
│ Client │ │ API Gateway │
└────┬─────┘ └──────┬───────┘
│ │
│ POST /auth/login │
│ {username, password} │
│────────────────────────────>│
│ │
│ │ Validate credentials
│ │ against UserStore
│ │
│ │ Generate JWT:
│ │ {
│ │ sub: username,
│ │ exp: now + 24h,
│ │ iat: now
│ │ }
│ │
│ 200 OK │
│ {token: "eyJ..."} │
│<────────────────────────────│
│ │
│ Store token securely │
│ │
│ Subsequent requests: │
│ Authorization: Bearer eyJ..│
│────────────────────────────>│
│ │
│ │ Verify JWT signature
│ │ Check expiry
│ │ Extract user info
│ │
│ Protected resource │
│<────────────────────────────│
6.3 JWT Token Specification
json
{
"header": {
"alg": "HS256",
"typ": "JWT"
},
"payload": {
"sub": "jaja",
"role": "surveyor",
"iat": 1714389600,
"exp": 1714476000,
"jti": "unique-token-id"
},
"signature": "HMACSHA256(
base64UrlEncode(header) + '.' +
base64UrlEncode(payload),
secret
)"
}
Token Configuration:

python
JWT_CONFIG = {
"algorithm": "HS256",
"secret_key": "gform-runtime-secret-key-2024", # Move to env var in production
"expiry_hours": 24,
"issuer": "gform-runtime-api",
"audience": "gform-runtime-web"
}
6.4 Security Measures
6.4.1 Frontend Security
Measure Implementation Purpose
Token Storage flutter_secure_storage Encrypted storage for JWT
XSS Prevention Flutter auto-escaping Prevent script injection
Input Sanitization Flutter form validation Clean user input
No Password Storage Session-only variables Prevent credential theft
HTTPS Only Browser enforcement Encrypt all data in transit
CSP Headers Web configuration Prevent unauthorized scripts
6.4.2 Backend Security
Measure Implementation Purpose
JWT Validation Every protected route Verify request authenticity
Rate Limiting 50 req/min per user Prevent brute force attacks
CORS Policy Whitelist allowed origins Prevent unauthorized domains
Input Validation Pydantic models Validate all request data
Error Handling Sanitized error messages Don't leak system info
Password Hashing bcrypt (production) Secure password storage
Request Logging Structured logs Audit trail
6.4.3 Data Protection
Data Type Storage Location Protection Method
JWT Token Browser secure storage Encrypted at rest
Form Data (in transit) Network TLS 1.3 encryption
Form Data (offline) localStorage No sensitive PII in MVP
User Credentials Never stored in frontend Memory-only during login
Password (server) In-memory dictionary Will use bcrypt in production
Session Data Browser memory Cleared on logout/close
6.5 Threat Model
Threat Likelihood Impact Mitigation
JWT Token Theft Low High HTTPS only, short expiry, secure storage
Man-in-the-Middle Low High HTTPS/TLS 1.3 enforcement
XSS Attack Medium Medium Flutter auto-escaping, CSP headers
Brute Force Login Medium Medium Rate limiting, account lockout (future)
CSRF Attack Low Medium Token-based auth, same-origin policy
Offline Data Access Low Low No sensitive PII in localStorage
API Abuse Medium Low Rate limiting, request validation
Dependency Vulnerabilities Medium Medium Regular updates, dependabot alerts 7. Deployment Architecture
7.1 Deployment Diagram
text
┌─────────────────────────────────────────────────────────────────────┐
│ INTERNET │
│ │
│ ┌──────────────────┐ ┌──────────────────┐ │
│ │ CDN / Static │ │ Container │ │
│ │ Hosting │ │ Platform │ │
│ │ │ │ │ │
│ │ ┌─────────────┐ │ │ ┌─────────────┐ │ │
│ │ │ Flutter Web │ │ │ │ FastAPI │ │ │
│ │ │ Build │ │ │ │ Container │ │ │
│ │ │ │ │ │ │ │ │ │
│ │ │ - index.html│ │ │ │ - app/ │ │ │
│ │ │ - main.dart │ │ │ │ - uvicorn │ │ │
│ │ │ .js │ │ │ │ - port 8000 │ │ │
│ │ │ - assets/ │ │ │ └─────────────┘ │ │
│ │ └─────────────┘ │ └──────────────────┘ │
│ │ │ │ │
│ │ Firebase Hosting │ │ │
│ │ or Netlify │ Render / Railway / VPS │
│ └───────────────────┘ │ │
│ │ │
└──────────────────────────────────────────┼────────────────────────────┘
│
▼
┌─────────────────────┐
│ Google Forms API │
│ (External) │
└─────────────────────┘
7.2 Infrastructure Components
7.2.1 Frontend Hosting Options
Option Pros Cons Recommendation
Firebase Hosting Free tier, CDN, SSL, easy deploy Google dependency Primary
Netlify Free tier, CDN, SSL, git integration Build limits on free Alternative
GitHub Pages Free, git integration No server-side logic Fallback
Vercel Free tier, CDN, SSL Limited bandwidth Consideration
Deployment Configuration (Firebase):

json
{
"hosting": {
"public": "build/web",
"ignore": [
"firebase.json",
"**/.*",
"**/node_modules/**"
],
"rewrites": [
{
"source": "**",
"destination": "/index.html"
}
],
"headers": [
{
"source": "\*_/_.@(js|css|svg|png|jpg|gif|ico|json)",
"headers": [
{
"key": "Cache-Control",
"value": "public, max-age=31536000, immutable"
}
]
}
]
}
}
7.2.2 Backend Hosting Options
Option Pros Cons Recommendation
Render Free tier, auto-deploy, HTTPS Cold starts on free Primary
Railway Simple deploy, generous free tier Newer platform Alternative
DigitalOcean Droplet Full control, $6/month Requires management Production
Heroku Established, easy deploy No free tier now Legacy
Deployment Configuration (Render):

yaml

# render.yaml

services:

- type: web
  name: gform-api-gateway
  env: python
  buildCommand: pip install -r requirements.txt
  startCommand: uvicorn app.main:app --host 0.0.0.0 --port $PORT
  envVars: - key: SECRET_KEY
  generateValue: true - key: PYTHON_VERSION
  value: 3.11.0
  7.2.3 Docker Configuration
  dockerfile

# Dockerfile for API Gateway

FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
7.3 Environment Configuration
python

# config.py - Environment-based configuration

from pydantic_settings import BaseSettings

class Settings(BaseSettings):
app_name: str = "GForm Runtime API"
version: str = "1.0.0"
debug: bool = False

    # Security
    secret_key: str
    jwt_expiry_hours: int = 24
    allowed_origins: list[str] = ["*"]  # Restrict in production

    # Rate Limiting
    rate_limit_per_minute: int = 50
    rate_limit_burst: int = 10

    # Google Forms
    google_forms_base_url: str = "https://docs.google.com/forms"
    request_timeout_seconds: int = 10

    class Config:
        env_file = ".env"

settings = Settings()
7.4 CI/CD Pipeline
text
┌────────────────────────────────────────────────────────────────┐
│ CI/CD Pipeline │
│ │
│ GitHub Repository │
│ │ │
│ ▼ │
│ ┌─────────────┐ │
│ │ Lint & │ ← Flutter analyze, ESLint, pytest │
│ │ Format │ │
│ └──────┬──────┘ │
│ │ │
│ ▼ │
│ ┌─────────────┐ │
│ │ Test │ ← Flutter test, pytest, widget tests │
│ └──────┬──────┘ │
│ │ │
│ ▼ │
│ ┌─────────────┐ │
│ │ Build │ ← flutter build web, docker build │
│ └──────┬──────┘ │
│ │ │
│ ├────────────────────┬────────────────────┐ │
│ ▼ ▼ ▼ │
│ ┌──────────┐ ┌──────────┐ ┌──────────┐ │
│ │ Firebase │ │ Render │ │ VPS │ │
│ │ Hosting │ │ (Staging)│ │ (Prod) │ │
│ └──────────┘ └──────────┘ └──────────┘ │
│ │
└────────────────────────────────────────────────────────────────┘
GitHub Actions Workflow:

yaml
name: CI/CD Pipeline

on:
push:
branches: [main]
pull_request:
branches: [main]

jobs:
test-frontend:
runs-on: ubuntu-latest
steps: - uses: actions/checkout@v3 - uses: subosito/flutter-action@v2 - run: flutter pub get - run: flutter analyze - run: flutter test

test-backend:
runs-on: ubuntu-latest
steps: - uses: actions/checkout@v3 - uses: actions/setup-python@v4 - run: pip install -r requirements.txt - run: pytest

build-and-deploy:
needs: [test-frontend, test-backend]
if: github.ref == 'refs/heads/main'
runs-on: ubuntu-latest
steps: - uses: actions/checkout@v3 - run: flutter build web --release - uses: FirebaseExtended/action-hosting-deploy@v0
with:
repoToken: '${{ secrets.GITHUB_TOKEN }}'
          firebaseServiceAccount: '${{ secrets.FIREBASE_SERVICE_ACCOUNT }}'
channelId: live 8. Technology Stack Details
8.1 Frontend Stack
Layer Technology Version Purpose
Framework Flutter 3.16+ Cross-platform UI framework
Language Dart 3.2+ Programming language
State Management Provider 6.1.0 Reactive state management
HTTP Client http 1.1.0 HTTP communication
QR Scanner mobile_scanner 3.5.0 Camera-based QR/barcode scanning
Local Storage shared_preferences 2.2.2 Key-value storage for web
Secure Storage flutter_secure_storage 9.0.0 Encrypted token storage
Connectivity connectivity_plus 5.0.2 Network status detection
Date Formatting intl 0.18.1 Internationalization and formatting
Build Target Web (HTML/CanvasKit) - Browser-based deployment
Dependency Management:

yaml

# pubspec.yaml excerpt

dependencies:
flutter:
sdk: flutter
provider: ^6.1.0
http: ^1.1.0
mobile_scanner: ^3.5.0
shared_preferences: ^2.2.2
flutter_secure_storage: ^9.0.0
connectivity_plus: ^5.0.2
intl: ^0.18.1
8.2 Backend Stack
Layer Technology Version Purpose
Framework FastAPI 0.104+ REST API framework
Language Python 3.11+ Programming language
ASGI Server Uvicorn 0.24+ ASGI web server
Authentication python-jose 3.3.0 JWT encoding/decoding
Validation Pydantic 2.5+ Data validation and serialization
HTTP Client httpx 0.25+ Async HTTP client
Password Hashing bcrypt 4.1+ Password hashing (production)
Middleware starlette Built-in CORS, middleware support
Testing pytest 7.4+ Testing framework
Dependency Management:

text

# requirements.txt

fastapi==0.104.1
uvicorn[standard]==0.24.0
pydantic==2.5.0
python-jose[cryptography]==3.3.0
httpx==0.25.1
python-multipart==0.0.6
bcrypt==4.1.1
pytest==7.4.3
8.3 Development Tools
Tool Purpose Configuration
VS Code / Android Studio IDE Flutter/Dart extensions
Flutter DevTools Debugging & performance Built-in Flutter tools
Postman / Insomnia API testing REST client
Git Version control GitHub repository
Docker Containerization Dockerfile for backend
Firebase CLI Frontend deployment Hosting deployment
Lighthouse Performance testing Chrome DevTools
8.4 Technology Decisions Rationale
Why Flutter Web?
Single codebase: No need to maintain separate web and mobile code

Rich widget library: Material Design 3 with excellent mobile widgets

Performance: Compiles to JavaScript with CanvasKit renderer

Hot reload: Fast development iteration

No native SDK: Meets requirement to avoid 20GB+ Android/iOS SDKs

Why FastAPI?
Async support: Better concurrency for proxy requests

Auto-documentation: Swagger/OpenAPI docs auto-generated

Pydantic validation: Type-safe request/response handling

Performance: On par with Node.js/Go for API services

Python ecosystem: Quick development for MVP

Why Provider (not BLoC/Riverpod)?
Simplicity: Low learning curve, suitable for MVP

Lightweight: Minimal boilerplate

Flutter-recommended: Official state management approach

Sufficient: MVP complexity doesn't need advanced patterns

Why SharedPreferences for Storage?
Web-compatible: Works with localStorage API

Simple API: Key-value storage is straightforward

Persistent: Survives page refreshes

Sufficient: MVP data size fits within localStorage limits

9. Cross-Cutting Concerns
   9.1 Error Handling Strategy
   Frontend Error Handling
   text
   ┌──────────────────────────────────────────────┐
   │ Error Handling Architecture │
   │ │
   │ Widget Layer │
   │ ┌──────────────────────────────────────┐ │
   │ │ - Try-catch in async operations │ │
   │ │ - ErrorBuilder widgets │ │
   │ │ - SnackBars for user feedback │ │
   │ └──────────────┬───────────────────────┘ │
   │ │ │
   │ Service Layer │
   │ ┌──────────────────────────────────────┐ │
   │ │ - ApiException classes │ │
   │ │ - NetworkException handling │ │
   │ │ - Fallback to offline mode │ │
   │ └──────────────┬───────────────────────┘ │
   │ │ │
   │ Provider Layer │
   │ ┌──────────────────────────────────────┐ │
   │ │ - Try-catch in provider methods │ │
   │ │ - Error state management │ │
   │ │ - Retry logic │ │
   │ └──────────────────────────────────────┘ │
   │ │
   └──────────────────────────────────────────────┘
   Custom Exception Classes:

dart
class AppException implements Exception {
final String message;
final String code;
final dynamic details;

AppException(this.message, {this.code = 'UNKNOWN', this.details});
}

class NetworkException extends AppException {
NetworkException([String message = 'Network error'])
: super(message, code: 'NETWORK_ERROR');
}

class AuthException extends AppException {
AuthException([String message = 'Authentication failed'])
: super(message, code: 'AUTH_ERROR');
}

class OfflineSubmissionException extends AppException {
OfflineSubmissionException([String message = 'Saved for offline sync'])
: super(message, code: 'OFFLINE_SAVED');
}
Backend Error Handling
python

# Global exception handlers

@app.exception_handler(HTTPException)
async def http_exception_handler(request, exc):
return JSONResponse(
status_code=exc.status_code,
content={
"status": "error",
"error": {
"code": "HTTP_ERROR",
"message": exc.detail
}
}
)

@app.exception_handler(Exception)
async def general_exception_handler(request, exc): # Log the full error for debugging
logger.error(f"Unhandled exception: {exc}", exc_info=True)

    # Return sanitized error to client
    return JSONResponse(
        status_code=500,
        content={
            "status": "error",
            "error": {
                "code": "INTERNAL_ERROR",
                "message": "An unexpected error occurred"
            }
        }
    )

9.2 Logging Strategy
Logging Levels
Level Frontend (Dart) Backend (Python) Usage
DEBUG debugPrint() logger.debug() Development debugging
INFO N/A logger.info() Normal operations
WARNING N/A logger.warning() Potential issues
ERROR print() / Error tracking logger.error() Errors requiring attention
CRITICAL N/A logger.critical() System failures
Backend Logging Configuration
python
import logging
from logging.handlers import RotatingFileHandler

# Configure logging

logging.basicConfig(
level=logging.INFO,
format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
handlers=[
RotatingFileHandler('app.log', maxBytes=10485760, backupCount=5),
logging.StreamHandler()
]
)

logger = logging.getLogger(**name**)

# Log middleware

@app.middleware("http")
async def log_requests(request: Request, call_next):
start_time = time.time()

    response = await call_next(request)

    duration = time.time() - start_time
    logger.info(
        f"Method: {request.method} Path: {request.url.path} "
        f"Status: {response.status_code} Duration: {duration:.3f}s"
    )

    return response

9.3 Performance Optimization
Frontend Optimization
Technique Implementation Impact
Code Splitting Lazy loading of QR scanner Reduces initial bundle size
Widget Const Use const constructors Prevents unnecessary rebuilds
ListView.builder Virtual scrolling for lists Efficient memory usage
Image Optimization Compressed assets, lazy loading Faster page load
Provider Select Selective rebuilds Reduces widget rebuilds
Web Workers Offload heavy computations Non-blocking UI
dart
// Example: Lazy loading QR scanner
class FormScreen extends StatelessWidget {
@override
Widget build(BuildContext context) {
return Column(
children: [
// ... other widgets
if (showQRScanner)
FutureBuilder(
future: _loadQRScanner(),
builder: (context, snapshot) {
if (snapshot.connectionState == ConnectionState.done) {
return QRScannerModal();
}
return CircularProgressIndicator();
},
),
],
);
}

Future<void> \_loadQRScanner() async {
// Dynamic import or lazy widget creation
}
}
Backend Optimization
Technique Implementation Impact
Async I/O httpx async client Non-blocking proxy requests
Connection Pooling httpx connection pool Reuse connections
Response Caching Cache form status Reduce external calls
Request Timeout 10-second timeout Prevent hanging requests
GZip Compression FastAPI middleware Reduce response size
python

# httpx async client with connection pooling

import httpx

class GoogleFormsClient:
def **init**(self):
self.client = httpx.AsyncClient(
timeout=10.0,
limits=httpx.Limits(
max_keepalive_connections=5,
max_connections=10
)
)

    async def submit_form(self, url: str, data: dict) -> httpx.Response:
        return await self.client.post(url, data=data)

    async def close(self):
        await self.client.aclose()

9.4 Internationalization (i18n) - Future
dart
// Future i18n structure
class AppLocalizations {
final Locale locale;

AppLocalizations(this.locale);

static Map<String, Map<String, String>> \_localizedValues = {
'en': {
'login_title': 'GForm Surveyor',
'login_subtitle': 'Sign in to continue',
'username_label': 'Username',
'password_label': 'Password',
'form_code_label': 'Target Form Code',
// ...
},
'id': {
'login_title': 'GForm Surveyor',
'login_subtitle': 'Masuk untuk melanjutkan',
'username_label': 'Nama Pengguna',
'password_label': 'Kata Sandi',
'form_code_label': 'Kode Form Target',
// ...
},
};

String get loginTitle => \_localizedValues[locale.languageCode]?['login_title'] ?? '';
}
9.5 Accessibility (A11y)
dart
// Accessibility implementation
class AccessibleButton extends StatelessWidget {
final String label;
final VoidCallback onPressed;
final Widget icon;

@override
Widget build(BuildContext context) {
return Semantics(
label: label,
button: true,
child: ExcludeSemantics(
child: ElevatedButton(
onPressed: onPressed,
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
icon,
SizedBox(width: 8),
Text(label),
],
),
),
),
);
}
} 10. Architecture Decision Records (ADR)
ADR-001: Use Flutter Web for Frontend
Status: Accepted

Context: Need to build a mobile-friendly web application without including Android/iOS SDKs to avoid 20GB+ size requirement.

Decision: Use Flutter Web instead of React, Vue, or native HTML/CSS/JS.

Rationale:

Single codebase for web deployment

Rich Material Design widgets optimized for mobile

No native SDK requirement

Team expertise in Dart/Flutter

Hot reload for fast development

Consequences:

✅ Meets requirement to exclude native SDKs

✅ Mobile-optimized UI out of the box

❌ Larger bundle size compared to vanilla JS

❌ Some web-specific APIs may require workarounds

ADR-002: Use FastAPI for Backend Gateway
Status: Accepted

Context: Need a lightweight API gateway to proxy requests to Google Forms and handle authentication.

Decision: Use FastAPI (Python) as the API gateway framework.

Rationale:

Async support for concurrent proxy requests

Automatic OpenAPI documentation

Pydantic for request validation

Python's simplicity for MVP development

Good performance for expected load

Consequences:

✅ Quick development with Python

✅ Auto-generated API documentation

✅ Built-in async support

❌ Slower than Go/Node.js for high concurrency (acceptable for MVP load)

❌ Requires Python hosting environment

ADR-003: Use Provider for State Management
Status: Accepted

Context: Need state management for Flutter application with authentication, form data, and offline storage.

Decision: Use Provider pattern instead of BLoC, Riverpod, or Redux.

Rationale:

Lower learning curve compared to BLoC

Sufficient for MVP complexity (3-4 state objects)

Official Flutter recommendation

Less boilerplate than BLoC

Consequences:

✅ Fast development

✅ Minimal boilerplate

✅ Easy to understand and maintain

❌ May become unwieldy with complex state (not expected in MVP)

❌ Less testable than BLoC (acceptable for MVP)

ADR-004: Use SharedPreferences for Offline Storage
Status: Accepted

Context: Need to store offline submissions in the browser.

Decision: Use SharedPreferences (wraps localStorage) instead of IndexedDB or SQLite.

Rationale:

Simple key-value API

Sufficient for expected data volume (<500 submissions)

Native Flutter web support

No additional dependencies

Consequences:

✅ Simple implementation

✅ Persistent across sessions

✅ Well-tested Flutter package

❌ Limited to 5-10MB (acceptable for JSON data)

❌ Synchronous API may block (acceptable for small data)

❌ No query capabilities (not needed for MVP)

ADR-005: JWT for Authentication
Status: Accepted

Context: Need stateless authentication for API requests.

Decision: Use JWT tokens with 24-hour expiry instead of session cookies or OAuth.

Rationale:

Stateless (no server-side session storage)

Self-contained user information

Standard format with wide library support

Suitable for SPA + API architecture

Consequences:

✅ No server-side session storage needed

✅ Works well with REST API and CORS

✅ Easy to implement and understand

❌ Cannot invalidate individual tokens (acceptable for MVP)

❌ Token size overhead in requests

❌ Requires secure storage on client

ADR-006: In-Memory User Store
Status: Accepted (with note for production)

Context: Need to store user credentials for authentication.

Decision: Use in-memory dictionary for MVP instead of a database.

Rationale:

Single user for MVP (jaja/jakarta)

Avoid database setup and maintenance

Fast development

Simple to implement

Consequences:

✅ Zero database dependencies

✅ Instant lookup

❌ Lost on server restart (acceptable for MVP)

❌ Not scalable (not required for MVP)

Note: Must migrate to database (PostgreSQL + bcrypt) for production

11. Quality Attributes
    11.1 Performance Scenarios
    Scenario Stimulus Response Measure
    Page Load User opens app on 4G Render login screen < 3 seconds
    Form Navigation User taps Next/Back Render next section < 300ms
    QR Detection User scans QR code Populate text field < 1 second
    Online Submit User submits form online Receive success response < 3 seconds
    Offline Store Submission fails Store in localStorage < 100ms
    Batch Sync Sync 100 pending items Complete all submissions < 60 seconds
    API Response GET /health Return status < 50ms
    11.2 Security Scenarios
    Scenario Stimulus Response Measure
    Unauthorized Access Request without token Return 401 100% of attempts
    Expired Token Request with expired JWT Return 401 with message 100% of attempts
    Invalid Credentials Wrong password attempt Return 401 error No info leak
    Rate Limiting 51 requests in 1 minute Return 429 Throttle excessive
    MITM Attack HTTP connection attempt Redirect to HTTPS HSTS enforced
    11.3 Availability Scenarios
    Scenario Stimulus Response Measure
    API Downtime Backend unavailable Frontend works offline 100% offline functionality
    Google Forms Down GF API returns 500 Store offline, queue sync 100% data preservation
    Browser Crash Tab closes during fill Data may be lost Mitigate with auto-save (future)
    Storage Full localStorage limit hit Warn user at 80% Prevent data loss
    11.4 Modifiability Scenarios
    Scenario Change Required Effort Impact
    Add New User Update in-memory dictionary 5 minutes Low
    Add Form Field Type Add widget + case in renderer 2 hours Medium
    Change Auth Provider Replace AuthProvider logic 1 day High
    Add New Language Add localization files 1 day Low
    Migrate to Database Add ORM, migration scripts 2 days High
    11.5 Testability
    Aspect Approach Coverage Target
    Unit Tests Provider logic, service methods 70%
    Widget Tests UI components in isolation All custom widgets
    Integration Tests Login → Form → Submit flow Critical paths
    API Tests Endpoint testing with pytest 100% endpoints
    Manual Testing Real device testing All target browsers
12. Appendices
    Appendix A: Directory Structure (Detailed)
    text
    gform-runtime-mvp/
    │
    ├── docs/
    │ ├── 01_prd.md
    │ ├── 04_sad.md ← This document
    │ ├── api-contract.yaml
    │ └── architecture-diagrams/
    │ ├── system-context.png
    │ ├── container-diagram.png
    │ ├── component-diagram.png
    │ └── sequence-diagrams/
    │
    ├── surveyor-web-app/
    │ ├── lib/
    │ │ ├── main.dart
    │ │ │
    │ │ ├── app.dart # App configuration
    │ │ ├── routes.dart # Route definitions
    │ │ │
    │ │ ├── core/
    │ │ │ ├── auth/
    │ │ │ │ ├── auth_provider.dart
    │ │ │ │ └── auth_service.dart
    │ │ │ ├── network/
    │ │ │ │ ├── api_client.dart
    │ │ │ │ ├── api_exceptions.dart
    │ │ │ │ ├── connectivity_provider.dart
    │ │ │ │ └── network_interceptor.dart
    │ │ │ └── storage/
    │ │ │ ├── offline_storage.dart
    │ │ │ └── secure_storage.dart
    │ │ │
    │ │ ├── features/
    │ │ │ ├── login/
    │ │ │ │ ├── login_screen.dart
    │ │ │ │ └── widgets/
    │ │ │ │ └── login_form.dart
    │ │ │ ├── form/
    │ │ │ │ ├── form_screen.dart
    │ │ │ │ ├── form_provider.dart
    │ │ │ │ └── widgets/
    │ │ │ │ ├── date_field.dart
    │ │ │ │ ├── time_field.dart
    │ │ │ │ ├── selection_widget.dart
    │ │ │ │ ├── short_answer_field.dart
    │ │ │ │ ├── qr_text_field.dart
    │ │ │ │ ├── form_navigation.dart
    │ │ │ │ └── form_progress.dart
    │ │ │ └── scanner/
    │ │ │ ├── qr_scanner_modal.dart
    │ │ │ └── qr_scanner_service.dart
    │ │ │
    │ │ └── shared/
    │ │ ├── widgets/
    │ │ │ ├── offline_badge.dart
    │ │ │ ├── offline_dialog.dart
    │ │ │ ├── loading_overlay.dart
    │ │ │ ├── error_dialog.dart
    │ │ │ └── app_bar_with_badge.dart
    │ │ ├── theme/
    │ │ │ ├── app_theme.dart
    │ │ │ ├── app_colors.dart
    │ │ │ ├── app_typography.dart
    │ │ │ └── app_spacing.dart
    │ │ └── utils/
    │  
    │ │ ├── validators.dart
    │ │ ├── formatters.dart
    │ │ └── constants.dart
    │ │
    │ ├── assets/
    │ │ ├── images/
    │ │ │ ├── logo.png
    │ │ │ └── logo.svg
    │ │ └── fonts/ # If custom fonts needed
    │ │
    │ ├── test/
    │ │ ├── unit/
    │ │ │ ├── auth_provider_test.dart
    │ │ │ ├── form_provider_test.dart
    │ │ │ └── offline_storage_test.dart
    │ │ ├── widget/
    │ │ │ ├── login_screen_test.dart
    │ │ │ ├── form_widgets_test.dart
    │ │ │ └── qr_scanner_test.dart
    │ │ └── integration/
    │ │ └── submission_flow_test.dart
    │ │
    │ ├── web/
    │ │ ├── index.html
    │ │ ├── manifest.json
    │ │ └── favicon.png
    │ │
    │ ├── pubspec.yaml
    │ ├── analysis_options.yaml
    │ └── README.md
    │
    ├── api-gateway/
    │ ├── app/
    │ │ ├── **init**.py
    │ │ ├── main.py # FastAPI application
    │ │ ├── config.py # Configuration settings
    │ │ │
    │ │ ├── auth/
    │ │ │ ├── **init**.py
    │ │ │ ├── router.py # Auth endpoints
    │ │ │ ├── models.py # Auth Pydantic models
    │ │ │ ├── service.py # Auth business logic
    │ │ │ └── user_store.py # In-memory user DB
    │ │ │
    │ │ ├── forms/
    │ │ │ ├── **init**.py
    │ │ │ ├── router.py # Form endpoints
    │ │ │ ├── models.py # Form Pydantic models
    │ │ │ ├── service.py # Form business logic
    │ │ │ └── proxy.py # Google Forms proxy
    │ │ │
    │ │ ├── middleware/
    │ │ │ ├── **init**.py
    │ │ │ ├── auth.py # JWT validation middleware
    │ │ │ ├── rate_limiter.py # Rate limiting
    │ │ │ ├── logging.py # Request logging
    │ │ │ └── error_handler.py # Global error handling
    │ │ │
    │ │ └── utils/
    │ │ ├── **init**.py
    │ │ ├── validators.py # Input validation
    │ │ └── helpers.py # Utility functions
    │ │
    │ ├── tests/
    │ │ ├── **init**.py
    │ │ ├── conftest.py # Test fixtures
    │ │ ├── test_auth.py
    │ │ ├── test_forms.py
    │ │ └── test_rate_limiter.py
    │ │
    │ ├── requirements.txt
    │ ├── Dockerfile
    │ ├── .env.example
    │ └── README.md
    │
    ├── .github/
    │ └── workflows/
    │ └── ci-cd.yml
    │
    ├── .gitignore
    ├── docker-compose.yml # Local development
    ├── README.md
    └── LICENSE
    Appendix B: Key Design Patterns
    Pattern Where Used Purpose
    Provider State management Reactive state for UI
    Repository Offline storage Abstract data source
    Proxy API Gateway → Google Forms Intermediary for external service
    Observer Connectivity provider Monitor network changes
    Strategy Form field rendering Different renderers per field type
    Singleton ApiClient, UserStore Single instance throughout app
    Factory Form widget creation Create appropriate widget by type
    Command Offline sync operations Encapsulate sync requests
    Interceptor HTTP client Add auth headers, handle errors
    Appendix C: API Contract Summary
    yaml

# Condensed API Contract

paths:
/auth/login:
post:
summary: User login
requestBody:
required: true
content:
application/json:
schema:
type: object
required: [username, password, form_code]
properties:
username:
type: string
password:
type: string
form_code:
type: string
responses:
'200':
description: Login successful
content:
application/json:
schema:
$ref: '#/components/schemas/TokenResponse'
'401':
$ref: '#/components/responses/Unauthorized'
'400':
$ref: '#/components/responses/BadRequest'

/forms/submit:
post:
summary: Submit form data
security: - bearerAuth: []
requestBody:
required: true
content:
application/json:
schema:
type: object
required: [form_data, form_code]
properties:
form_data:
type: object
form_code:
type: string
responses:
'200':
description: Submission successful
'502':
description: Google Forms error
'503':
description: Service unavailable (offline)

/health:
get:
summary: Health check
responses:
'200':
description: Service healthy
Appendix D: Version History
Version Date Author Changes
0.1 April 28, 2026 Architecture Team Initial SAD outline
0.5 April 29, 2026 Architecture Team Added detailed component specs
0.9 April 30, 2026 Architecture Team Added all sections, ADR, deployment
1.0 April 30, 2026 Architecture Team Final SAD approved for MVP
Sign-off
This Software Architecture Document has been reviewed and approved by:

Role Name Signature Date
Technical Lead \***\*\_\_\_\*\*** \***\*\_\_\_\*\*** \_**\_
Lead Developer \*\***\_**\*\*** \***\*\_\_\_\*\*** \_**\_
DevOps Engineer \*\***\_**\*\*** \***\*\_\_\_\*\*** \_**\_
Security Reviewer \*\***\_**\*\*** \***\*\_\_\_\*\*** \_**\_
Product Manager \*\***\_**\*\*** \***\*\_\_\_\*\*** \_\_\_\_
Document Status: ✅ Approved for MVP Development
Next Review: Post-MVP retrospective (v1.1 planning)

End of Software Architecture Document
GForm Runtime MVP v1.0
April 30, 2026

text

This comprehensive SAD covers all architectural aspects of the GForm Runtime MVP system, including detailed component specifications, data architecture, security measures, deployment strategies, and architecture decision records. It's designed to be immediately actionable for the development team.
