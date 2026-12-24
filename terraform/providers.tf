# Definition du provider AWS et de sa version
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Selection de la region AWS de Stockholm
provider "aws" {
  region = "eu-north-1"
}
