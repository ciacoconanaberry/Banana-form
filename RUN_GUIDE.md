# GForm Runtime - Local Execution Guide

This guide provides step-by-step instructions to run the GForm Runtime MVP on your local machine.

## Prerequisites
- **Python 3.10+**: For backend services.
- **Flutter SDK**: For the web frontend (Installed in `~/development/flutter`).
- **Chrome Browser**: To run the Flutter Web application.

---

## 1. Backend Setup (FastAPI)

The backend consists of two microservices managed in a Python monorepo.

### 1.1 Virtual Environment & Dependencies
Navigate to the backend directory, activate the virtual environment, and install dependencies:
```bash
cd 40-implementations/backend
# Activate virtual environment
source venv/bin/activate
# Install dependencies
pip install -r requirements.txt
pip install -e .
```

### 1.2 Start the Services
Open two terminal windows to run the services concurrently. **Ensure the virtual environment is activated in both.**

**Terminal 1: API Gateway (Port 8000)**
```bash
cd 40-implementations/backend
source venv/bin/activate
export PYTHONPATH=$PYTHONPATH:$(pwd)/libs/py/core/src:$(pwd)/libs/py/contracts/src
uvicorn apps.fastapi.api_gateway.src.api_gateway.main:app --reload --port 8000
```

**Terminal 2: GForm Integrator (Port 8001)**
```bash
cd 40-implementations/backend
source venv/bin/activate
uvicorn apps.fastapi.svc_gform_integrator.src.svc_gform_integrator.main:app --reload --port 8001
```

---

## 2. Frontend Setup (Flutter Web)

### 2.1 Prepare Environment
If you just installed Flutter, ensure your path is updated:
```bash
source ~/.bashrc
```

### 2.2 Generate Models (Required)
The contract models use code generation and MUST be built first:
```bash
cd 40-implementations/frontend/packages/contracts
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2.3 Fetch Dependencies & Run
Navigate to the surveyor application and run it:
```bash
cd 40-implementations/frontend/apps/surveyor_webapp
flutter pub get
flutter run -d chrome
```
*If Chrome is not available, you can run in a local web server:*
`flutter run -d web-server --web-port 8080`

---

## 3. Test Credentials

Use the following credentials to log in to the Surveyor WebApp:

- **Username**: `jaja`
- **Password**: `jakarta`
- **Google Form URL**: `https://docs.google.com/forms/d/e/1FAIpQLSe6iGOEcCkVCWzr0NYZKY50t8TZNtP79UeTWRkAsTLqdhnbQw/formResponse`

---

## Troubleshooting

### Virtual Environment
If `uvicorn` is not found, ensure you ran `source venv/bin/activate`.

### Backend Imports
If you see `ModuleNotFoundError` for `core` or `contracts` libs, ensure your `PYTHONPATH` is set correctly as shown in the startup commands above.

### Flutter Build Errors
If the frontend fails to build, ensure you ran the `build_runner` step in the `packages/contracts` directory first.
