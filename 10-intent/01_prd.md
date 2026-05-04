# Product Requirements Document (PRD)

## GForm Runtime MVP v1.0

---

### Document Information

| Field                | Details                                                |
| -------------------- | ------------------------------------------------------ |
| **Document Version** | 1.0                                                    |
| **Date Created**     | April 30, 2026                                         |
| **Last Updated**     | April 30, 2026                                         |
| **Author**           | Product Team                                           |
| **Status**           | Draft                                                  |
| **Stakeholders**     | Development Team, Field Operations, Product Management |

---

## 1. Executive Summary

### 1.1 Product Vision

GForm Runtime MVP is an alternative frontend application for Google Forms designed specifically for field surveyors operating in remote areas with limited or unstable internet connectivity. The application provides enhanced features beyond standard Google Forms while maintaining full compatibility with Google Forms' backend infrastructure.

### 1.2 Problem Statement

Field surveyors face three critical challenges when using Google Forms directly:

1. **Authentication Dependency**: Google Forms relies on Google accounts, making it difficult to manage field personnel access independently
2. **Manual Data Entry**: No built-in capabilities for automated data capture through QR codes, leading to slow and error-prone manual entry
3. **Connectivity Requirements**: Google Forms requires stable internet connection for submission, causing data loss in remote areas

### 1.3 Solution Overview

GForm Runtime MVP provides a lightweight, mobile-friendly web application that:

- Implements independent user authentication separate from Google accounts
- Integrates QR code scanning for automated data entry
- Supports offline-first submission with local storage queuing
- Maintains full compatibility with Google Forms' submission protocol

### 1.4 Success Metrics

| Metric                                   | Target                 |
| ---------------------------------------- | ---------------------- |
| Form submission success rate             | ≥ 95%                  |
| Offline submission reliability           | 100% data preservation |
| QR scanning accuracy                     | ≥ 98%                  |
| Page load time (3G connection)           | < 3 seconds            |
| User login success rate                  | ≥ 99%                  |
| Mobile responsiveness score (Lighthouse) | ≥ 90                   |

---

## 2. Product Scope

### 2.1 In Scope

- ✅ User authentication with username/password
- ✅ Google Form URL configuration per session
- ✅ Multi-section form rendering with navigation
- ✅ Standard form widgets (text, date, time, dropdown, radio)
- ✅ QR code scanning integration for text fields
- ✅ Offline submission queuing with local storage
- ✅ Batch synchronization of offline submissions
- ✅ Professional, mobile-responsive UI/UX
- ✅ API Gateway for Google Forms proxy

### 2.2 Out of Scope (MVP)

- ❌ User registration/management interface
- ❌ Form builder/editor capabilities
- ❌ Advanced form validation rules
- ❌ Multi-language support
- ❌ Push notifications
- ❌ Analytics dashboard
- ❌ Android/iOS native SDK (web only)
- ❌ Real-time collaboration
- ❌ File upload widgets
- ❌ Complex conditional logic

### 2.3 Future Considerations

- Role-based access control
- Form template library
- GPS location tagging
- Photo capture widget
- Signature pad widget
- Data export functionality
- Admin dashboard
- Advanced reporting

---

## 3. User Personas

### 3.1 Primary Persona: Field Surveyor

**Name**: Budi Santoso  
**Role**: Agricultural Field Surveyor  
**Age**: 28 years old  
**Tech Literacy**: Moderate (comfortable with smartphones and basic apps)

**Goals**:

- Complete 20-30 field surveys daily
- Minimize data entry errors
- Work in areas with unstable internet
- Submit accurate data quickly

**Pain Points**:

- Current Google Forms requires constant internet
- Manual typing on mobile devices is slow
- Data loss occurs when connection drops
- QR codes on equipment can't be easily integrated

**Scenarios**:

1. Budi arrives at a remote farm location at 7 AM. He opens the Surveyor Web App, enters his credentials, and loads the daily inspection form. Even though there's no cellular signal, the app loads from cache.

2. During inspection of agricultural equipment, Budi scans QR codes on machinery to auto-populate serial numbers and specifications, saving 3-4 minutes per entry.

3. At the end of the day, Budi has 15 completed surveys, 12 of which failed to submit due to poor connectivity. These are safely stored locally with a badge showing "Offline: 12". When he reaches an area with connectivity, he clicks "Submit Now" and all 12 are sent successfully.

---

## 4. Functional Requirements

### 4.1 Authentication Module

#### FR-AUTH-001: Login Screen

**Priority**: Critical  
**Description**: Users must authenticate with three pieces of data before accessing the form.

**Acceptance Criteria**:

- Login form contains three fields: Username, Password, Target Form Code
- Form Code defaults to: `https://docs.google.com/forms/d/e/1FAIpQLSe6iGOEcCkVCWzr0NYZKY50t8TZNtP79UeTWRkAsTLqdhnbQw/formResponse`
- Show loading state during authentication
- Display error message for invalid credentials
- Redirect to form page on successful login

**Validation Rules**:

- Username: Required, non-empty
- Password: Required, non-empty
- Form Code: Required, must be valid Google Forms URL

**Error States**:

- Invalid credentials: "Invalid username or password"
- Invalid URL: "Please enter a valid Google Form URL"
- Network error: "Unable to connect to server"

#### FR-AUTH-002: Credential Verification

**Priority**: Critical  
**Description**: System maintains an internal user list for authentication.

**Acceptance Criteria**:

- Default user credentials: username="jaja", password="jakarta"
- Authentication occurs through API Gateway
- JWT token issued on successful login (24-hour expiry)
- Offline fallback: Allow login with cached credentials if server unreachable

#### FR-AUTH-003: Session Management

**Priority**: High  
**Description**: Maintain user session with appropriate timeout.

**Acceptance Criteria**:

- Token stored securely in browser
- Automatic logout after 24 hours
- Manual logout option available
- Session persists across page refreshes

---

### 4.2 Form Rendering Module

#### FR-FORM-001: Multi-Section Navigation

**Priority**: Critical  
**Description**: Form supports multiple sections with navigation controls.

**Acceptance Criteria**:

- Section progress indicator (e.g., "Section 1 of 2")
- "Next" button to advance to next section
- "Back" button to return to previous section
- Data preserved when navigating between sections
- Visual indication of current section

#### FR-FORM-002: Date Widget

**Priority**: Critical  
**Description**: Native date picker for date fields.

**Acceptance Criteria**:

- Tap opens date picker dialog
- Supports day/month/year selection
- Displays selected date in readable format
- Mobile-optimized calendar view
- Clear button to remove selection

#### FR-FORM-003: Time Widget

**Priority**: Critical  
**Description**: Native time picker for time fields.

**Acceptance Criteria**:

- Tap opens time picker dialog
- Supports hour/minute selection (12h or 24h format)
- Displays selected time in readable format
- Mobile-optimized clock view
- Clear button to remove selection

#### FR-FORM-004: Selection Widget (Dropdown/Radio)

**Priority**: Critical  
**Description**: Support for single and multiple selection fields.

**Acceptance Criteria**:

- Dropdown for selection lists (more than 3 options)
- Radio buttons for small selection sets (2-3 options)
- Visual feedback on selection
- Support for default/placeholder text
- Option to clear selection

#### FR-FORM-005: Short Answer Widget

**Priority**: Critical  
**Description**: Text input for short answer questions.

**Acceptance Criteria**:

- Single-line text input field
- Placeholder text support
- No character limit validation (MVP)
- Read-only mode for QR-scannable fields

#### FR-FORM-006: Form Actions

**Priority**: Critical  
**Description**: Form-wide action buttons.

**Acceptance Criteria**:

- **Back Button**: Visible on all sections except first, navigates to previous section
- **Next Button**: Visible on all sections except last, navigates to next section
- **Submit Button**: Visible only on last section, triggers submission
- **Clear Form**: Visible on all sections, resets all form data with confirmation dialog

---

### 4.3 QR Code Scanning Module

#### FR-QR-001: QR Scanner Trigger

**Priority**: High  
**Description**: Specialized fields marked with "[Scan QR]" require QR scanning.

**Acceptance Criteria**:

- Fields marked with "[Scan QR]" display a "Scan QR" button
- Associated text field is set to read-only
- Button is visually distinct (icon + label)
- Scanner opens in modal/overlay

#### FR-QR-002: Camera Access

**Priority**: High  
**Description**: Access device camera for QR code scanning.

**Acceptance Criteria**:

- Request camera permission on first use
- Show permission denied message if access refused
- Display camera viewfinder in modal
- Support both front and rear cameras
- Proper error handling for camera failures

#### FR-QR-003: QR Code Processing

**Priority**: High  
**Description**: Decode QR codes and populate form fields.

**Acceptance Criteria**:

- Real-time QR code detection in viewfinder
- Auto-populate text field with decoded data
- Close scanner after successful scan
- Show success feedback (visual + haptic if available)
- Handle invalid/unreadable QR codes gracefully

**Error Handling**:

- QR code not detected after 30 seconds: Show timeout message
- Camera error: Show error message with retry option
- Invalid data format: Show warning, allow manual entry

---

### 4.4 Submission Module

#### FR-SUB-001: Online Submission

**Priority**: Critical  
**Description**: Submit form data to Google Forms when connected.

**Acceptance Criteria**:

- Form data serialized to Google Forms format
- Submission through API Gateway proxy
- Show loading indicator during submission
- Display success message on completion
- Clear form data after successful submission
- Return to form start state

**Submission Flow**:

1. Validate all required fields
2. Convert form data to key-value pairs
3. Send POST request to API Gateway
4. API Gateway forwards to Google Forms
5. Process response and show result

#### FR-SUB-002: Offline Submission Storage

**Priority**: Critical  
**Description**: Store failed submissions locally for later retry.

**Acceptance Criteria**:

- Detect submission failure (network error or server error)
- Store complete form data in browser's local storage
- Include timestamp with stored submission
- Increment offline counter
- Show notification with offline count badge

**Data Structure**:

```json
{
  "id": "unique-uuid",
  "form_code": "google-form-url",
  "form_data": {
    "entry.123456": "field_value_1",
    "entry.789012": "field_value_2"
  },
  "timestamp": "2026-04-30T10:30:00Z",
  "retry_count": 0,
  "status": "pending"
}
```

FR-AUTH-003: Session Management
Priority: High
Description: Maintain user session with appropriate timeout.

Acceptance Criteria:

Token stored securely in browser

Automatic logout after 24 hours

Manual logout option available in app bar

Session persists across page refreshes

Token validated on each API request

4.2 Form Rendering Module
FR-FORM-001: Multi-Section Navigation
Priority: Critical
Description: Form supports multiple sections with navigation controls.

Acceptance Criteria:

Section progress indicator (e.g., "Section 1 of 2")

Progress bar showing completion percentage

"Next" button to advance to next section

"Back" button to return to previous section

Data preserved when navigating between sections

Visual indication of current section (highlighted step)

Navigation Rules:

Section 1: Show [Next] button only

Section 2 (last): Show [Back] and [Submit] buttons

Form data persists when moving between sections

Cannot skip sections

FR-FORM-002: Date Widget
Priority: Critical
Description: Native date picker for date fields.

Acceptance Criteria:

Tap opens date picker dialog

Supports day/month/year selection

Displays selected date in readable format (DD/MM/YYYY)

Mobile-optimized calendar view

Clear button to remove selection

Date format consistent with locale

States:

Empty: "Select Date" placeholder

Selected: Shows formatted date with calendar icon

Error: Red border if validation fails (future feature)

FR-FORM-003: Time Widget
Priority: Critical
Description: Native time picker for time fields.

Acceptance Criteria:

Tap opens time picker dialog

Supports hour/minute selection (12h or 24h format based on locale)

Displays selected time in readable format (HH:MM)

Mobile-optimized clock view

Clear button to remove selection

AM/PM indicator for 12h format

States:

Empty: "Select Time" placeholder

Selected: Shows formatted time with clock icon

Error: Red border if validation fails (future feature)

FR-FORM-004: Selection Widget (Dropdown/Radio)
Priority: Critical
Description: Support for single and multiple selection fields.

Acceptance Criteria:

Dropdown for selection lists (more than 3 options)

Radio buttons for small selection sets (2-3 options)

Multiple choice questions use dropdown or radio based on option count

Visual feedback on selection (checkmark, color change)

Support for default/placeholder text ("Select an option")

Option to clear selection

Widget Selection Logic:

2-3 options: Radio buttons

4+ options: Dropdown menu

Dropdown shows scrollable list on mobile

Radio buttons arranged vertically with adequate spacing

FR-FORM-005: Short Answer Widget
Priority: Critical
Description: Text input for short answer questions.

Acceptance Criteria:

Single-line text input field

Placeholder text support ("Enter your answer")

No character limit validation (MVP)

Read-only mode for QR-scannable fields (marked with [Scan QR])

Clear button to remove text

Auto-focus on next field after QR scan

QR-Scannable Field Behavior:

Label includes "[Scan QR]" indicator

Text field is grayed out (read-only)

[Scan QR] button displayed next to field

After scanning, field populates and becomes editable

FR-FORM-006: Form Actions
Priority: Critical
Description: Form-wide action buttons with consistent behavior.

Acceptance Criteria:

Back Button:

Visible on all sections except first

Navigates to previous section

Preserves entered data

Gray/outlined style

Next Button:

Visible on all sections except last

Navigates to next section

Preserves entered data

Primary blue color

Submit Button:

Visible only on last section

Triggers submission process

Green color to indicate final action

Shows confirmation on success

Clear Form:

Visible on all sections

Shows confirmation dialog: "Clear all form data?"

Resets all fields to empty state

Returns to Section 1

Text button style

Button Layout:

Section 1: [Clear Form] [Next →]
Section 2: [Clear Form] [← Back] [Submit]

4.3 QR Code Scanning Module
FR-QR-001: QR Scanner Trigger
Priority: High
Description: Specialized fields marked with "[Scan QR]" require QR scanning.

Acceptance Criteria:

Fields with question label containing "[Scan QR]" display a scan button

Associated text field is set to read-only initially

Scan button is visually distinct (icon + label)

Scanner opens in fullscreen modal/overlay

Button only appears on QR-enabled fields

Visual Design:

text
┌─────────────────────────────────┐
│ Equipment Serial Number [Scan QR]│
│ ┌─────────────────────┐ ┌──────┐│
│ │ (grayed out field) │ │📷 Scan││
│ └─────────────────────┘ │ QR ││
│ └──────┘│
└─────────────────────────────────┘
FR-QR-002: Camera Access & Permissions
Priority: High
Description: Access device camera for QR code scanning.

Acceptance Criteria:

Request camera permission on first scan attempt

Show browser permission prompt with clear explanation

Display "Camera access denied" message if permission refused

Provide manual entry fallback if camera unavailable

Display camera viewfinder in fullscreen modal

Support rear camera by default

Close button (X) to exit scanner

Flashlight/torch toggle for low light conditions

Permission Flow:

User taps [Scan QR]

If first time: Browser shows camera permission prompt

If allowed: Camera opens

If denied: Show message with manual entry option

If previously denied: Show instructions to enable in browser settings

FR-QR-003: QR Code Processing
Priority: High
Description: Decode QR codes and populate form fields.

Acceptance Criteria:

Real-time QR code detection in viewfinder (no need to capture photo)

Visual indicator when QR code detected (green border/animation)

Auto-populate associated text field with decoded data

Close scanner automatically after successful scan

Show success feedback (checkmark animation)

Handle invalid/unreadable QR codes gracefully

Support various QR code formats (text, URL, numeric)

Scanner UI Elements:

text
┌─────────────────────────────────┐
│ [✕] │
│ │
│ ┌─────────────────────┐ │
│ │ │ │
│ │ Camera Preview │ │
│ │ │ │
│ │ [QR Code Area] │ │
│ │ │ │
│ └─────────────────────┘ │
│ │
│ Position QR code within frame │
│ │
│ [💡 Flashlight] │
└─────────────────────────────────┘
Error Handling:

QR code not detected after 30 seconds: Show timeout message with retry option

Camera initialization error: Show error with troubleshooting steps

Unreadable QR code: Show "QR code not recognized" message

Multiple QR codes detected: Scan the most prominent one

4.4 Submission Module
FR-SUB-001: Online Submission
Priority: Critical
Description: Submit form data to Google Forms when connected.

Acceptance Criteria:

Form data serialized to Google Forms format (entry.XXXXXXX keys)

Submission through API Gateway proxy

Show loading overlay during submission ("Submitting...")

Display success message on completion with checkmark

Clear form data after successful submission

Return to Section 1 for new entry

Show error message if submission fails

Submission Flow:

text

1. User clicks [Submit]
2. Validate all required fields (basic check: not empty)
3. Show loading state
4. Convert form data to Google Forms format
5. POST /forms/submit via API Gateway
6. API Gateway → Google Forms
7. If success:
   - Show "Submitted successfully" toast
   - Clear form data
   - Reset to Section 1
8. If failure (network error):
   - Store in offline queue
   - Show offline notification
     FR-SUB-002: Offline Submission Storage
     Priority: Critical
     Description: Store failed submissions locally for later retry.

Acceptance Criteria:

Detect submission failure automatically (network timeout, server error)

Store complete form data in browser's local storage (SharedPreferences)

Include metadata with stored submission (timestamp, retry count)

Increment offline counter immediately

Show notification with updated offline count badge

Maximum storage: 500 submissions (show warning at 400)

Data Structure:

json
{
"submissions": [
{
"id": "uuid-v4-format",
"form_code": "https://docs.google.com/forms/d/e/...",
"form_data": {
"entry.1234567890": "Field Value 1",
"entry.0987654321": "Field Value 2",
"entry.1122334455": "Field Value 3"
},
"section_data": {
"section1": { /* section 1 data */ },
"section2": { /* section 2 data */ }
},
"timestamp": "2026-04-30T10:30:00+07:00",
"retry_count": 0,
"status": "pending",
"user": "jaja"
}
]
}
FR-SUB-003: Offline Badge Display
Priority: High
Description: Visual indicator showing pending offline submissions.

Acceptance Criteria:

Badge appears in app bar (next to cloud icon)

Shows number: "10" if 10 pending submissions

Badge color: Red background with white text

Badge hidden when 0 pending submissions

Updates in real-time as submissions are added/removed

Clickable badge opens offline submissions dialog

Screen reader accessible: "10 offline submissions pending"

Visual States:

text
No pending: [☁️] (just cloud icon, no badge)
Has pending: [☁️ 🔴10] (cloud icon + red badge with count)
During sync: [☁️ 🔄 Syncing...] (syncing indicator)
FR-SUB-004: Offline Submissions Dialog
Priority: Medium
Description: Interface to view and manage offline submissions.

Acceptance Criteria:

Accessible by tapping offline badge

Shows list of pending submissions with timestamps

Each item shows: timestamp, form code, retry count

"Submit Now" button to trigger batch sync

"Delete All" button to clear queue (with confirmation)

"Submit Now" disabled during active sync

Progress indicator during sync (e.g., "Syncing 3 of 12...")

FR-SUB-005: Batch Synchronization
Priority: High
Description: Submit all pending offline data when connectivity returns.

Acceptance Criteria:

Automatic sync: Check connectivity on app launch and every 5 minutes

Manual sync: "Submit Now" button in offline dialog

Submits items sequentially (one by one) to avoid rate limiting

Shows progress: "Syncing 5 of 12..."

Remove successfully submitted items from queue immediately

Update offline count in real-time

Handle partial failures: Retain failed items, continue with next

Max retry count: 3 per submission

Show final summary: "10 synced, 2 failed"

Sync Algorithm:

text

1. Get pending submissions from local storage
2. For each submission:
   a. Check network connectivity
   b. POST to API Gateway
   c. If success (200): Remove from storage
   d. If failure (4xx/5xx): Increment retry_count
   e. If retry_count >= 3: Mark as "failed", keep but don't retry
   f. Update UI progress
3. Show final status to user
4. If failed items remain, show option to review/edit
   Edge Cases:

Connection lost mid-sync: Pause sync, retain remaining items

Server returns 400: Data format issue, mark as "error", show to user

Rapid clicks on "Submit Now": Disable button during sync

App closed during sync: Resume on next launch

Multiple tabs open: Coordinate via storage events

5. Non-Functional Requirements
   5.1 Performance Requirements
   Requirement Target Measurement
   Initial page load < 3 seconds on 4G Lighthouse performance score
   Time to Interactive < 2 seconds Web Vitals (FCP)
   Form section transition < 300ms Manual testing
   QR code detection < 1 second from camera open Manual testing
   Offline storage write < 100ms Console timing
   Offline storage read < 50ms Console timing
   Batch sync (100 items) < 60 seconds Manual testing
   Memory usage (idle) < 50MB Browser DevTools
   Memory usage (active) < 150MB Browser DevTools
   Bundle size (gzipped) < 2MB Build output analysis
   5.2 Reliability Requirements
   Requirement Target Notes
   Offline data preservation 100% No data loss during network transitions
   Data integrity 100% Exact replica of form data preserved
   API Gateway uptime 99.5% Excluding planned maintenance
   Error recovery Automatic retry Exponential backoff: 1s, 2s, 4s, 8s
   Session persistence 24 hours JWT token expiry
   Storage durability Survive page refresh localStorage is persistent
   5.3 Security Requirements
   Requirement Implementation Priority
   Authentication JWT tokens with 24-hour expiry Critical
   Data in Transit HTTPS encryption (TLS 1.3) Critical
   Data at Rest Browser's localStorage (no sensitive PII) High
   Credential Storage Not stored permanently (session only) Critical
   API Access Token-based authorization header Critical
   XSS Prevention Input sanitization, CSP headers High
   CSRF Protection Same-origin policy, token validation High
   Rate Limiting 50 requests/minute per user Medium
   Token Refresh Automatic refresh 1 hour before expiry Low (future)
   5.4 Usability Requirements
   Device Support:

Target Devices: Mobile browsers (Chrome, Safari, Firefox)

Minimum Screen Size: 320px width (iPhone SE, small Android)

Optimal Screen Size: 375px+ width

Desktop: Responsive up to 1920px width

Interaction Design:

Touch Targets: Minimum 44x44px for interactive elements

Spacing: 8px minimum between tappable elements

Gestures: Standard touch gestures only (tap, swipe for sections)

Keyboard: Full keyboard navigation support

Accessibility:

Color Contrast: WCAG 2.1 AA compliance (4.5:1 for normal text)

Font Size: Minimum 14px for body text, 16px for inputs

Screen Readers: Semantic HTML, ARIA labels

Focus States: Visible focus indicators for keyboard navigation

Error Messages: Color + icon (not color alone)

Loading States:

Skeleton screens for initial page load

Spinner for form submission

Progress bar for batch sync

Camera preview while QR scanner loads

Feedback:

Success: Green checkmark + toast message

Error: Red alert + clear error message

Warning: Yellow/orange notification

Info: Blue toast for status updates

5.5 Compatibility Requirements
Platform Browser Minimum Version Testing Priority
Android Chrome 90+ High
Android Samsung Internet 14+ Medium
iOS Safari 14+ High
iOS Chrome 90+ Medium
Desktop Chrome 90+ High
Desktop Firefox 88+ Medium
Desktop Edge 90+ Medium
Desktop Safari 14+ Low
Unsupported:

Internet Explorer (all versions)

Opera Mini

UC Browser

KaiOS Browser

5.6 Maintainability Requirements
Code Quality:

Programming Language: Dart (Flutter) for frontend

Code Coverage: Minimum 70% for business logic

Linting: Flutter analyzer with recommended rules

Code Format: dartfmt standard formatting

Documentation: JSDoc-style comments for public APIs

Architecture:

State Management: Provider pattern

Directory Structure: Feature-based organization

Component Design: Reusable widgets

Error Handling: Centralized error boundary

Logging: Structured logging with log levels

DevOps:

Version Control: Git with feature branches

Build Process: flutter build web with release flags

Deployment: Static file hosting (Firebase Hosting, Netlify)

CI/CD: GitHub Actions for automated testing

6. User Interface Design
   6.1 Design Principles
   Mobile-First: Optimized for small screens, progressive enhancement for larger screens

Clean & Professional: Modern, minimalist design with ample white space

Consistent: Uniform styling across all form elements

Accessible: High contrast, clear labels, keyboard navigable

Intuitive: Familiar patterns from Google Forms and mobile apps

Efficient: Minimize steps to complete tasks

Feedback-Rich: Clear visual feedback for all user actions

6.2 Color Palette
Color Name Hex Code RGB Usage
Primary Blue #1A73E8 26, 115, 232 Buttons, links, headers, active states
Primary Blue Dark #1557B0 21, 87, 176 Button hover/active states
Primary Blue Light #E8F0FE 232, 240, 254 Selected item backgrounds
Success Green #34A853 52, 168, 83 Success states, submit button
Success Green Light #E6F4EA 230, 244, 234 Success message backgrounds
Error Red #D93025 217, 48, 37 Error messages, required indicators
Error Red Light #FCE8E6 252, 232, 230 Error message backgrounds
Warning Orange #F9AB00 249, 171, 0 Warning messages
Background Gray #F8F9FA 248, 249, 250 Page background
Surface White #FFFFFF 255, 255, 255 Cards, input fields
Border Gray #DADCE0 218, 220, 224 Input borders, dividers
Text Primary #202124 32, 33, 36 Headings, body text
Text Secondary #5F6368 95, 99, 104 Labels, helper text, placeholders
Text Disabled #BDC1C6 189, 193, 198 Disabled text
Offline Badge Red #DC3545 220, 53, 69 Offline count badge
6.3 Typography
Element Font Size Font Weight Line Height Letter Spacing
Heading 1 28px Bold (700) 36px -0.5px
Heading 2 24px Bold (700) 32px -0.3px
Heading 3 20px SemiBold (600) 28px -0.1px
Subheading 16px SemiBold (600) 24px 0px
Body Large 16px Regular (400) 24px 0px
Body Medium 14px Regular (400) 20px 0px
Body Small 12px Regular (400) 16px 0px
Caption 11px Medium (500) 14px 0.5px
Button Text 14px SemiBold (600) 20px 0.5px
Input Text 16px Regular (400) 24px 0px
Font Family Stack:

css
font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto,
Oxygen-Sans, Ubuntu, Cantarell, 'Helvetica Neue', sans-serif;
6.4 Spacing System
Token Value Usage
xs 4px Icon padding, tight spacing
sm 8px Element internal spacing
md 16px Standard spacing between elements
lg 24px Section spacing
xl 32px Major section separation
2xl 48px Page-level spacing
6.5 Component Specifications
Input Fields:

text
Height: 48px (touch-friendly)
Border Radius: 8px
Border: 1px solid #DADCE0
Padding: 12px 16px
Background: #FFFFFF
Focus Border: 2px solid #1A73E8
Error Border: 2px solid #D93025

Label:
Position: Above input
Font: 12px Medium
Color: #5F6368
Margin-bottom: 4px
Buttons:

text
Primary Button:
Height: 48px
Min Width: 120px
Border Radius: 8px
Background: #1A73E8
Text: White, 14px SemiBold
Padding: 12px 24px
Hover: #1557B0
Disabled: #BDC1C6

Secondary Button:
Height: 48px
Border: 1px solid #DADCE0
Background: #FFFFFF
Text: #1A73E8, 14px SemiBold

Text Button:
Height: 36px
Background: Transparent
Text: #1A73E8, 14px SemiBold
No border
Cards:

text
Background: #FFFFFF
Border Radius: 12px
Shadow: 0 1px 3px rgba(0,0,0,0.1)
Padding: 24px
Margin-bottom: 16px
6.6 Screen Layouts
Login Screen
text
┌──────────────────────────────────────┐
│ │
│ ┌────────────────┐ │
│ │ │ │
│ │ App Logo │ │
│ │ (70x70px) │ │
│ │ │ │
│ └────────────────┘ │
│ │
│ GForm Surveyor │
│ Sign in to continue │
│ │
│ ┌──────────────────────────────┐ │
│ │ 👤 Username │ │
│ │ [___________________] │ │
│ └──────────────────────────────┘ │
│ │
│ ┌──────────────────────────────┐ │
│ │ 🔒 Password │ │
│ │ [___________________] │ │
│ └──────────────────────────────┘ │
│ │
│ ┌──────────────────────────────┐ │
│ │ 🔗 Target Form Code │ │
│ │ [___________________] │ │
│ │ [___________________] │ │
│ └──────────────────────────────┘ │
│ │
│ ┌──────────────────────────────┐ │
│ │ Sign In │ │
│ └──────────────────────────────┘ │
│ │
│ New user? Contact administrator │
│ │
└──────────────────────────────────────┘
Form Screen - Section 1
text
┌──────────────────────────────────────┐
│ ☰ Survey Form [☁️ 🔴 10] │ ← App Bar
├──────────────────────────────────────┤
│ ████████████████░░░░░░░░ 50% │
│ Section 1 of 2 │
├──────────────────────────────────────┤
│ │
│ ┌──────────────────────────────┐ │
│ │ 1. Date of Inspection _ │ │
│ │ ┌────────────────────┐ │ │
│ │ │ 📅 Select Date ▾ │ │ │
│ │ └────────────────────┘ │ │
│ └──────────────────────────────┘ │
│ │
│ ┌──────────────────────────────┐ │
│ │ 2. Time of Inspection _ │ │
│ │ ┌────────────────────┐ │ │
│ │ │ 🕐 Select Time ▾ │ │ │
│ │ └────────────────────┘ │ │
│ └──────────────────────────────┘ │
│ │
│ ┌──────────────────────────────┐ │
│ │ 3. Equipment Type \* │ │
│ │ ○ Tractor │ │
│ │ ○ Harvester │ │
│ │ ○ Irrigation System │ │
│ └──────────────────────────────┘ │
│ │
│ ┌──────────────────────────────┐ │
│ │ 4. Equipment ID [Scan QR] │ │
│ │ ┌──────────────────┐ ┌────┐ │ │
│ │ │ (scanned value) │ │📷 │ │ │
│ │ └──────────────────┘ │Scan│ │ │
│ │ └────┘ │ │
│ └──────────────────────────────┘ │
│ │
│ ┌──────────────────────────────┐ │
│ │ 5. Inspector Notes │ │
│ │ ┌────────────────────┐ │ │
│ │ │ Enter notes... │ │ │
│ │ └────────────────────┘ │ │
│ └──────────────────────────────┘ │
│ │
│ [Clear Form] [Next →] │
│ │
└──────────────────────────────────────┘
QR Scanner Modal
text
┌──────────────────────────────────────┐
│ Scan QR Code [✕] │
├──────────────────────────────────────┤
│ │
│ ┌────────────────────────┐ │
│ │ │ │
│ │ │ │
│ │ Camera Preview │ │
│ │ │ │
│ │ ╔══════════════╗ │ │
│ │ ║ QR Code ║ │ │
│ │ ║ Area ║ │ │
│ │ ╚══════════════╝ │ │
│ │ │ │
│ │ │ │
│ └────────────────────────┘ │
│ │
│ Position QR code within frame │
│ │
│ [💡 Flashlight] │
│ │
│ Can't scan? Type manually instead │
│ │
└──────────────────────────────────────┘
6.7 Responsive Breakpoints
Breakpoint Name Min Width Max Width Columns Container Max-Width
Mobile Small 320px 374px 1 100%
Mobile Medium 375px 424px 1 100%
Mobile Large 425px 767px 1 100%
Tablet 768px 1023px 1 600px
Desktop Small 1024px 1439px 1 720px
Desktop Large 1440px ∞ 1 800px
Responsive Rules:

Mobile: Full-width inputs, stacked layout

Tablet+: Centered container with max-width

Font sizes increase proportionally on larger screens

Touch targets remain 44px+ on all sizes

Side margins: 16px on mobile, auto on desktop

7. Technical Architecture
   7.1 System Architecture Diagram
   text
   ┌─────────────────────────────────────────────────────────────────┐
   │ User's Browser │
   │ │
   │ ┌───────────────────────────────────────────────────────────┐ │
   │ │ Surveyor Web App (Flutter Web) │ │
   │ │ │ │
   │ │ ┌─────────────┐ ┌──────────────┐ ┌─────────────────┐ │ │
   │ │ │ Auth │ │ Form │ │ Offline │ │ │
   │ │ │ Module │ │ Renderer │ │ Manager │ │ │
   │ │ │ │ │ │ │ │ │ │
   │ │ │ - Login │ │ - Sections │ │ - LocalStorage │ │ │
   │ │ │ - JWT Store │ │ - Date/Time │ │ - Queue Mgmt │ │ │
   │ │ │ - Session │ │ - Dropdowns │ │ - Sync Engine │ │ │
   │ │ └─────────────┘ │ - QR Fields │ └─────────────────┘ │ │
   │ │ └──────────────┘ │ │
   │ │ │ │
   │ │ ┌──────────────────────────────────────────────────────┐ │ │
   │ │ │ HTTP Client (with Interceptors) │ │ │
   │ │ │ - Auth Token Injection │ │ │
   │ │ │ - Error Handling │ │ │
   │ │ │ - Retry Logic │ │ │
   │ │ └──────────────────────────────────────────────────────┘ │ │
   │ └───────────────────────────────────────────────────────────┘ │
   │ │ │
   └──────────────────────────────┼────────────────────────────────────┘
   │
   HTTPS (TLS 1.3)
   │
   ┌──────────────────────────────┼────────────────────────────────────┐
   │ ▼ │
   │ ┌───────────────────────────────────────────────────────────┐ │
   │ │ API Gateway (FastAPI) │ │
   │ │ │ │
   │ │ ┌─────────────┐ ┌──────────────┐ ┌─────────────────┐ │ │
   │ │ │ Auth │ │ Form │ │ Rate │ │ │
   │ │ │ Handler │ │ Proxy │ │ Limiter │ │ │
   │ │ │ │ │ │ │ │ │ │
   │ │ │ - Login │ │ - Forward │ │ - 5 req/sec │ │ │
   │ │ │ - JWT Issue │ │ - Transform │ │ - Per user │ │ │
   │ │ │ - Validate │ │ - Error Map │ │ - Burst: 10 │ │ │
   │ │ └─────────────┘ └──────────────┘ └─────────────────┘ │ │
   │ │ │ │
   │ │ ┌─────────────────┐ ┌──────────────────────────────────┐ │ │
   │ │ │ User Database │ │ Request Logger │ │ │
   │ │ │ (In-Memory) │ │ - Timestamp │ │ │
   │ │ │ │ │ - User │ │ │
   │ │ │ - jaja/jakarta │ │ - Endpoint │ │ │
   │ │ │ - Extensible │ │ - Status Code │ │ │
   │ │ └─────────────────┘ │ - Response Time │ │ │
   │ │ └──────────────────────────────────┘ │ │
   │ └───────────────────────────────────────────────────────────┘ │
   │ │ │
   └──────────────────────────────┼────────────────────────────────────┘
   │
   HTTPS (TLS 1.3)
   │
   ┌──────────────────────────────┼────────────────────────────────────┐
   │ ▼ │
   │ ┌───────────────────────────────────────────────────────────┐ │
   │ │ Google Forms API │ │
   │ │ │ │
   │ │ POST /forms/d/e/{form-id}/formResponse │ │
   │ │ │ │
   │ │ - Accepts: application/x-www-form-urlencoded │ │
   │ │ - Returns: 200 OK (success) / 400 Bad Request (error) │ │
   │ └───────────────────────────────────────────────────────────┘ │
   │ │
   └───────────────────────────────────────────────────────────────────┘
   7.2 Technology Stack

Layer Technology Version Justification
Frontend Framework Flutter Web 3.16+ Cross-platform, single codebase, excellent mobile widgets
Language (FE) Dart 3.2+ Strong typing, null safety, async/await
State Management Provider 6.1+ Lightweight, sufficient for MVP complexity
HTTP Client http 1.1+ Official Dart HTTP package
QR Scanner mobile_scanner 3.5+ Cross-platform QR/barcode scanning
Local Storage shared_preferences 2.2+ Simple key-value storage for web
Secure Storage flutter_secure_storage 9.0+ Encrypted storage for tokens
Connectivity connectivity_plus 5.0+ Network status monitoring
Backend Framework FastAPI 0.104+ Async Python, auto-documentation
Language (BE) Python 3.11+ Fast development, extensive libraries
ASGI Server Uvicorn 0.24+ High-performance ASGI server
Authentication PyJWT (python-jose) 3.3+ JWT implementation
HTTP Client (BE) httpx 0.25+ Async HTTP client for proxying
Validation Pydantic 2.5+ Data validation and serialization
Containerization Docker 24+ Consistent deployment (optional)
7.3 Data Flow Diagrams
Authentication Flow
text
┌──────────┐ ┌──────────────┐ ┌──────────────┐
│ Login │ │ API │ │ User │
│ Screen │ │ Gateway │ │ Database │
└────┬─────┘ └──────┬───────┘ └──────┬───────┘
│ │ │
│ POST /auth/login│ │
│ {user, pass, │ │
│ form_code} │ │
│─────────────────>│ │
│ │ │
│ │ Validate user │
│ │───────────────────>│
│ │ │
│ │ User found? │
│ │<───────────────────│
│ │ │
│ │ Generate JWT │
│ │ (24h expiry) │
│ │ │
│ 200 OK │ │
│ {token, user, │ │
│ form_url} │ │
│<─────────────────│ │
│ │ │
│ Store token │ │
│ Navigate to form│ │
│ │ │
Online Submission Flow
text
┌──────────┐ ┌──────────────┐ ┌──────────────┐
│ Form │ │ API │ │ Google │
│ Screen │ │ Gateway │ │ Forms │
└────┬─────┘ └──────┬───────┘ └──────┬───────┘
│ │ │
│ POST /forms/ │ │
│ submit │ │
│ {form_data, │ │
│ form_code} │ │
│ Auth: Bearer JWT│ │
│─────────────────>│ │
│ │ │
│ │ Validate JWT │
│ │ Validate form_code│
│ │ │
│ │ POST formResponse │
│ │ {entry.xxx: val} │
│ │───────────────────>│
│ │ │
│ │ 200 OK │
│ │<───────────────────│
│ │ │
│ 200 OK │ │
│ {status: │ │
│ "success"} │ │
│<─────────────────│ │
│ │ │
│ Clear form │ │
│ Show success │ │
│ │ │
Offline Submission Flow
text
┌──────────┐ ┌──────────────┐ ┌──────────────┐
│ Submit │ │ Network │ │ Local │
│ Action │ │ Check │ │ Storage │
└────┬─────┘ └──────┬───────┘ └──────┬───────┘
│ │ │
│ Submit tapped │ │
│─────────────────>│ │
│ │ │
│ │ Check connection │
│ │ │
│ Offline │ │
│<─────────────────│ │
│ │ │
│ Store submission│ │
│──────────────────────────────────────>│
│ │ │
│ Update badge │ │
│ "Offline: 11" │ │
│ │ │
│ Show offline │ │
│ notification │ │

--- Later, when online ---

     │  "Submit Now"    │                    │
     │  tapped          │                    │
     │─────────────────>│                    │
     │                  │                    │
     │  Get pending     │                    │
     │──────────────────────────────────────>│
     │                  │                    │
     │  Return list     │                    │
     │<──────────────────────────────────────│
     │                  │                    │
     │  For each item:  │                    │
     │  POST to API     │                    │
     │─────────────────>│                    │
     │                  │                    │
     │  On success:     │                    │
     │  Remove from     │                    │
     │──────────────────────────────────────>│
     │                  │                    │
     │  Update badge    │                    │
     │  "Offline: 0"    │                    │

7.4 Component Tree (Flutter)
text
MaterialApp
└── MultiProvider
├── AuthProvider
├── ConnectivityProvider
└── OfflineStorageProvider
└── Consumer<AuthProvider>
├── LoginScreen (if !authenticated)
│ └── Form
│ ├── TextFormField (Username)
│ ├── TextFormField (Password)
│ ├── TextFormField (Form Code)
│ └── ElevatedButton (Sign In)
│
└── FormScreen (if authenticated)
└── Scaffold
├── AppBar
│ ├── Text (Form Title)
│ └── OfflineBadge
│ ├── Icon (Cloud)
│ └── Container (Count Badge)
│
└── SingleChildScrollView
├── LinearProgressIndicator
│
├── IndexedStack
│ ├── FormSection1
│ │ ├── DateField Widget
│ │ ├── TimeField Widget
│ │ ├── SelectionWidget
│ │ │ ├── RadioButton (2-3 options)
│ │ │ └── Dropdown (4+ options)
│ │ └── QRTextField
│ │ ├── TextField (read-only)
│ │ └── ElevatedButton (Scan QR)
│ │
│ └── FormSection2
│ ├── SelectionWidget
│ └── ShortAnswerField
│
└── Row (Navigation)
├── TextButton (Clear Form)
├── ElevatedButton (Back) [conditional]
└── ElevatedButton (Next/Submit) [conditional]

QR Scanner Modal:
└── Dialog
└── Column
├── AppBar (Close button)
├── MobileScanner (Camera preview)
├── Text (Instructions)
└── IconButton (Flashlight toggle) 8. API Specifications
8.1 Base Configuration
yaml
Base URL (Development): http://localhost:8000
Base URL (Production): https://api.gform-runtime.com
API Version: v1
Content-Type: application/json
Authentication: Bearer JWT Token
8.2 Endpoints
POST /auth/login
Description: Authenticate user and receive JWT token for subsequent requests.

Request:

http
POST /auth/login HTTP/1.1
Host: localhost:8000
Content-Type: application/json

{
"username": "jaja",
"password": "jakarta",
"form_code": "https://docs.google.com/forms/d/e/1FAIpQLSe6iGOEcCkVCWzr0NYZKY50t8TZNtP79UeTWRkAsTLqdhnbQw/formResponse"
}
Success Response (200 OK):

json
{
"status": "success",
"data": {
"token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJqYWphIiwiZXhwIjoxNzE0NDc2ODAwfQ.abc123def456",
"username": "jaja",
"form_url": "https://docs.google.com/forms/d/e/1FAIpQLSe6iGOEcCkVCWzr0NYZKY50t8TZNtP79UeTWRkAsTLqdhnbQw/formResponse",
"expires_in": 86400
}
}
Error Responses:

_401 Unauthorized - Invalid Credentials_:

json
{
"status": "error",
"error": {
"code": "AUTH*INVALID",
"message": "Invalid username or password"
}
}
\_400 Bad Request - Invalid Form URL*:

json
{
"status": "error",
"error": {
"code": "FORM*URL_INVALID",
"message": "Please provide a valid Google Forms URL"
}
}
\_422 Unprocessable Entity - Missing Fields*:

json
{
"status": "error",
"error": {
"code": "VALIDATION_ERROR",
"message": "Missing required fields",
"details": [
{
"field": "username",
"message": "Username is required"
}
]
}
}
POST /forms/submit
Description: Submit form data to Google Forms through the API Gateway.

Request:

http
POST /forms/submit HTTP/1.1
Host: localhost:8000
Content-Type: application/json
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...

{
"form_data": {
"entry.1234567890": "2026-04-30",
"entry.0987654321": "14:30",
"entry.1122334455": "Tractor",
"entry.5544332211": "EQ-2026-0042",
"entry.6677889900": "All systems operational"
},
"form_code": "https://docs.google.com/forms/d/e/1FAIpQLSe6iGOEcCkVCWzr0NYZKY50t8TZNtP79UeTWRkAsTLqdhnbQw/formResponse"
}
Success Response (200 OK):

json
{
"status": "success",
"data": {
"message": "Form submitted successfully",
"timestamp": "2026-04-30T14:35:22Z",
"submission_id": "sub_abc123"
}
}
Error Responses:

_401 Unauthorized - Invalid/Expired Token_:

json
{
"status": "error",
"error": {
"code": "TOKEN*INVALID",
"message": "Invalid or expired token"
}
}
\_502 Bad Gateway - Google Forms Error*:

json
{
"status": "error",
"error": {
"code": "GOOGLE*FORM_ERROR",
"message": "Failed to submit to Google Forms"
}
}
\_503 Service Unavailable - Connection Failed*:

json
{
"status": "error",
"error": {
"code": "SERVICE_UNAVAILABLE",
"message": "Cannot connect to Google Forms. Submission queued for offline sync."
}
}
429 Too Many Requests:

json
{
"status": "error",
"error": {
"code": "RATE_LIMIT_EXCEEDED",
"message": "Too many requests. Please try again in 60 seconds.",
"retry_after": 60
}
}
GET /health
Description: Health check endpoint to verify API Gateway is running.

Request:

http
GET /health HTTP/1.1
Host: localhost:8000
Success Response (200 OK):

json
{
"status": "healthy",
"timestamp": "2026-04-30T14:35:22Z",
"version": "1.0.0",
"uptime_seconds": 3600
}
8.3 Authentication Scheme
All endpoints except /auth/login and /health require authentication.

Header Format:

text
Authorization: Bearer <jwt_token>
JWT Token Structure:

json
{
"header": {
"alg": "HS256",
"typ": "JWT"
},
"payload": {
"sub": "jaja", // Subject (username)
"iat": 1714389600, // Issued at (Unix timestamp)
"exp": 1714476000, // Expiration (24 hours after issue)
"role": "surveyor" // User role
},
"signature": "abc123..."
}
Token Lifecycle:

Issued on successful login

Valid for 24 hours

Must be included in Authorization header for all protected requests

No refresh mechanism in MVP (user re-logins after expiry)

9. Development Phases & Milestones
   Phase 1: Foundation (Week 1)
   Objective: Project setup and core infrastructure

Tasks:

Initialize Flutter Web project with proper structure

Set up FastAPI project with virtual environment

Implement directory structure per SL standard

Configure linting and code formatting

Set up Git repository with .gitignore

Implement health check endpoint

Create basic app shell with routing

Set up Provider architecture

Deliverables:

Runnable Flutter Web app (skeleton)

Runnable FastAPI server

Project documentation (PRD, SAD)

Milestone: Project skeleton compiles and runs

Phase 2: Authentication (Week 1-2)
Objective: User authentication system

Tasks:

Design and implement LoginScreen UI

Create AuthProvider with login logic

Implement JWT generation in FastAPI

Set up in-memory user database

Add form validation for login fields

Implement error handling and messages

Add loading states

Implement session persistence

Add logout functionality

Deliverables:

Working login flow

JWT token management

Session handling

Milestone: Users can login with jaja/jakarta

Phase 3: Form Rendering (Week 2)
Objective: Complete form rendering with all widget types

Tasks:

Create FormScreen with section navigation

Implement DateField widget

Implement TimeField widget

Implement SelectionWidget (radio/dropdown)

Implement ShortAnswerField widget

Add progress indicator

Implement Next/Back navigation

Implement Clear Form functionality

Add form data state management

Ensure data persistence across sections

Deliverables:

Multi-section form with all widgets

Working navigation

Data state management

Milestone: Complete form can be filled and navigated

Phase 4: QR Scanning (Week 3)
Objective: QR code scanning integration

Tasks:

Integrate mobile_scanner package

Create QRScannerModal widget

Implement camera permission handling

Add QR code detection and parsing

Create QR-enabled text field component

Implement auto-fill from QR data

Add flashlight toggle

Handle camera errors gracefully

Add manual entry fallback

Deliverables:

Functional QR scanner

QR-enabled form fields

Error handling for camera issues

Milestone: QR codes can be scanned and auto-fill fields

Phase 5: Submission & Offline (Week 3-4)
Objective: Form submission with offline support

Tasks:

Implement API Gateway form proxy

Create submission logic in Flutter

Implement OfflineStorageProvider

Add connectivity checking

Create offline submission queue

Implement offline badge component

Create offline submissions dialog

Implement batch sync logic

Add sync progress indicator

Handle partial sync failures

Add retry logic with exponential backoff

Deliverables:

Online submission working

Offline storage and queue

Batch synchronization

Offline badge

Milestone: Forms can be submitted online and stored offline

Phase 6: Polish & Testing (Week 4)
Objective: UI/UX refinement and testing

Tasks:

Apply final theme and styling

Ensure responsive design on all breakpoints

Optimize performance (lazy loading, code splitting)

Add skeleton loading screens

Implement error boundaries

Write unit tests (≥70% business logic)

Write widget tests for custom widgets

Manual testing on target devices

Fix bugs from testing

Update documentation

Create video demo

Deliverables:

Production-ready application

Test coverage report

Updated documentation

Demo video

Milestone: MVP ready for deployment

Phase 7: Deployment (Week 4)
Objective: Deploy to production

Tasks:

Build Flutter Web for production

Deploy API Gateway (e.g., Render, Railway, or VPS)

Deploy frontend (e.g., Firebase Hosting, Netlify)

Configure HTTPS certificates

Set up monitoring

Create user guide

Deliverables:

Live production URL

Monitoring dashboard

User documentation

10. Testing Strategy
    10.1 Testing Pyramid
    text
    ╱╲
    ╱ ╲
    ╱ UI ╲ Manual Testing (10%)
    ╱──────╲
    ╱ ╲
    ╱Integration╲ Integration Tests (20%)
    ╱────────────╲
    ╱ ╲
    ╱ Unit Tests ╲ Unit Tests (70%)
    ╱──────────────────╲
    10.2 Testing Types
    Type Coverage Target Framework When to Run
    Unit Tests 70% of business logic Flutter Test, pytest Every commit
    Widget Tests All custom widgets Flutter Test Every commit
    Integration Tests Critical user flows Flutter Integration Test Before merge
    API Tests All endpoints pytest + httpx Every commit
    Manual Tests All user scenarios Test cases document Before release
    10.3 Test Cases
    Authentication Tests
    ID Test Case Steps Expected Result Priority
    AUTH-01 Valid login Enter jaja/jakarta + valid URL Login success, navigate to form Critical
    AUTH-02 Invalid password Enter jaja/wrong_password Error: "Invalid credentials" Critical
    AUTH-03 Invalid username Enter unknown_user/jakarta Error: "Invalid credentials" Critical
    AUTH-04 Empty fields Submit with empty fields Validation errors on all fields High
    AUTH-05 Invalid form URL Enter non-Google URL Error: "Invalid Google Form URL" High
    AUTH-06 Network timeout Login when server down Fallback to offline login High
    AUTH-07 Token expiry Use expired token after 24h Redirect to login Medium
    AUTH-08 Special characters Username with special chars Handled correctly (no injection) Low
    Form Rendering Tests
    ID Test Case Steps Expected Result Priority
    FORM-01 Date picker opens Tap date field Native date picker shown Critical
    FORM-02 Date selection Select date in picker Date displayed in field Critical
    FORM-03 Time picker opens Tap time field Native time picker shown Critical
    FORM-04 Time selection Select time in picker Time displayed in field Critical
    FORM-05 Dropdown opens Tap dropdown field Options list shown Critical
    FORM-06 Dropdown selection Select option Option displayed, dropdown closes Critical
    FORM-07 Radio selection Tap radio button Radio selected, others deselected Critical
    FORM-08 Section navigation Tap Next on Section 1 Section 2 shown with data preserved Critical
    FORM-09 Back navigation Tap Back on Section 2 Section 1 shown with data preserved Critical
    FORM-10 Clear form Tap "Clear Form", confirm All fields reset to empty High
    FORM-11 Progress bar Navigate sections Progress bar updates correctly Medium
    FORM-12 Mobile responsive Resize to 320px width All elements visible, no overflow High
    QR Scanner Tests
    ID Test Case Steps Expected Result Priority
    QR-01 Scanner opens Tap [Scan QR] button Camera preview opens in modal Critical
    QR-02 QR code detected Point camera at QR code QR decoded, field auto-populated Critical
    QR-03 Scanner closes QR successfully scanned Modal closes, field shows data Critical
    QR-04 Manual close Tap X button Modal closes, no data populated Medium
    QR-05 Camera denied Deny camera permission Error message with manual entry option High
    QR-06 Invalid QR Scan non-form QR code Error: "QR not recognized" Medium
    QR-07 Flashlight toggle Tap flashlight button Torch on/off Low
    QR-08 Low light scan Scan QR in dim light QR still detectable (with torch) Medium
    Submission Tests
    ID Test Case Steps Expected Result Priority
    SUB-01 Online submit Fill form, click Submit Success message, form cleared Critical
    SUB-02 Network error Submit with no internet Data stored offline, badge updated Critical
    SUB-03 Badge update Offline submission fails Badge shows incremented count Critical
    SUB-04 Batch sync Click "Submit Now" with pending All queued items submitted Critical
    SUB-05 Partial sync Some items fail during sync Successful removed, failed retained High
    SUB-06 Sync progress Batch sync in progress Progress indicator shown Medium
    SUB-07 Max retries Item fails 3 times Marked as "failed", removed from auto-retry Medium
    SUB-08 Queue limit Exceed 500 pending Warning displayed at 400 Low
    Offline Storage Tests
    ID Test Case Steps Expected Result Priority
    OFF-01 Data persistence Store offline, close browser Data survives browser restart Critical
    OFF-02 Storage limit Store 500 submissions All stored without data loss High
    OFF-03 Clear queue Delete all offline submissions Queue empty, badge hidden Medium
    OFF-04 Data format Verify stored data structure Correct JSON format with metadata High
11. Risks and Mitigations
    Risk ID Risk Description Impact Probability Mitigation Strategy Contingency Plan
    R-01 Google Forms API changes unexpectedly High Low Abstract Google Forms interaction layer; monitor Google Workspace updates blog Implement direct form submission as fallback if API changes break proxy
    R-02 Browser storage limits exceeded Medium Low Monitor storage usage; warn users at 80% capacity (400 submissions); implement automatic cleanup of old successful items Allow export of offline data as JSON before clearing
    R-03 QR scanning performance on low-end devices Medium Medium Test on various devices; optimize scanner library usage; provide manual entry fallback Disable continuous scanning mode; use single-frame capture instead
    R-04 JWT token security vulnerability High Low Use industry-standard JWT libraries; keep dependencies updated; regular security audits Implement token blacklist; reduce token expiry to 12 hours
    R-05 Flutter Web performance on mobile Medium Medium Code splitting; lazy loading of non-critical components; minimize widget rebuilds; use const constructors Implement progressive loading; optimize image assets
    R-06 Offline data loss (browser cache cleared) High Low Display warning before major browser operations; consider IndexedDB for more durable storage in future Implement data export button for manual backup
    R-07 Camera access inconsistency across browsers Medium Medium Test on all target browsers; implement feature detection; graceful degradation Provide prominent manual entry option as backup
    R-08 Rate limiting by Google Forms Medium Low Implement gradual batch sync (1 request/second); respect Google's rate limits Queue submissions and spread over longer period
    R-09 Concurrent offline submissions conflict Low Low Use unique submission IDs; timestamp ordering; prevent duplicate submissions Implement submission deduplication logic
    R-10 API Gateway downtime High Low Deploy with redundancy; implement health checks; use reliable hosting provider Frontend continues offline mode; sync when gateway recovers
    R-11 Browser compatibility issues Medium Medium Test on all target browsers; use feature detection; progressive enhancement Display "unsupported browser" message with supported browser list
    R-12 Security of stored credentials (localStorage) Medium Medium Never store password; use token-based auth; encrypt sensitive data; short token expiry Implement biometric auth for mobile in future
    Risk Matrix
    text
    Impact
    High │ R-04 R-06 R-10 │ R-01
    │ │
    Med │ R-02 R-05 R-07 │ R-03 R-12
    │ R-08 │
    Low │ R-09 │ R-11
    │ │
    └─────────────────────┴────────────
    Low Med High
    Probability
12. Success Criteria
    12.1 MVP Release Criteria
    Must Have (Critical):

Users can authenticate with username/password (jaja/jakarta)

Multi-section form renders correctly on mobile browsers (320px+)

All standard widgets function as expected (date, time, selection, text)

QR scanner opens, scans codes, and auto-fills text fields

Online submissions successfully reach Google Forms

Offline submissions stored locally when network unavailable

Offline badge accurately reflects pending submission count

Batch synchronization submits all queued items when online

Form navigation (Back/Next) works with data preservation

Application is mobile-friendly and touch-optimized

Should Have (High):

System handles 50+ concurrent users without performance degradation

Page load time < 3 seconds on 4G connection

QR code detection < 1 second from camera open

Data survives browser restart (localStorage persistence)

Error messages are clear and actionable

Loading states shown for all async operations

Professional, clean UI theme applied

Nice to Have (Medium):

Lighthouse accessibility score ≥ 90

Offline login with cached credentials

Clear Form with confirmation dialog

Flashlight toggle in QR scanner

Sync progress indicator during batch operations

12.2 Quality Gates
Gate Criteria Measurement
Code Quality No critical/blocker bugs Manual review
Test Coverage ≥70% business logic tested Coverage report
Performance FCP < 2s, TTI < 3s Lighthouse
Accessibility WCAG AA compliant axe DevTools
Security No high-severity vulnerabilities Dependabot
Browser Support Works on top 5 target browsers Manual testing
12.3 Post-Release Monitoring
Key Metrics to Track:

Form submission success rate (target: ≥95%)

Offline submission frequency (insight into connectivity issues)

QR scanning accuracy (target: ≥98%)

Average form completion time

Batch sync success rate

API Gateway response times (p95 < 500ms)

User login success rate (target: ≥99%)

Error frequency by type

Feedback Collection:

User feedback form (ironically, through the app itself!)

Field supervisor interviews after 2 weeks

Bug reports and feature requests tracking

12.4 Acceptance Criteria Summary
The MVP will be considered successful when:

A field surveyor can login with jaja/jakarta credentials

Can complete a 2-section Google Form with all widget types

Can scan a QR code to auto-fill a text field

Can submit the form when online (data reaches Google Forms)

Offline submissions are safely stored and can be batch synced later

The application works on a mobile browser (Chrome/Safari) at 375px width

The UI is clean, professional, and intuitive to use

13. Glossary
    Term Definition Context
    API Gateway Backend service (FastAPI) that routes requests between the frontend and Google Forms, handling authentication and proxying Architecture
    Batch Sync Process of submitting multiple queued offline submissions sequentially when connectivity is restored Offline Feature
    Bearer Token JWT token included in HTTP Authorization header using the Bearer scheme Authentication
    Entry ID Google Forms field identifier in format "entry.XXXXXXXXXXX" used to map form data to specific questions Form Submission
    Form Code The Google Forms responder URL that identifies which form to submit data to Configuration
    FormData Key-value pairs mapping Google Forms entry IDs to user-provided values Data Structure
    JWT (JSON Web Token) Encoded token containing user identity and expiry, used for stateless authentication Security
    LocalStorage Browser's key-value storage API used to persist offline submissions Storage
    Offline Badge Red badge in the app bar showing the count of pending offline submissions UI Element
    Offline Submission Form data stored in the browser's local storage when network submission fails Offline Feature
    Provider Flutter state management pattern using ChangeNotifier for reactive UI updates Architecture
    QR Code Quick Response code - a machine-readable optical label that can contain text data Feature
    Retry Count Number of times a failed offline submission has been attempted for re-submission Offline Feature
    Section A logical grouping of form questions within a Google Form, navigated via Next/Back Form Structure
    Surveyor Field worker who collects data using the Surveyor Web App User Persona
    Surveyor Web App The Flutter Web frontend application used by field surveyors Product
    Sync Abbreviation for synchronization - the process of sending stored offline data to the server Offline Feature
    Widget Flutter UI component; also used to refer to form field types (date widget, time widget, etc.) Development
14. Appendices
    Appendix A: Default Credentials
    Test User Account:

text
Username: jaja
Password: jakarta
Role: surveyor
Security Note: These are MVP test credentials. In production, a proper user management system with encrypted passwords should be implemented.

Appendix B: Default Form Configuration
Pre-filled Form Code:

text
https://docs.google.com/forms/d/e/1FAIpQLSe6iGOEcCkVCWzr0NYZKY50t8TZNtP79UeTWRkAsTLqdhnbQw/formResponse
Form Structure Example:

Section 1: Date, Time, Equipment Type (radio), Equipment ID [Scan QR], Notes

Section 2: Location (dropdown), Condition (radio), Inspector Comments

Appendix C: Project Directory Structure
text
gform-runtime-mvp/
│
├── docs/ # Documentation
│ ├── 01_prd.md # Product Requirements Document
│ ├── 04_sad.md # Software Architecture Document
│ └── api-contract.yaml # OpenAPI 3.0 Contract
│
├── surveyor-web-app/ # Flutter Web Frontend
│ ├── lib/
│ │ ├── main.dart # App entry point
│ │ │
│ │ ├── core/ # Core functionality
│ │ │ ├── auth/
│ │ │ │ └── auth_provider.dart # Authentication state
│ │ │ ├── network/
│ │ │ │ ├── api_client.dart # HTTP client
│ │ │ │ └── connectivity_provider.dart
│ │ │ └── storage/
│ │ │ └── offline_storage.dart # Offline submissions
│ │ │
│ │ ├── features/ # Feature modules
│ │ │ ├── login/
│ │ │ │ └── login_screen.dart
│ │ │ ├── form/
│ │ │ │ ├── form_screen.dart
│ │ │ │ └── widgets/
│ │ │ │ ├── date_field.dart
│ │ │ │ ├── time_field.dart
│ │ │ │ ├── selection_widget.dart
│ │ │ │ ├── short_answer_field.dart
│ │ │ │ └── form_section.dart
│ │ │ └── scanner/
│ │ │ └── qr_scanner_modal.dart
│ │ │
│ │ └── shared/ # Shared components
│ │ ├── widgets/
│ │ │ ├── offline_badge.dart
│ │ │ ├── loading_overlay.dart
│ │ │ └── error_dialog.dart
│ │ └── theme/
│ │ └── app_theme.dart
│ │
│ ├── assets/ # Static assets
│ │ └── images/
│ │ └── logo.png
│ │
│ ├── test/ # Tests
│ │ ├── unit/
│ │ ├── widget/
│ │ └── integration/
│ │
│ ├── web/ # Web-specific config
│ │ ├── index.html
│ │ └── manifest.json
│ │
│ ├── pubspec.yaml # Dependencies
│ └── analysis_options.yaml # Linting rules
│
├── api-gateway/ # FastAPI Backend
│ ├── app/
│ │ ├── main.py # FastAPI app entry
│ │ ├── config.py # Configuration
│ │ ├── auth/
│ │ │ ├── router.py # Auth endpoints
│ │ │ ├── models.py # Pydantic models
│ │ │ └── database.py # User store
│ │ ├── forms/
│ │ │ ├── router.py # Form endpoints
│ │ │ └── proxy.py # Google Forms proxy
│ │ └── middleware/
│ │ └── rate_limiter.py # Rate limiting
│ │
│ ├── tests/ # Backend tests
│ │ ├── test_auth.py
│ │ └── test_forms.py
│ │
│ ├── requirements.txt # Python dependencies
│ ├── Dockerfile # Container config
│ └── .env.example # Environment variables
│
├── .gitignore
├── README.md
└── LICENSE
Appendix D: Environment Setup
Flutter Web Development Setup:

bash

# Install Flutter (if not already installed)

# Follow: https://flutter.dev/docs/get-started/install

# Enable web support

flutter config --enable-web

# Create project (if starting fresh)

flutter create --platforms=web surveyor_web_app

# Get dependencies

cd surveyor-web-app
flutter pub get

# Run in development

flutter run -d chrome --web-port 3000

# Build for production

flutter build web --release
FastAPI Development Setup:

bash

# Create virtual environment

python -m venv venv
source venv/bin/activate # or venv\Scripts\activate on Windows

# Install dependencies

cd api-gateway
pip install -r requirements.txt

# Run development server

uvicorn app.main:app --reload --port 8000

# Access API docs

# Open http://localhost:8000/docs

Appendix E: Version History
Version Date Author Changes
0.1 April 28, 2026 Product Team Initial draft based on video demo
0.5 April 29, 2026 Product Team Added detailed functional requirements
0.9 April 30, 2026 Product Team Complete review, added all sections
1.0 April 30, 2026 Product Team Final MVP PRD approved
Appendix F: References
Google Forms API Documentation

Flutter Web Documentation

FastAPI Documentation

JWT.io - JSON Web Tokens

WCAG 2.1 Guidelines

Material Design 3

Sign-off
This PRD has been reviewed and approved by:

Role Name Signature Date
Product Manager \***\*\_\_\_\*\*** \***\*\_\_\_\*\*** \_**\_
Technical Lead \*\***\_**\*\*** \***\*\_\_\_\*\*** \_**\_
UX Designer \*\***\_**\*\*** \***\*\_\_\_\*\*** \_**\_
QA Lead \*\***\_**\*\*** \***\*\_\_\_\*\*** \_**\_
Business Stakeholder \*\***\_**\*\*** \***\*\_\_\_\*\*** \_\_\_\_
Document Status: ✅ Complete - Ready for Development
Next Review: Post-MVP (v1.1 planning)

End of Product Requirements Document
GForm Runtime MVP v1.0
April 30, 2026

text

This is the complete PRD in a single markdown file that you can easily copy. It covers all aspects of the GForm Runtime MVP system based on your requirements, including:

- Detailed functional specifications for all features
- Technical architecture and API specifications
- User interface design specifications
- Testing strategy and development phases
- Risk analysis and mitigation strategies
- Complete appendices with setup instructions

The document is comprehensive yet focused on the MVP scope, making it actionable for immediate development.
