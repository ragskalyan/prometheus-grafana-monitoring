output "prometheus_access_url" {
  value       = "http://${data.terraform_remote_state.instance.outputs.instance_public_ip}:9090"
  description = "URL to access Prometheus web interface"
  sensitive   = false
}

output "grafana_access_url" {
  value       = "http://${data.terraform_remote_state.instance.outputs.instance_public_ip}:3000"
  description = "URL to access Grafana web interface"
  sensitive   = false
}