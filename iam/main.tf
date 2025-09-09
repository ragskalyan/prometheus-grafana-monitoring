resource "aws_iam_role" "prometheus_ec2_instance_role" {
  name = "prometheus_ec2_instance_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name      = "PrometheusEC2Role"
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_role_policy" "prometheus_ec2_metrics_policy" {
  name   = "prometheus_ec2_metrics_policy"
  role   = aws_iam_role.prometheus_ec2_instance_role.id
  policy = file("${path.module}/policies/ec2_metrics_policy.json")
}

resource "aws_iam_role_policy" "prometheus_aws_monitoring_policy" {
  name   = "prometheus_aws_monitoring_policy"
  role   = aws_iam_role.prometheus_ec2_instance_role.id
  policy = file("${path.module}/policies/aws_monitoring_policy.json")
}

# Create IAM instance profile
resource "aws_iam_instance_profile" "prometheus_instance_profile" {
  name = "prometheus_instance_profile"
  role = aws_iam_role.prometheus_ec2_instance_role.name
}

