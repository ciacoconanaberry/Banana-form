# GForm Runtime Implementation Guide

This directory contains the core implementation of the GForm Runtime project. This guide provides detailed instructions on how to set up and run the entire application stack, including the microservices backend and the Flutter web frontend.

## Architecture Overview

The system is divided into two main layers:

1.  **Backend (Python/FastAPI)**:
    -   `svc_gform_integrator`: Responsible for scraping Google Form schemas and handling submissions to actual Google Forms. (Port 8001)
    -   `api_gateway`: The entry point for the frontend. Handles authentication (via `config.yaml`) and routes requests to the integrator. (Port 8000)
2.  **Frontend (Flutter Web)**:
    -   `surveyor_webapp`: The mobile-optimized web application for field data entry.
    -   `manager_webapp`: The administrative interface for form management and monitoring.

---

## 1. Backend Setup & Execution

The backend is built with FastAPI and uses a microservices approach.

### Prerequisites (Backend)
- Python 3.12 or later
- `pip` and `venv` (virtual environment)

### Setup Steps
1. Navigate to the backend directory:
   ```bash
   cd /media/ral/ExtData/coding/gform3/40-implementations/backend
   ```
2. Initialize and setup the environment (installs dependencies):
   ```bash
   ./run_backend.sh setup
   ```

### Execution
You can run the services individually or all at once:
- **Run All Services**: `./run_backend.sh all`
- **Run Api Gateway**: `./run_backend.sh gateway`
- **Run GForm Integrator**: `./run_backend.sh integrator`

The services will be available at:
- API Gateway: [http://localhost:8000](http://localhost:8000)
- Integrator: [http://localhost:8001](http://localhost:8001)

### Configuration
Backend authentication and settings are managed via `40-implementations/backend/apps/fastapi/api_gateway/config.yaml`.
Example `config.yaml`:
```yaml
users:
  surveyor1: "$2b$12$..." # bcrypt hash of the password
```

---

## 2. Frontend Setup & Execution

The frontend is a Flutter monorepo.

### Prerequisites (Frontend)
- Flutter SDK (latest stable)
- Chrome Browser (for web running)

### Setup Steps
1. Navigate to the frontend directory:
   ```bash
   cd /media/ral/ExtData/coding/gform3/40-implementations/frontend/
   ```
2. Fetch dependencies for all packages and apps:
   ```bash
   ./run_frontend.sh deps
   ```

### Execution
- **Run Surveyor WebApp**: `./run_frontend.sh surveyor`
- **Run Manager WebApp**: `./run_frontend.sh manager`

The applications will typically open in Chrome at [http://localhost:8080](http://localhost:8080) (port may vary based on Flutter's selection).

---

## 3. System Verification

To ensure everything is running correctly, you can check the health endpoints:

### Backend Health Checks
- **API Gateway**: [http://localhost:8000/health/live](http://localhost:8000/health/live)
- **GForm Integrator**: [http://localhost:8001/health/live](http://localhost:8001/health/live)

### Interactive Documentation (Swagger)
- **API Gateway Docs**: [http://localhost:8000/docs](http://localhost:8000/docs)
- **GForm Integrator Docs**: [http://localhost:8001/docs](http://localhost:8001/docs)

---

## 4. Troubleshooting

- **Import Errors**: If you encounter `ModuleNotFoundError`, ensure you are running the backend via `./run_backend.sh` which correctly handles the `PYTHONPATH`.
- **Port Conflicts**: Ensure ports 8000, 8001, and 8080 are not in use. The `run_*.sh` scripts automatically attempt to kill processes on these ports, but you can also do it manually:
  ```bash
  # Using fuser (recommended on Linux)
  fuser -k 8000/tcp
  fuser -k 8001/tcp
  fuser -k 8080/tcp

  # Using lsof (alternative)
  lsof -ti:8000 | xargs kill -9
  ```
- **CORS Issues**: The backend is configured to allow requests from common local development ports, but ensure your browser is not blocking cross-origin requests.

---

## 5. Manual Service Management

If you need to stop a service that is running in the background or on a specific port, use the following commands:

### Identify Process on Port
```bash
lsof -i :8000
```

### Stop Process on Port
```bash
# Force kill by port
fuser -k 8000/tcp

# Or find PID and kill
kill -9 <PID>
```

---

## 6. User Testing Guide

Follow these steps to test the entire workflow, from authentication to form submission.

### 6.1. Start the Backend
1. Open a terminal and navigate to the backend directory:
   ```bash
   cd /media/ral/ExtData/coding/gform3/40-implementations/backend
   ```
2. Start all microservices:
   ```bash
   ./run_backend.sh all
   ```
   *Verify: Both 'api_gateway' and 'svc_gform_integrator' should be running.*

### 6.2. Start the Frontend
1. Open a new terminal and navigate to the frontend directory:
   ```bash
   cd /media/ral/ExtData/coding/gform3/40-implementations/frontend
   ```
2. Start the Surveyor WebApp:
   ```bash
   ./run_frontend.sh surveyor
   ```
   *Verify: The app should open in your browser (usually at http://localhost:8080).*

### 6.3. Perform Test Workflow
1. **Login**:
   - **Username**: `surveyor1`
   - **Password**: `jajal`
   - **Google Form URL**: `https://docs.google.com/forms/d/e/1FAIpQLSe6iGOEcCkVCWzr0NYZKY50t8TZNtP79UeTWRkAsTLqdhnbQw/viewform?usp=header`
   - Click **Login**.
2. **Interact with Form**:
   - The system will scrape the Google Form and render it dynamically.
   - Fill in the required fields (e.g., QR data, multiple choice).
3. **Submit**:
   - Click **Submit**.
   - The frontend sends data to the `api_gateway`, which forwards it to `svc_gform_integrator` for actual submission to Google Forms.
   - *Verify: A success message should appear in the app.*

### 6.4. Verification
- Check the backend logs to see the submission request being processed.
- If possible, verify the entry has been recorded in the destination Google Sheet linked to the form.
