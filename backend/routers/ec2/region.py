import boto3
from fastapi import APIRouter

router = APIRouter()

@router.get("/regions")
def get_regions():

    ec2 = boto3.client("ec2", region_name="us-east-1")

    response = ec2.describe_regions(AllRegions=True)

    regions = [r["RegionName"] for r in response["Regions"]]

    return {
        "total_regions": len(regions),
        "regions": sorted(regions)
    }
