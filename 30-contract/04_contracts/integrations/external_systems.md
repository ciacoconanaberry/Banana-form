# External Systems Integration

## Google Forms (Primary Backend)
- **Role**: Final destination for all survey data.
- **Protocol**: HTTP POST (standard web form submission).
- **Endpoint**: `https://docs.google.com/forms/d/e/{FORM_ID}/formResponse`.
- **Content-Type**: `application/x-www-form-urlencoded`.

### Data Transformation Requirements
The API Gateway must transform the JSON payload from the Surveyor App into a flat URL-encoded format:
- **JSON Input**: `{"entry.123": "Value1", "entry.456": "Value2"}`
- **URL-Encoded Output**: `entry.123=Value1&entry.456=Value2`

### Authentication
Google Forms `formResponse` endpoints are typically public if the "Required Login" option is disabled in Google Forms settings.
- **Constraint**: The API Gateway acts as the gatekeeper, ensuring only authorized surveyors can trigger the submission.

### Response Handling
- **Success**: 200 OK or 302 Redirect (to success page).
- **Failure**: 400 Bad Request (missing required fields) or 404 Not Found (invalid form ID).
