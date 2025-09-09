#!/bin/bash
set -e

# Add Grafana repo
sudo tee /etc/yum.repos.d/grafana.repo <<EOF
[grafana]
name=Grafana OSS
baseurl=https://packages.grafana.com/oss/rpm
repo_gpgcheck=1
enabled=1
gpgcheck=1
gpgkey=https://packages.grafana.com/gpg.key
EOF

# Install
sudo yum install grafana -y

# Start
sudo systemctl enable grafana-server
sudo systemctl start grafana-server