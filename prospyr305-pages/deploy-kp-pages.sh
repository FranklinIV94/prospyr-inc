#!/bin/bash
# Prospyr 305 — Knowledge Panel Pages Deployment Script
# Run this on a machine with AWS credentials configured
# 
# Prerequisites:
#   - AWS CLI installed and configured (aws configure)
#   - S3 bucket name for prospyr305.com
#   - CloudFront distribution ID: E2N9SA6PBAK3LB
#
# Usage:
#   AWS_ACCESS_KEY_ID=xxx AWS_SECRET_ACCESS_KEY=xxx bash deploy-kp-pages.sh

set -e

# CONFIG — Update these if needed
S3_BUCKET=""  # ← FILL IN THE S3 BUCKET NAME
CF_DIST_ID="E2N9SA6PBAK3LB"
REGION="us-east-1"
PAGES_DIR="$(dirname "$0")"

if [ -z "$S3_BUCKET" ]; then
  echo "ERROR: Set S3_BUCKET variable at the top of this script"
  echo "To find your bucket, run: aws s3 ls | grep prospyr"
  exit 1
fi

echo "=== Deploying Knowledge Panel pages to prospyr305.com ==="
echo "S3 Bucket: $S3_BUCKET"
echo "CloudFront Distribution: $CF_DIST_ID"
echo ""

# 1. Upload new pages
echo "[1/3] Uploading pages to S3..."

aws s3 cp "$PAGES_DIR/about.html" "s3://$S3_BUCKET/about.html" \
  --content-type "text/html" --cache-control "max-age=3600" --region "$REGION"

aws s3 cp "$PAGES_DIR/press.html" "s3://$S3_BUCKET/press.html" \
  --content-type "text/html" --cache-control "max-age=3600" --region "$REGION"

# Create blog directory
aws s3 cp "$PAGES_DIR/blog/index.html" "s3://$S3_BUCKET/blog/index.html" \
  --content-type "text/html" --cache-control "max-age=3600" --region "$REGION"

aws s3 cp "$PAGES_DIR/blog/mcp-five-tier-safety.html" "s3://$S3_BUCKET/blog/mcp-five-tier-safety.html" \
  --content-type "text/html" --cache-control "max-age=3600" --region "$REGION"

# 2. Upload schema.org updated JSON-LD (for embedding in existing index.html)
echo "[2/3] Uploading schema-org-updated.json..."
aws s3 cp "$PAGES_DIR/schema-org-updated.json" "s3://$S3_BUCKET/schema-org-updated.json" \
  --content-type "application/ld+json" --cache-control "max-age=3600" --region "$REGION"

# 3. Invalidate CloudFront cache
echo "[3/3] Invalidating CloudFront cache..."
aws cloudfront create-invalidation \
  --distribution-id "$CF_DIST_ID" \
  --paths "/*" \
  --region "$REGION"

echo ""
echo "=== Deployment complete! ==="
echo "New pages live at:"
echo "  https://prospyr305.com/about"
echo "  https://prospyr305.com/press"
echo "  https://prospyr305.com/blog"
echo "  https://prospyr305.com/blog/mcp-five-tier-safety"
echo ""
echo "IMPORTANT: Also update the schema.org JSON-LD in the homepage"
echo "  — Replace the empty sameAs array with the one in schema-org-updated.json"
echo "  — Add the Person schema block to the homepage"
echo "  — This requires editing the Next.js source and rebuilding"
echo ""
echo "Verification commands:"
echo "  curl -s https://prospyr305.com/about | grep 'sameAs'"
echo "  curl -s https://prospyr305.com/about | grep 'Person'"
echo "  curl -s https://prospyr305.com/blog/mcp-five-tier-safety | grep 'Article'"
echo "  Google Rich Results Test: https://search.google.com/test/rich-results"