from fastapi import APIRouter
import boto3

router = APIRouter()

ce = boto3.client("ce")

@router.get("/budget-guardrails")
def budget_guardrails():

    response = ce.get_cost_and_usage(
        TimePeriod={
            "Start": "2026-03-01",
            "End": "2026-03-31"
        },
        Granularity="MONTHLY",
        Metrics=["UnblendedCost"]
    )

    cost = float(response["ResultsByTime"][0]["Total"]["UnblendedCost"]["Amount"])

    budget_limit = 25

    return {
        "monthly_cost": cost,
        "budget_limit": budget_limit,
        "status": "OK" if cost < budget_limit else "Budget Exceeded"
    }
