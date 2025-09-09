# AWS Monitoring Infrastructure with Prometheus and Grafana

This project sets up a complete monitoring infrastructure on AWS using Terraform, consisting of EC2 instances with Prometheus and Grafana, along with necessary IAM roles and policies.

## Project Structure

```
IAC/
├── ec2-instance/        # EC2 instance configuration
├── iam/                 # IAM roles and policies
├── monitoring/          # Prometheus and Grafana setup
│   └── scripts/
│       ├── grafana/     # Grafana configuration
│       └── prometheus/  # Prometheus configuration
├── secrets/             # SSH keys and sensitive data
└── README.md
```

## Prerequisites

- Terraform >= 1.0.0
- AWS CLI configured with appropriate credentials
- SSH key pair for EC2 instance access
- AWS S3 bucket for Terraform state

## Components

### 1. IAM Configuration
- EC2 instance role with required permissions
- Policies for EC2 metrics collection
- Policies for AWS service monitoring

### 2. EC2 Instance
- Amazon Linux 2023 AMI
- t2.micro instance type
- VPC and security group configurations

### 3. Monitoring Stack
- Prometheus server
- Node Exporter
- Grafana dashboard
- Pre-configured monitoring templates

## Quick Start

1. **Initialize the IAM configuration**
```bash
cd iam
terraform init
terraform apply
```

2. **Deploy the EC2 instance**
```bash
cd ../ec2-instance
terraform init
terraform apply
```

3. **Setup monitoring stack**
```bash
cd ../monitoring
terraform init
terraform apply
```

## Access Points

- Prometheus: `http://<instance-ip>:9090`
- Grafana: `http://<instance-ip>:3000`
- Node Exporter: `http://<instance-ip>:9100/metrics`

## Monitored Metrics

- CPU Usage
- Memory Usage
- Disk I/O
- Network Traffic
- AWS Service Metrics

## Security

- IAM roles with least privilege access
- Security groups with restricted access
- SSH key-based authentication
- Encrypted Terraform state in S3

## Directory Details

### ec2-instance/
- Main EC2 instance configuration
- VPC and security group data sources
- Instance outputs

### iam/
- IAM role definitions
- Policy documents for AWS services
- Instance profile configuration

### monitoring/
- Prometheus configuration
- Grafana setup
- Monitoring scripts and services
- Dashboard templates

## State Management

Each component maintains its state in S3:
- `monitoring_systems/iam/terraform.tfstate`
- `monitoring_systems/ec2/terraform.tfstate`
- `monitoring_systems/monitoring/terraform.tfstate`

## Maintenance

### Updating Components
1. Modify relevant configuration files
2. Run `terraform plan` to review changes
3. Apply changes with `terraform apply`

### Backup
- Prometheus data directory: `/opt/prometheus/data`
- Grafana configurations: `/etc/grafana`

## Troubleshooting

1. **Service Status Check**
```bash
sudo systemctl status prometheus
sudo systemctl status grafana-server
sudo systemctl status node_exporter
```

2. **Log Files**
- Prometheus: `/var/log/prometheus/prometheus.log`
- Grafana: `/var/log/grafana/grafana.log`
- Node Exporter: `/var/log/node_exporter.log`

## Clean Up

To destroy the infrastructure:
```bash
cd monitoring
terraform destroy
cd ../ec2-instance
terraform destroy
cd ../iam
terraform destroy
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
