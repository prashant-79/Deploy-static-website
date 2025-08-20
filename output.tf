output "bucket_endpoint" {
  value = aws_s3_bucket.new_bucket.bucket_domain_name
}