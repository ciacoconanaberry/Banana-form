from datetime import datetime
from typing import Dict, List, Optional
from pydantic import BaseModel, Field, validator

class LoginRequest(BaseModel):
    username: str = Field(..., min_length=1)
    password: str = Field(..., min_length=1)
    form_code: str = Field(..., description="Full Google Forms formResponse URL")

    @validator('form_code')
    def validate_google_forms_url(cls, v):
        if not v.startswith('https://docs.google.com/forms/'):
            raise ValueError('Invalid Google Forms URL pattern')
        return v

class TokenData(BaseModel):
    token: str
    username: str
    form_url: str
    expires_in: int = 86400

class TokenResponse(BaseModel):
    status: str = "success"
    data: TokenData

class FormSubmission(BaseModel):
    form_data: Dict[str, str] = Field(..., description="Mapping of entry.XXXX to values")
    form_code: str = Field(..., description="The target Google Form URL")

class SubmitData(BaseModel):
    message: str
    timestamp: datetime
    submission_id: str

class SubmitResponse(BaseModel):
    status: str = "success"
    data: SubmitData

class ErrorDetail(BaseModel):
    code: str
    message: str
    details: Optional[List[Dict]] = None

class ErrorResponse(BaseModel):
    status: str = "error"
    error: ErrorDetail
