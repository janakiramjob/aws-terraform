"""
Scans EBS volumes in the current region and deletes any volume that is:
  - in the "available" state (i.e. not attached to any instance), and
  - smaller than the configured size threshold (default: 1 GiB).

Triggered on a recurring schedule by an EventBridge rule. Intended to clean
up small, unattached, leftover volumes that otherwise accrue cost.
"""
import logging
import os

import boto3

logger = logging.getLogger()
logger.setLevel(os.environ.get("LOG_LEVEL", "INFO"))

ec2_client = boto3.client("ec2")

# Volumes at or above this size (in GiB) are left alone.
SIZE_THRESHOLD_GIB = int(os.environ.get("VOLUME_SIZE_THRESHOLD_GIB", "1"))


def _find_small_available_volumes():
    paginator = ec2_client.get_paginator("describe_volumes")
    page_iterator = paginator.paginate(
        Filters=[{"Name": "status", "Values": ["available"]}]
    )

    for page in page_iterator:
        for volume in page.get("Volumes", []):
            if volume["Size"] < SIZE_THRESHOLD_GIB:
                yield volume


def lambda_handler(event, context):
    deleted = []
    failed = []

    for volume in _find_small_available_volumes():
        volume_id = volume["VolumeId"]
        try:
            ec2_client.delete_volume(VolumeId=volume_id)
            logger.info("Deleted volume %s (size=%sGiB)", volume_id, volume["Size"])
            deleted.append(volume_id)
        except Exception:
            logger.exception("Failed to delete volume %s", volume_id)
            failed.append(volume_id)

    result = {"deleted_volumes": deleted, "failed_volumes": failed}
    logger.info("Run complete: %s", result)
    return result
