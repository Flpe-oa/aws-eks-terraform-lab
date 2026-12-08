terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
  }

  backend "s3" {
    bucket       = "lab-trfm-state"
    key          = "eks-lab/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "labuser"

  default_tags {
    tags = {
      Project     = "aws-eks-terraform"
      Terraform   = "true"
      Environment = "lab"
    }
  }
}

  
