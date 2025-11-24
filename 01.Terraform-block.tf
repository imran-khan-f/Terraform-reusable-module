# Terraform Block
terraform {
  required_version = "~>1.11.4" # Terraform version on your system
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.17.0" # AWS hashicorp version
    }
  }
  cloud {
    organization = "Imran-Lab01" 
    workspaces { 
      name = "Test_reusable" 
    } 
  }
}

# Provider Block
provider "aws" {
  #region  = "us-west-1" # Region where i want the installation to be.
  region = var.aws_region
  #profile = "default" # access key and secret key profile name is "default"
}