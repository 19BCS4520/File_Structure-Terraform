# provider.tf

# The 'terraform' block is used to configure Terraform itself
terraform {
  required_providers {
    # We are defining the AWS provider source and version here.
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0" # Use version 5.x but allow non-breaking updates
    }
  }
}

# The 'provider' block configures the specific provider (AWS)
provider "aws" {
  region = "us-east-1" # The AWS region where resources will be created
}