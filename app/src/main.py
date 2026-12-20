from fastapi import FastAPI

app = FastAPI(title="Azure FinOps Telemetry API", version="1.0.0")

@app.get("/health")
def health():
    return {"status": "healthy", "domain": "finops"}

@app.get("/api/v1/recommendations")
def recommendations():
    return {
        "idle_vms_detected": 3,
        "estimated_monthly_savings_usd": 420.50,
        "storage_lifecycle_tiering": "enabled"
    }
