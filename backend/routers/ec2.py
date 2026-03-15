from fastapi import APIRouter
import boto3

router = APIRouter(prefix="/ec2", tags=["EC2"])


# -----------------------------
# GET ALL AWS REGIONS
# -----------------------------

@router.get("/regions")
def get_regions():

    ec2 = boto3.client("ec2", region_name="us-east-1")

    response = ec2.describe_regions()

    regions = []

    for region in response["Regions"]:
        regions.append(region["RegionName"])

    return {
        "total_regions": len(regions),
        "regions": regions
    }


# -----------------------------
# INSTANCES IN DEFAULT REGION
# -----------------------------

@router.get("/instances")
def get_instances():

    ec2 = boto3.client("ec2")

    instances = []

    response = ec2.describe_instances()

    for reservation in response["Reservations"]:
        for instance in reservation["Instances"]:

            instances.append({
                "instance_id": instance["InstanceId"],
                "instance_type": instance["InstanceType"],
                "state": instance["State"]["Name"],
                "launch_time": str(instance["LaunchTime"])
            })

    return {"instances": instances}


# -----------------------------
# INSTANCES BY REGION
# -----------------------------

@router.get("/instances/{region}")
def instances_by_region(region: str):

    ec2 = boto3.client("ec2", region_name=region)

    instances = []

    response = ec2.describe_instances()

    for reservation in response["Reservations"]:
        for instance in reservation["Instances"]:

            instances.append({
                "instance_id": instance["InstanceId"],
                "instance_type": instance["InstanceType"],
                "state": instance["State"]["Name"],
                "launch_time": str(instance["LaunchTime"])
            })

    return {
        "region": region,
        "instances": instances
    }


# -----------------------------
# GLOBAL INVENTORY
# -----------------------------

@router.get("/global-inventory")
def global_inventory():

    ec2 = boto3.client("ec2", region_name="us-east-1")

    regions_response = ec2.describe_regions()

    result = {}

    for region in regions_response["Regions"]:

        region_name = region["RegionName"]

        ec2_region = boto3.client("ec2", region_name=region_name)

        response = ec2_region.describe_instances()

        count = 0

        for reservation in response["Reservations"]:
            count += len(reservation["Instances"])

        result[region_name] = count

    return {
        "global_inventory": result
    }
