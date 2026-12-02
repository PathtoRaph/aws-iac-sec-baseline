# Services used here (S3, KMS) are on the AWS HIPAA Eligible list.
# Eligibility is not a guarantee. Encryption and access controls are manual and must be enforced like below.

resource "aws_s3_bucket" "medicalmockdataphiseignon" {
  bucket = "medical-mock-phi-data-seignon"
}

resource "aws_s3_bucket_public_access_block" "medical_mock_phi" {
  bucket                  = aws_s3_bucket.medicalmockdataphiseignon.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}