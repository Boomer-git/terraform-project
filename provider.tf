terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # --- OPTIONAL REMOTE STATE (enable after you create bucket & table) ---
  # backend "s3" {
  #   bucket         = "my-terraform-state-bucket-praveen-project"
  #   key            = "terraform/state.tfstate"
  #   region         = "ap-south-1"
  #   dynamodb_table = "terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region
}