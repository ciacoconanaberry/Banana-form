# Scope and Goals

## Product Scope

### In-Scope (MVP)
- **User Authentication**: Secure login with username, password, and Target Form Code.
- **Form Rendering**: Multi-section form support with progress indicators.
- **Rich Widgets**: Native date/time pickers, dropdowns, and radio buttons.
- **QR Scanning**: Automated text field population via device camera.
- **Offline Mode**: Automatic failure detection, local storage queuing, and manual batch sync.
- **API Gateway**: Proxy service to handle Google Forms submission format.

### Out-of-Scope (MVP)
- User registration or profile management.
- Form builder or dynamic layout editing.
- Advanced conditional logic or validation rules.
- Multi-language support.
- Native Android/iOS applications (Web only).

## Strategic Goals

| Goal | Priority | Success Metric |
| :--- | :--- | :--- |
| **Offline Reliability** | Critical | 100% data preservation during connectivity loss. |
| **Data Integrity** | Critical | ≥ 98% QR scanning accuracy. |
| **User Efficiency** | High | Reduce manual entry time by ≥ 40% via QR scanning. |
| **Accessibility** | High | Mobile-responsive UI with Lighthouse score ≥ 90. |
| **Performance** | Medium | Page load < 3s on 3G connections. |
