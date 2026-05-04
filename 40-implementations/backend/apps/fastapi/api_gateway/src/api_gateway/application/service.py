import jwt
import logging
from datetime import datetime, timedelta
from typing import Optional, Dict
from ..domain.entities import User
from core.logging import get_logger
from ..infrastructure.clients import GFormIntegratorClient

logger = get_logger("auth_service")

SECRET_KEY = "super-secret-key-for-mvp"
ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_HOURS = 24

class AuthService:
    def __init__(self):
        # Mock user store as per PRD
        self.users = {
            "jaja": User(username="jaja", name="Jaja Surveyor", role="surveyor", password_hash="jakarta")
        }

    def authenticate(self, username: str, password: str) -> Optional[User]:
        logger.info(f"Authenticating user: {username}")
        user = self.users.get(username)
        if user:
            logger.info(f"User found, checking password for: {username}")
            if user.password_hash == password:
                logger.info(f"Login successful for: {username}")
                return user
            else:
                logger.error(f"Password mismatch for: {username}")
        else:
            logger.error(f"User not found: {username}")
        return None

    def create_access_token(self, user: User, form_url: str) -> str:
        expire = datetime.utcnow() + timedelta(hours=ACCESS_TOKEN_EXPIRE_HOURS)
        to_encode = {
            "sub": user.username,
            "name": user.name,
            "role": user.role,
            "form_url": form_url,
            "exp": expire
        }
        encoded_jwt = jwt.encode(to_encode, SECRET_KEY, algorithm=ALGORITHM)
        return encoded_jwt

class FormService:
    def __init__(self, integrator_client: GFormIntegratorClient):
        self.integrator_client = integrator_client

    async def process_submission(self, form_data: Dict[str, str], form_url: str) -> Dict:
        # TODO: Add transformation logic if needed here
        result = await self.integrator_client.submit_to_google_forms(form_data, form_url)
        return result
