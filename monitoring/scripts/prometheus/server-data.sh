#!/bin/bash
set -e

# This script sets up the server environment for monitoring systems.
# It installs necessary packages and configures the system.
# It is intended to be run on a fresh server instance.
# Usage: ./server-data.sh
# Note: Ensure you have the necessary permissions to execute this script.

# Prometheus Installation

sudo yum install wget -y
sudo yum install firewalld -y
sudo systemctl enable firewalld
sudo systemctl start firewalld

# Firewall
sudo firewall-cmd --add-port=9090/tcp --permanent
sudo firewall-cmd --add-port=9100/tcp --permanent
sudo firewall-cmd --add-port=3000/tcp --permanent
sudo firewall-cmd --reload


cd /opt

sudo wget https://github.com/prometheus/prometheus/releases/download/v2.53.0/prometheus-2.53.0.linux-amd64.tar.gz
sudo tar -xzf prometheus-2.53.0.linux-amd64.tar.gz
sudo mv prometheus-2.53.0.linux-amd64 prometheus

# Create user
sudo useradd --no-create-home --shell /bin/false prometheus
sudo chown -R prometheus:prometheus /opt/prometheus

# configure prometheus
sudo tee /opt/prometheus/prometheus.yml <<EOF

EOF
sudo chown prometheus:prometheus /opt/prometheus/prometheus.yml
sudo chown prometheus:prometheus /opt/prometheus/consoles
sudo chown prometheus:prometheus /opt/prometheus/console_libraries

# install node exporter
cd /opt
sudo wget https://github.com/prometheus/node_exporter/releases/download/v1.8.1/node_exporter-1.8.1.linux-amd64.tar.gz
sudo tar -xzf node_exporter-1.8.1.linux-amd64.tar.gz
sudo mv node_exporter-1.8.1.linux-amd64 node_exporter
sudo chown -R prometheus:prometheus /opt/node_exporter