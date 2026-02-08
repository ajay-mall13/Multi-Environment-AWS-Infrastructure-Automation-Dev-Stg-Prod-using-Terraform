# S3 Bucket Configuration
resource "aws_s3_bucket" "main" {
  bucket = "${var.env}-${var.bucket_name}"

  tags = {
    Name        =  "${var.env}-${var.bucket_name}" 
    Environment = var.env 
  }
}

