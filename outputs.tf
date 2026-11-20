output "instance" {
  value       = google_compute_instance.vm_instance
  description = "The created Compute Engine instance (full object, kept for compatibility; prefer the specific outputs)."
  sensitive   = true
}

output "id" {
  value       = google_compute_instance.vm_instance.id
  description = "Terraform ID of the instance, projects/{project}/zones/{zone}/instances/{name}."
}

output "instance_id" {
  value       = google_compute_instance.vm_instance.instance_id
  description = "Server-assigned unique numeric ID of the instance."
}

output "name" {
  value       = google_compute_instance.vm_instance.name
  description = "Name of the instance."
}

output "self_link" {
  value       = google_compute_instance.vm_instance.self_link
  description = "URI of the instance."
}

output "network_ip" {
  value       = google_compute_instance.vm_instance.network_interface[0].network_ip
  description = "Internal IP address of the instance's primary network interface."
}
