from fastapi import APIRouter
import boto3

router = APIRouter(prefix="/services", tags=["Services"])

@router.get("/summary")
def service_summary():

    ec2 = boto3.client("ec2")
    ecs = boto3.client("ecs")
    rds = boto3.client("rds")
    s3 = boto3.client("s3")

    ec2_instances = ec2.describe_instances()

    ec2_count = sum(
        len(r["Instances"])
        for r in ec2_instances["Reservations"]
    )

    ecs_clusters = ecs.list_clusters()
    rds_instances = rds.describe_db_instances()
    buckets = s3.list_buckets()

    return {

        "ec2": ec2_count,
        "ecs": len(ecs_clusters["clusterArns"]),
        "rds": len(rds_instances["DBInstances"]),
        "s3": len(buckets["Buckets"])
    }
