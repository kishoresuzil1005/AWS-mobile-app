from fastapi import APIRouter
import boto3

router = APIRouter()

@router.post("/stop-instance")
def stop_instance(instance_id: str, region: str):

    ec2 = boto3.client("ec2", region_name=region)

    ec2.stop_instances(InstanceIds=[instance_id])

    return {
        "message": "Instance stopping",
        "instance_id": instance_id,
        "region": region
    }
