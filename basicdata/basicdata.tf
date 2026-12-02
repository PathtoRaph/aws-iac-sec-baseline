# This is my first mockup of data that might be used in a commercial business use case.
resource "aws_s3_bucket" "mockcommercialdataseignon" {
  bucket = "mock-commercial-data-seignon"
}

resource "aws_s3_bucket_public_access_block" "commercial_mock_data" {
  # Notice I fixed the reference below to match the local name above
  bucket                  = aws_s3_bucket.mockcommercialdataseignon.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}