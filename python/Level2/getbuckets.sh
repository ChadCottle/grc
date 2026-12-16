#!/usr/bin/env bash

# Fetch all bucket names
buckets=$(aws s3api list-buckets --query "Buckets[].Name" --output text)

# Build a JSON array of bucket names and their encryption configs
for bucket in $buckets; do
  # Query encryption rules; fallback to null if an error/access denied occurs
  encryption=$(aws s3api get-bucket-encryption \
    --bucket "$bucket" \
    --query "ServerSideEncryptionConfiguration.Rules" \
    --output json 2>/dev/null || echo "null")

  jq -n \
    --arg name "$bucket" \
    --argjson enc "$encryption" \
    '{BucketName: $name, EncryptionRules: $enc}'
done | jq -s '.' > buckets.json

echo "Saved s3 bucket report to buckets.json"