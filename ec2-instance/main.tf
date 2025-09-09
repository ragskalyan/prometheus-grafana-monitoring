resource "aws_instance" "monitoring_systems" {
  ami                         = data.aws_ami.amzn_linux_2023.id # Amazon Linux 2 AMI
  instance_type               = "t2.micro"
  subnet_id                   = data.aws_subnet.public_subnet.id
  security_groups             = [data.aws_security_groups.selected.ids[0], data.aws_security_groups.selected.ids[1]]
  associate_public_ip_address = true
  key_name                    = data.aws_key_pair.login_key.key_name
  iam_instance_profile        = data.terraform_remote_state.iam.outputs.iam_instance_profile_name

  # Using provisioners to run the script after instance creation

  tags = {
    Name        = "MonitoringSystemsInstance"
    ManagedBy   = "Terraform"
    LastUpdated = timestamp()
    monitoring  = "enabled"
  }


}