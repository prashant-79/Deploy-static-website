resource "aws_s3_bucket" "new_bucket" {
    bucket = var.bucket_name


    tags = {
        Name        = "new bucket"
        Environment = "Development"
    }
}

resource "aws_s3_bucket_ownership_controls" "bucket_owner" {
  bucket = aws_s3_bucket.new_bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_public_access_block" "new_bucket_public" {
  bucket = aws_s3_bucket.new_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "acl_public" {
  depends_on = [
    aws_s3_bucket_ownership_controls.bucket_owner,
    aws_s3_bucket_public_access_block.new_bucket_public,
  ]

  bucket = aws_s3_bucket.new_bucket.id
  acl    = "public-read"
}

resource "aws_s3_object" "index" {
    bucket = aws_s3_bucket.new_bucket.id
    key  = "index.html"
    source = "index.html"
    acl = "public-read"
    content_type = "text/html"
}

resource "aws_s3_object" "error" {
    bucket = aws_s3_bucket.new_bucket.id
    key  = "error.html"
    source = "error.html"
    acl = "public-read"
    content_type = "text/html"
}

resource "aws_s3_object" "profile" {
    bucket = aws_s3_bucket.new_bucket.id
    key  = "profile.png"
    source = "profile.png"
    acl = "public-read"
    content_type = "image/png"
}

resource "aws_s3_bucket_website_configuration" "static_website" {
  bucket = aws_s3_bucket.new_bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }

  depends_on = [ aws_s3_bucket_acl.acl_public ]
}