from datetime import datetime
from enum import Enum
from typing import Dict, Optional, List
from pydantic import BaseModel, Field, UUID4, HttpUrl

class SubmissionStatus(str, Enum):
    PENDING = "pending"
    SYNCING = "syncing"
    SYNCED = "synced"
    FAILED = "failed"

class FieldType(str, Enum):
    SHORT_ANSWER = "shortAnswer"
    DATE = "date"
    TIME = "time"
    SELECTION = "selection"
    QR_SCAN = "qrScan"

class User(BaseModel):
    username: str = Field(..., description="Unique username of the surveyor")
    name: str = Field(..., description="Full name of the surveyor")
    role: str = Field("surveyor", description="Functional role in the system")

class OfflineSubmission(BaseModel):
    id: UUID4 = Field(..., description="Unique identifier for the submission")
    form_code: str = Field(..., description="Target Google Forms URL")
    form_data: Dict[str, str] = Field(..., description="Key-value pairs of entry IDs and values")
    timestamp: datetime = Field(default_factory=datetime.utcnow, description="Time of creation")
    retry_count: int = Field(0, ge=0, description="Number of failed sync attempts")
    status: SubmissionStatus = Field(SubmissionStatus.PENDING, description="Current sync status")
    user: Optional[str] = Field(None, description="Username of the creator")
