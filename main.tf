terraform {

  required_version = ">= 1.14.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  backend "s3" {
    bucket = "bucketgiterraform-2"
    key    = "projeto-docker/terraform.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      owner      = "giordano"
      managed-by = "terraform"
    }
  }
}

module "network" {
  source = "./network"

  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
  meu_ip      = var.meu_ip
}
