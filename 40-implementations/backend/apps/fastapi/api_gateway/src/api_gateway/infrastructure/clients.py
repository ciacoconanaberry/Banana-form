import httpx
from typing import Dict

class GFormIntegratorClient:
    def __init__(self, base_url: str = "http://localhost:8001"):
        self.base_url = base_url

    async def submit_to_google_forms(self, form_data: Dict[str, str], form_url: str):
        async with httpx.AsyncClient() as client:
            response = await client.post(
                f"{self.base_url}/integrate",
                json={
                    "form_url": form_url,
                    "form_data": form_data
                }
            )
            response.raise_for_status()
            return response.json()
