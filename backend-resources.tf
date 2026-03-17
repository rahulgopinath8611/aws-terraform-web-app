# 1. Create the S3 Bucket for State Storage
resource "aws_s3_bucket" "terraform_state" {
  bucket = "devops-tf-state-yourname-8611" # CHANGE THIS TO SOMETHING UNIQUE!

  # This prevents accidental deletion of the bucket
  lifecycle {
    prevent_destroy = true
  }
}

# 2. Enable Versioning on the Bucket (Crucial for backups)
resource "aws_s3_bucket_versioning" "state_versioning" {
  bucket = aws_s3_bucket.terraform_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

# 3. Enable Server-Side Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "state_encryption" {
  bucket = aws_s3_bucket.terraform_state.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# 4. Create the DynamoDB Table for State Locking
resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-state-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}