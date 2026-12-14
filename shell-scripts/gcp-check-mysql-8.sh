#!/bin/sh

if [ -z "$1" ]; then
  echo "Usage: $0 <ORG_ID> [DATABASE_VERSION_FILTER]"
  exit 1
fi

ORG_ID=$1
DATABASE_VERSION_FILTER=${2:-MYSQL_8_0*}

gcloud asset search-all-resources \
  --scope="organizations/$ORG_ID" \
  --asset-types="sqladmin.googleapis.com/Instance" \
  --read-mask="name,project,displayName,versionedResources" \
  --filter="versionedResources.resource.databaseVersion:$DATABASE_VERSION_FILTER" \
  --format="table(name, project, displayName, versionedResources.resource.databaseVersion)"
