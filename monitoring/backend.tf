terraform {
  backend "s3" {
    bucket  = "learndevopskc-terraform-backend"
    key     = "monitoring_systems/prometheus_setup/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true

  }
}