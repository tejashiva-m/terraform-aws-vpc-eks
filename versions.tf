terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Remote state (uncomment and fill in after creating the bucket/table):
  # backend "s3" {
  #   bucket         = "tejashiva-tfstate"
  #   key            = "vpc-eks/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "tejashiva-tf-locks"
  #   encrypt        = true
  # }
}
