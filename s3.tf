resource "aws_s3_bucket" "app_bucket" {
bucket = "${var.project_name}-bucket-${random_id.bucket_suffix.hex}"
tags = { Name = "${var.project_name}-bucket" }
}


resource "random_id" "bucket_suffix" {
byte_length = 4
}


resource "aws_s3_bucket_versioning" "versioning" {
bucket = aws_s3_bucket.app_bucket.id


versioning_configuration {
status = "Enabled"
}
}