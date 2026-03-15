from fastapi import APIRouter, Query
import boto3
from datetime import datetime, timedelta

router = APIRouter()

ec2 = boto3.client("ec2")
cloudwatch = boto3.client("cloudwatch")

@router.get("/rightsize-recommendations")
def rightsizing(
        region: str = Query(..., description="AWS region")):

    recommendations = []

    response = ec2.describe_instances()

    for reservation in response["Reservations"]:
        for instance in reservation["Instances"]:

            if instance["State"]["Name"] != "running":
                continue

            instance_id = instance["InstanceId"]

            metrics = cloudwatch.get_metric_statistics(
                Namespace="AWS/EC2",
                MetricName="CPUUtilization",
                Dimensions=[{"Name": "InstanceId", "Value": instance_id}],
                StartTime=datetime.utcnow() - timedelta(hours=24),
                EndTime=datetime.utcnow(),
                Period=86400,
                Statistics=["Average"]
            )

            if metrics["Datapoints"]:

                cpu = metrics["Datapoints"][0]["Average"]

                if cpu < 20:
                    recommendations.append({
                        "instance_id": instance_id,
                        "current_type": instance["InstanceType"],
                        "recommendation": "Consider smaller instance",
                        "avg_cpu": cpu
                    })

    return {"recommendations": recommendations}
