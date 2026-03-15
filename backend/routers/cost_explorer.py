from fastapi import APIRouter
import boto3
from datetime import date

router = APIRouter(prefix="/cost", tags=["Cost Explorer"])

@router.get("/daily")
def get_daily_cost():

    ce = boto3.client("ce")

    today = date.today()
    start = today.replace(day=1)

    response = ce.get_cost_and_usage(
        TimePeriod={
            'Start': str(start),
            'End': str(today)
        },
        Granularity='DAILY',
        Metrics=['UnblendedCost']
    )

    data = []

    for day in response['ResultsByTime']:
        data.append({
            "date": day['TimePeriod']['Start'],
            "cost": float(day['Total']['UnblendedCost']['Amount'])
        })

    return {
        "daily_cost": data
    }
