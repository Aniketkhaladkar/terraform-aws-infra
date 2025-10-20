#!/usr/bin/env bash
set -euo pipefail

BUCKET="$1"
TABLE="$2"
REGION="${3:-us-east-1}"

echo "Creating S3 bucket ${BUCKET} and DynamoDB table ${TABLE} in ${REGION}..."

aws s3api create-bucket --bucket "${BUCKET}" --region "${REGION}"   --create-bucket-configuration LocationConstraint="${REGION}" || true

aws s3api put-bucket-versioning --bucket "${BUCKET}" --versioning-configuration Status=Enabled

aws s3api put-bucket-encryption --bucket "${BUCKET}" --server-side-encryption-configuration '{
  "Rules": [ { "ApplyServerSideEncryptionByDefault": { "SSEAlgorithm": "AES256" } } ]
}'

aws dynamodb create-table   --table-name "${TABLE}"   --attribute-definitions AttributeName=LockID,AttributeType=S   --key-schema AttributeName=LockID,KeyType=HASH   --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5   --region "${REGION}" || true

echo "Bootstrap complete."
