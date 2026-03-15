import boto3
from fastapi import APIRouter, Query
from datetime import datetime, timedelta

router = APIRouter()

@router.get("/idle-instances")
def idle_instances(
    region: str = Query(..., description="AWS region"),
    instance_id: str | None = Query(None, description="Filter by EC2 instance ID"),
    cpu_threshold: float = Query(5, description="CPU usage threshold %"),
    hours: int = Query(1, description="Lookback time in hours")
):

    ec2 = boto3.client("ec2", region_name=region)
    cloudwatch = boto3.client("cloudwatch", region_name=region)

    result = []

    response = ec2.describe_instances()

    for reservation in response["Reservations"]:
        for instance in reservation["Instances"]:

            if instance["State"]["Name"] != "running":
                continue

            iid = instance["InstanceId"]

            # Instance filter
            if instance_id and iid != instance_id:
                continue

            metrics = cloudwatch.get_metric_statistics(
                Namespace="AWS/EC2",
                MetricName="CPUUtilization",
                Dimensions=[{"Name": "InstanceId", "Value": iid}],
                StartTime=datetime.utcnow() - timedelta(hours=hours),
                EndTime=datetime.utcnow(),
                Period=3600,
                Statistics=["Average"]
            )

            if metrics["Datapoints"]:

                cpu = metrics["Datapoints"][0]["Average"]

                if cpu < cpu_threshold:
                    result.append({
                        "instance_id": iid,
                        "cpu_usage": round(cpu, 2),
                        "region": region
                    })

    return {
        "region": region,
        "instance_filter": instance_id,
        "cpu_threshold": cpu_threshold,
        "lookback_hours": hours,
        "idle_instances": result
    }
