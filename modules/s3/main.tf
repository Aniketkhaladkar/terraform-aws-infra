resource "random_id" "bucket_id" {
  byte_length = 4
}

resource "aws_s3_bucket" "this" {
  bucket = "${var.project_name}-artifacts-${random_id.bucket_id.hex}"
  acl    = "private"

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "aws:kms"
      }
    }
  }

  versioning {
    enabled = true
  }

  tags = var.tags
}
