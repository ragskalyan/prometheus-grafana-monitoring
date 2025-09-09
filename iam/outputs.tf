# Output the role ARN and instance profile ARN
output "prometheus_role_arn" {
  value = aws_iam_role.prometheus_ec2_instance_role.arn
}

output "prometheus_instance_profile_arn" {
  value = aws_iam_instance_profile.prometheus_instance_profile.arn
}

output "iam_instance_profile_name" {
  value = aws_iam_instance_profile.prometheus_instance_profile.name
}