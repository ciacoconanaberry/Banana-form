# Actors and Personas

## Primary Actor: Field Surveyor
The primary user responsible for collecting data in the field.

### Persona: Budi Santoso
- **Role**: Agricultural Field Surveyor.
- **Context**: Works in remote farms with poor 3G/EDGE signal.
- **Needs**: High speed, minimal typing, reliable submission even when offline.
- **Behaviors**: Scans equipment QR codes, completes forms in sections, syncs data when returning to the base.

## Secondary Actor: System Administrator (Indirect)
Manages the user credentials and Target Form URLs.

### Roles & Responsibilities
- **Surveyor**: Login, load form, fill data, scan QR, manage offline queue, submit.
- **API Gateway**: Authenticate requests, validate schemas, proxy to Google Forms.
- **Google Forms**: Receive final submissions, store data in spreadsheets.
