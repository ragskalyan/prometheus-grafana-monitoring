terraform {
  backend "s3" {
    bucket  = "learndevopskc-terraform-backend"
    key     = "monitoring_systems/iam/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true

  }
}