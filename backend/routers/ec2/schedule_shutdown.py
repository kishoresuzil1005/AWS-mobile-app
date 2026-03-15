from fastapi import APIRouter
import boto3
import time

router = APIRouter()

@router.post("/schedule-shutdown")
def schedule_shutdown(instance_id: str, region: str, minutes: int):

    ec2 = boto3.client("ec2", region_name=region)

    time.sleep(minutes * 60)

    ec2.stop_instances(InstanceIds=[instance_id])

    return {
        "message": f"Instance stopped after {minutes} minutes"
    }
