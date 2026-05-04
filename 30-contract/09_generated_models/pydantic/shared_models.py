from pydantic import BaseModel, Field

class HealthStatus(BaseModel):
    status: str = Field("healthy", description="Status of the API Gateway")

class PaginationInfo(BaseModel):
    total_count: int
    page: int
    per_page: int
    has_more: bool
