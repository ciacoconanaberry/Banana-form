# GForm Runtime MVP

GForm Runtime is a contract-first, offline-ready web application designed for field surveyors to submit data to Google Forms via a secure API Gateway.

## Project Structure
- `10-intent/`: PRD and User requirements.
- `20-architecture/`: System Architecture Design (SAD).
- `30-contract/`: Authoritative API schemas, Pydantic models, and integration mapping rules.
- `40-implementations/`: Source code for Backend (FastAPI) and Frontend (Flutter Web).

## Quick Start
To run the project locally, follow the **[Local Execution Guide](RUN_GUIDE.md)**.

## Core Features
- ✅ **Secure Proxy**: Submissions are proxied through a FastAPI Gateway to hide Google Form internal IDs.
- ✅ **Offline-First**: Local queueing of submissions when internet is unavailable.
- ✅ **QR Integration**: Quick equipment identification via QR scanning.
- ✅ **Rich UI**: Modern, Material 3-based surveyor experience.
