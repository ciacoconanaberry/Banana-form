from fastapi import APIRouter, Depends, HTTPException
from datetime import datetime
from contracts.api_models import LoginRequest, TokenResponse, FormSubmission, SubmitResponse, ErrorResponse
from ..application.service import AuthService, FormService
from ..infrastructure.clients import GFormIntegratorClient

router = APIRouter()
auth_service = AuthService()
form_service = FormService(integrator_client=GFormIntegratorClient())

@router.post("/auth/login", response_model=TokenResponse)
async def login(request: LoginRequest):
    user = auth_service.authenticate(request.username, request.password)
    if not user:
        raise HTTPException(status_code=401, detail="Invalid username or password")
    
    token = auth_service.create_access_token(user, request.form_code)
    
    return {
        "status": "success",
        "data": {
            "token": token,
            "username": user.username,
            "form_url": request.form_code,
            "expires_in": 86400
        }
    }

@router.post("/forms/submit", response_model=SubmitResponse)
async def submit_form(request: FormSubmission):
    # For MVP, we'll assume the form_code is validated in the request model
    result = await form_service.process_submission(request.form_data, request.form_code)
    
    return {
        "status": result.get("status", "success"),
        "data": {
            "message": result.get("message", "Form processed."),
            "timestamp": datetime.utcnow().isoformat(),
            "submission_id": result.get("submission_id", "gen-uuid-v4")
        }
    }
