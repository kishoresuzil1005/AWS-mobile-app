from fastapi import APIRouter
import boto3

router = APIRouter(prefix="/services", tags=["Service History"])

@router.get("/history")
def service_history():

    cloudtrail = boto3.client("cloudtrail")

    events = cloudtrail.lookup_events(
        MaxResults=10
    )

    history = []

    for e in events["Events"]:

        history.append({
            "event": e["EventName"],
            "service": e["EventSource"],
            "time": e["EventTime"]
        })

    return history
