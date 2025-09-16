resource "aws_s3_bucket" "mybucket" {
  bucket = var.myBucketName
} 

resource "aws_s3_bucket_ownership_controls" "myowner" {
  bucket = aws_s3_bucket.mybucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.mybucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = ["s3:GetObject"]
        Resource  = "${aws_s3_bucket.mybucket.arn}/*"
      }
    ]
  })
}


resource "aws_s3_bucket_public_access_block" "myaccess" {
  bucket = aws_s3_bucket.mybucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "example" {
  depends_on = [
    aws_s3_bucket_ownership_controls.myowner,
    aws_s3_bucket_public_access_block.myaccess,
  ]

  bucket = aws_s3_bucket.mybucket.id
  acl    = "public-read"
}

resource "aws_s3_object" "index"{
  bucket = aws_s3_bucket.mybucket.id
  key = "index.html"
  source = "./index.html"
  acl = "private"
  content_type = "text/html"
}

resource "aws_s3_object" "error"{
  bucket = aws_s3_bucket.mybucket.id
  key = "error.html"
  source = "./error.html"
  acl = "private"
  content_type = "text/html"
}

resource "aws_s3_object" "profile"{
  bucket = aws_s3_bucket.mybucket.id
  key = "profile.png"
  source = "./profile.png"
  acl = "public-read"
}


resource "aws_s3_bucket_website_configuration" "myWebsite" {
  bucket = aws_s3_bucket.mybucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }

  depends_on = [ aws_s3_bucket_acl.example ]
}