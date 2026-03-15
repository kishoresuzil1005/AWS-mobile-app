from fastapi import APIRouter
import boto3

router = APIRouter()

@router.post("/auto-termination")
def terminate_instance(instance_id: str, region: str):

    ec2 = boto3.client("ec2", region_name=region)

    ec2.terminate_instances(InstanceIds=[instance_id])

    return {
        "message": "Instance terminated",
        "instance_id": instance_id
    }
