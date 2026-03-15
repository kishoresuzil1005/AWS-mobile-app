from fastapi import APIRouter, Query
import boto3

router = APIRouter()

@router.get("/global-inventory")
def global_inventory(
        region: str = Query(None, description="Optional region filter"),
    instance_state: str = Query(None, description="running | stopped")
):

    ec2 = boto3.client("ec2", region_name="us-east-1")

    regions = ec2.describe_regions()["Regions"]

    inventory = {}

    for region in regions:

        region_name = region["RegionName"]

        regional_ec2 = boto3.client("ec2", region_name=region_name)

        response = regional_ec2.describe_instances()

        count = 0

        instances = []

        for reservation in response["Reservations"]:
            for instance in reservation["Instances"]:

                count += 1

                instances.append({
                    "instance_id": instance["InstanceId"],
                    "instance_type": instance["InstanceType"],
                    "state": instance["State"]["Name"]
                })

        inventory[region_name] = {
            "count": count,
            "instances": instances
        }

    return {
        "regions_scanned": len(regions),
        "inventory": inventory
    }
