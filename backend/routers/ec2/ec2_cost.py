import boto3
from fastapi import APIRouter

router = APIRouter()

@router.get("/cost")
def ec2_cost(region: str):

    ce = boto3.client("ce", region_name="us-east-1")

    response = ce.get_cost_and_usage(
        TimePeriod={
            "Start": "2026-03-01",
            "End": "2026-03-08"
        },
        Granularity="DAILY",
        Metrics=["UnblendedCost"],
        Filter={
            "Dimensions": {
                "Key": "SERVICE",
                "Values": ["Amazon Elastic Compute Cloud - Compute"]
            }
        }
    )

    total = 0

    for day in response["ResultsByTime"]:
        total += float(day["Total"]["UnblendedCost"]["Amount"])

    return {
        "region": region,
        "ec2_cost_usd": round(total, 4)
    }
