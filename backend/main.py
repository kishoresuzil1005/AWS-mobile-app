from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from routers.cost_explorer import router as cost_router
from routers.ec2.ec2 import router as ec2_router
from routers.service_summary import router as service_router
from routers.service_history import router as history_router
app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(ec2_router)
app.include_router(cost_router)
app.include_router(history_router)
app.include_router(service_router)
@app.get("/")
def home():
    return {"message": "Cloud FinOps API"}
