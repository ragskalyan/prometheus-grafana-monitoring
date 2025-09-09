data "aws_vpc" "vpc_name" {
  filter {
    name   = "tag:Name"
    values = ["development-vpc"]
  }

}

data "aws_subnet" "public_subnet" {
  filter {
    name   = "tag:Name"
    values = ["development-subnet-public1-ap-south-1a"]
  }

  vpc_id = data.aws_vpc.vpc_name.id

}

data "aws_security_groups" "selected" {
  filter {
    name   = "group-name"
    values = ["ssh-security-group", "Dev-VPC-Prometheus SG"]
  }

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.vpc_name.id]
  }
}

data "aws_ami" "amzn_linux_2023" {
  most_recent = true
  owners      = ["591542846629"] # Amazon owner ID for Amazon Linux 2023 AMIs

  filter {
    name   = "name"
    values = ["al2023*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_key_pair" "login_key" {
  key_name = var.aws_key_pair_name

}

data "terraform_remote_state" "iam" {
  backend = "s3"
  config = {
    bucket = "learndevopskc-terraform-backend"
    key    = "monitoring_systems/iam/terraform.tfstate"
    region = "ap-south-1"
  }
  
}