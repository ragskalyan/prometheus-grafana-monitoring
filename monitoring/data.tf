data "terraform_remote_state" "instance" {
  backend = "s3"
  config = {
    bucket = "learndevopskc-terraform-backend"
    key    = "monitoring_systems/ec2_instance/terraform.tfstate"
    region = "ap-south-1"
  }
}