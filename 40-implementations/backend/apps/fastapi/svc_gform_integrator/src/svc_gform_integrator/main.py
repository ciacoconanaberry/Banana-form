import httpx
import logging
import asyncio
from fastapi import FastAPI, HTTPException
from typing import Dict

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger("gform_integrator")

app = FastAPI(title="GForm Integrator Service")

@app.get("/health")
async def health_check():
    return {"status": "healthy"}

@app.post("/integrate")
async def integrate_form(payload: dict):
    """
    Handle actual submission to Google Forms.
    Handles multi-page logic and date/time field splitting.
    """
    form_url = payload.get("form_url")
    form_data = payload.get("form_data", {})

    if not form_url:
        raise HTTPException(status_code=400, detail="Missing form_url")

    logger.info(f"Integrating form submission for URL: {form_url}")

    try:
        # Prepare data for submission
        submission_data = {}
        
        for key, value in form_data.items():
            # Handle Date fields (YYYY-MM-DD)
            if key == "entry.1793182708" and "-" in value:
                try:
                    y, m, d = value.split("-")
                    submission_data[f"{key}_year"] = y
                    submission_data[f"{key}_month"] = str(int(m))
                    submission_data[f"{key}_day"] = str(int(d))
                except Exception as e:
                    logger.warning(f"Failed to split date {value}: {e}")
                    submission_data[key] = value
            # Handle Time fields (HH:MM)
            elif key == "entry.1025273679" and ":" in value:
                try:
                    h, minute = value.split(":")
                    submission_data[f"{key}_hour"] = str(int(h))
                    submission_data[f"{key}_minute"] = str(int(minute))
                except Exception as e:
                    logger.warning(f"Failed to split time {value}: {e}")
                    submission_data[key] = value
            else:
                submission_data[key] = value

        # Add required hidden fields for multi-page Google Forms
        submission_data["fvv"] = "1"
        submission_data["pageHistory"] = "0,1"
        submission_data["draftResponse"] = "[]"
        submission_data["fbzx"] = "-1904251912803270842" # Example from reference
        submission_data["submit"] = "Kirim"

        logger.info(f"Final submission data: {submission_data}")

        async with httpx.AsyncClient() as client:
            # Step 1: Optional navigation as per reference (sometimes needed to clear session)
            # For simplicity, we'll try a single POST first with follow_redirects
            # If that fails, we can implement the 2-step process.
            
            response = await client.post(
                form_url,
                data=submission_data,
                headers={'Content-Type': 'application/x-www-form-urlencoded'},
                follow_redirects=True,
                timeout=10.0
            )

            logger.info(f"Google Forms response status: {response.status_code}")
            
            # Check for success indicators in HTML response
            response_text = response.text.lower()
            success_keywords = ["terima kasih", "thank you", "submitted", "formresponse"]
            
            if response.status_code == 200 and any(keyword in response_text for keyword in success_keywords):
                return {
                    "status": "success",
                    "message": "Form submitted successfully to Google Forms",
                    "google_response_status": response.status_code
                }
            else:
                logger.warning(f"Submission might have failed. Status: {response.status_code}")
                return {
                    "status": "warning",
                    "message": "Submission sent but success not confirmed. Check Google Sheets.",
                    "status_code": response.status_code
                }

    except Exception as e:
        logger.error(f"Error during Google Form integration: {str(e)}")
        raise HTTPException(status_code=500, detail=f"Integration error: {str(e)}")
