terraform {
  # 1. The Remote Backend Configuration
  backend "s3" {
    bucket       = "devops-tf-state-yourname-8611" # IMPORTANT: Put your actual unique S3 bucket name here
    key          = "portfolio-project/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true                            # This fixes the DynamoDB deprecation warning
    encrypt      = true
  }

  # 2. The Required Providers Configuration
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# 3. Your Cloud Environment Configuration
provider "aws" {
  region = "us-east-1" 
}