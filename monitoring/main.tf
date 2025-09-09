resource "null_resource" "prometheus_setup" {

  provisioner "file" {
    source      = "${path.module}/scripts/prometheus/server-data.sh"
    destination = "/tmp/server-data.sh"

    connection {
      type        = "ssh"
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
    }

  }

  provisioner "file" {
    source      = "${path.module}/scripts/prometheus/prometheus.yml"
    destination = "/tmp/prometheus.yml"

    connection {
      type        = "ssh"
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
    }

  }

  provisioner "file" {
    source      = "${path.module}/scripts/prometheus/node_exporter.service"
    destination = "/tmp/node_exporter.service"

    connection {
      type        = "ssh"
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
    }

  }

  provisioner "file" {
    source      = "${path.module}/scripts/prometheus/prometheus.service"
    destination = "/tmp/prometheus.service" 

    connection {
      type        = "ssh"
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
    }

  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/server-data.sh",
      "sudo /tmp/server-data.sh"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
    }
  }

  provisioner "remote-exec" {
    inline = [
      "sudo mv /tmp/prometheus.yml /opt/prometheus/prometheus.yml",
      "sudo mv /tmp/node_exporter.service /etc/systemd/system/node_exporter.service",
      "sudo mv /tmp/prometheus.service /etc/systemd/system/prometheus.service",
      # Start it
      "sudo systemctl daemon-reload",
      "sudo systemctl enable node_exporter",
      "sudo systemctl start node_exporter",
      "sudo systemctl enable prometheus",
      "sudo systemctl start prometheus",

      # Check if everything is running
      "sudo systemctl status prometheus --no-pager",
      "sudo systemctl status node_exporter --no-pager"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
    }
  }

}

resource "null_resource" "grafana_setup" {

  depends_on = [ null_resource.prometheus_setup ]

  provisioner "file" {
    source      = "${path.module}/scripts/grafana/grafana-server.sh"
    destination = "/tmp/grafana-server.sh"

    connection {
      type        = "ssh"
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
    }

  }

  provisioner "file" {
    source      = "${path.module}/scripts/grafana/datasource.sh"
    destination = "/tmp/datasource.sh"

    connection {
      type        = "ssh"
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
    }

  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/grafana-server.sh",
      "sudo /tmp/grafana-server.sh"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
    }
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/datasource.sh",
      "sudo /tmp/datasource.sh"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
    }
  }

  provisioner "file" {
    source      = "${path.module}/scripts/grafana/dashboard.yaml"
    destination = "/tmp/dashboard.yaml"

    connection {
      type        = "ssh"
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
    }

  }

  provisioner "file" {
    source      = "${path.module}/scripts/grafana/dashboard.json"
    destination = "/tmp/prometheus-dashboard.json"

    connection {
      type        = "ssh"
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
    }

  }

   provisioner "remote-exec" {
    inline = [
        "mkdir -p /var/lib/grafana/dashboards",
        "sudo chown -R grafana:grafana /var/lib/grafana/dashboards",
        "sudo mv /tmp/dashboard.yaml /etc/grafana/provisioning/dashboards/dashboard.yaml",
        "sudo mv /tmp/prometheus-dashboard.json /var/lib/grafana/dashboards/prometheus-dashboard.json",
        "sudo systemctl restart grafana-server"
    ]

    connection {
      type        = "ssh"
      user        = "ec2-user"
      private_key = file("${path.module}/../secrets/key.pem")
      host        = data.terraform_remote_state.instance.outputs.instance_public_ip
    }
  }

}