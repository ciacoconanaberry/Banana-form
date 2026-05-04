from pydantic import BaseModel, Field
from typing import Optional

class User(BaseModel):
    username: str
    name: str
    role: str = "surveyor"
    password_hash: Optional[str] = None
