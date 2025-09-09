#!/bin/bash
# This script sets up the client environment for monitoring systems.
# It installs necessary packages and configures the system.
# It is intended to be run on a fresh client instance.
# Usage: ./client-data.sh
# Note: Ensure you have the necessary permissions to execute this script.
# Install Node Exporter

cd /opt
sudo wget https://github.com/prometheus/node_exporter/releases/download/v1.8.1/node_exporter-1.8.1.linux-amd64.tar.gz
sudo tar -xzf node_exporter-1.8.1.linux-amd64.tar.gz
sudo mv node_exporter-1.8.1.linux-amd64 node_exporter
sudo chown -R prometheus:prometheus /opt/node_exporter

# Create service
sudo tee /etc/systemd/system/node_exporter.service <<EOF
[Unit]
Description=Node Exporter
After=network.target

[Service]
User=prometheus
Group=prometheus
Type=simple
ExecStart=/opt/node_exporter/node_exporter

[Install]
WantedBy=multi-user.target
EOF

# Start it
sudo systemctl daemon-reload
sudo systemctl enable node_exporter
sudo systemctl start node_exporter
sudo systemctl status node_exporter
