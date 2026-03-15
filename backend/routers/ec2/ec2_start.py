from fastapi import APIRouter
import boto3

router = APIRouter()

@router.post("/start-instance")
def start_instance(instance_id: str, region: str):

    ec2 = boto3.client("ec2", region_name=region)

    ec2.start_instances(InstanceIds=[instance_id])

    return {
        "message": "Instance starting",
        "instance_id": instance_id,
        "region": region
    }
