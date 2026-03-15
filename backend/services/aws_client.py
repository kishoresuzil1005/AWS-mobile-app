import boto3

ec2_client = boto3.client("ec2")
ce_client = boto3.client("ce")
cloudwatch_client = boto3.client("cloudwatch")
