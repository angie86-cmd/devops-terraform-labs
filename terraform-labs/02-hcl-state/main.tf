terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-central-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

locals {
  env_name = "dev"

  common_tags = {
    Environment = local.env_name
    ManagedBy   = "terraform"
  }
}

data "aws_ami" "base" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "web" {
  ami           = data.aws_ami.base.id
  instance_type = var.instance_type
  tags          = local.common_tags
}

output "server_ip" {
  value = aws_instance.web.public_ip
}