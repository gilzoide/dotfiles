#!/bin/sh
CACHE_PARAMETER_GROUP_NAME="$1"
if [[ -z "$CACHE_PARAMETER_GROUP_NAME" ]]; then
  echo "USAGE: $0 CACHE_PARAMETER_GROUP_NAME"
  exit 1
fi

aws elasticache describe-cache-parameters \
    --cache-parameter-group-name "$CACHE_PARAMETER_GROUP_NAME" \
    --source user \
    --query 'Parameters[*].{Name:ParameterName,Value:ParameterValue,ChangeType:ChangeType}' \
    --output table
