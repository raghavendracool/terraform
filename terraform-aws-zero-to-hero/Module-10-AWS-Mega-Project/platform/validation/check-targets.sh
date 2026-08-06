#!/usr/bin/env bash
set -euo pipefail

ASG_NAME="$(terraform output -raw autoscaling_group_name)"

aws autoscaling describe-auto-scaling-groups \
  --auto-scaling-group-names "$ASG_NAME" \
  --query "AutoScalingGroups[0].{
    Min:MinSize,
    Desired:DesiredCapacity,
    Max:MaxSize,
    Instances:Instances[].{Id:InstanceId,Health:HealthStatus,Lifecycle:LifecycleState}
  }" \
  --output table
