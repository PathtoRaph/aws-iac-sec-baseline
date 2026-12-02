# 1. THE FINANCIAL DATA BUCKET, separate bucket for actual financial data
resource "aws_s3_bucket" "financialmockdataseignon" {
  bucket = "financial-mock-data-bucket-seignon"
}

#Blocks to protect Financial S3 Bucket
resource "aws_s3_bucket_public_access_block" "financial_mock_data" {
  bucket                  = aws_s3_bucket.financialmockdataseignon.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# 2. THE CLOUDTRAIL LOG BUCKET (Where the audit logs go)
resource "aws_s3_bucket" "financial_cloudtrail_logs" {
  bucket        = "financial-cloudtrail-logs-bucket"
  force_destroy = true
}
# ... (Keep your IAM policy and CloudTrail trail blocks below this)


# 3. Separate S3 bucket for CloudTrail logs so it doesn't reuse the financial data bucket
resource "aws_s3_bucket" "financialcloudtraillogs" {
  bucket        = "financialcloudtraillogsbucket"
  force_destroy = true # Helpful for lab cleanup in Floci
}

# 4. Bucket policy allowing CloudTrail to write logs regarding financial data
data "aws_iam_policy_document" "cloudtrail_bucket_policy" {
  statement {
    sid    = "AWSCloudTrailAclCheck"
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["cloudtrail.amazonaws.com"]
    }
    actions   = ["s3:GetBucketAcl"]
    resources = [aws_s3_bucket.financialcloudtraillogs.arn]
  }

  statement {
    sid    = "AWSCloudTrailWrite"
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["cloudtrail.amazonaws.com"]
    }
    actions   = ["s3:PutObject"]
    # Note the /finances/ prefix matches the s3_key_prefix below
    resources = ["${aws_s3_bucket.financialcloudtraillogs.arn}/finances/AWSLogs/*"]
    condition {
      test     = "StringEquals"
      variable = "s3:x-amz-acl"
      values   = ["bucket-owner-full-control"]
    }
  }
}

resource "aws_s3_bucket_policy" "cloudtrail_bucket_policy" {
  bucket = aws_s3_bucket.financialcloudtraillogs.id
  policy = data.aws_iam_policy_document.cloudtrail_bucket_policy.json
}

# 5. The CloudTrail trail itself
resource "aws_cloudtrail" "financial_trail" {
  name                          = "financial-trail"
  s3_bucket_name                = aws_s3_bucket.financialcloudtraillogs.id
  s3_key_prefix                 = "finances" # Creates the /finances/ folder
  include_global_service_events = false
  enable_log_file_validation    = true # This is a compliance best practice

  depends_on = [aws_s3_bucket_policy.cloudtrail_bucket_policy]
}