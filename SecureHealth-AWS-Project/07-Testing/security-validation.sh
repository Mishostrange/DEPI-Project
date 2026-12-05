#!/bin/bash

set -e
export AWS_DEFAULT_REGION=eu-north-1
export AWS_PAGER=""
: "${API_RESOURCE_ID:?Set API_RESOURCE_ID before running}"
: "${CONFIDENTIAL_KEY_ID:?Set CONFIDENTIAL_KEY_ID before running}"
: "${GUARDDUTY_DETECTOR_ID:?Set GUARDDUTY_DETECTOR_ID before running}"
: "${INFRA_KEY_ID:?Set INFRA_KEY_ID before running}"
: "${RESTRICTED_KEY_ID:?Set RESTRICTED_KEY_ID before running}"
: "${REST_API_ID:?Set REST_API_ID before running}"

echo "=== SecureHealth Security Validation ==="

echo "1. Confidential Bucket Public Access"
aws s3api get-public-access-block \
--bucket securehealth-confidential

echo "2. Restricted Bucket Public Access"
aws s3api get-public-access-block \
--bucket securehealth-restricted

echo "3. Confidential Bucket Encryption"
aws s3api get-bucket-encryption \
--bucket securehealth-confidential

echo "4. Restricted Bucket Encryption"
aws s3api get-bucket-encryption \
--bucket securehealth-restricted

echo "5. S3 Versioning"
aws s3api get-bucket-versioning \
--bucket securehealth-confidential

echo "6. KMS Key Rotation"
aws kms get-key-rotation-status \
--key-id "${CONFIDENTIAL_KEY_ID}"

aws kms get-key-rotation-status \
--key-id "${RESTRICTED_KEY_ID}"

aws kms get-key-rotation-status \
--key-id "${INFRA_KEY_ID}"

echo "7. RDS TLS Configuration"
aws rds describe-db-parameters \
--db-parameter-group-name securehealth-tls-group \
--query "Parameters[?ParameterName=='require_secure_transport']"

echo "8. Secrets Manager Rotation"
aws secretsmanager describe-secret \
--secret-id securehealth/prod/db-credentials \
--query 'RotationEnabled'

echo "9. API Gateway Protection"
aws apigateway get-method \
--rest-api-id "${REST_API_ID}" \
--resource-id "${API_RESOURCE_ID}" \
--http-method GET \
--query '{APIKeyRequired:apiKeyRequired,Authorization:authorizationType}'

echo "10. Macie Status"
aws macie2 get-macie-session \
--query status

echo "11. GuardDuty Status"
aws guardduty get-detector \
--detector-id "${GUARDDUTY_DETECTOR_ID}" \
--query Status

echo "=== Configuration Checks Completed ==="












