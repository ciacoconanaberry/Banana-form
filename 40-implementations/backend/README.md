# GForm Runtime Backend

This is the backend monorepo for the GForm Runtime system.

## Structure
- `apps/fastapi/`: FastAPI microservices.
    - `api-gateway/`: Primary entry point and auth handler.
    - `svc-gform-integrator/`: Google Forms submission handler.
- `libs/py/`: Shared Python libraries.
    - `core/`: Logging, Config, and Security.
    - `contracts/`: Pydantic models from `30-contract/`.

## Local Development
1. Install dependencies:
   ```bash
   pip install -e .
   ```
2. Run API Gateway:
   ```bash
   uvicorn apps.fastapi.api_gateway.src.api_gateway.main:app --reload --port 8000
   ```
3. Run Integrator Service:
   ```bash
   uvicorn apps.fastapi.svc_gform_integrator.src.svc_gform_integrator.main:app --reload --port 8001
   ```
