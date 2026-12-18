output "front_name" {
  description = "Front host container name (public door)"
  value       = docker_container.front.name
}

output "front_private_ip" {
  description = "Front host's IP on the PRIVATE network (what the db accepts)"
  value = [
    for network in docker_container.front.network_data :
    network.ip_address if network.network_name == "gw_private"
  ][0]
}

output "db_name" {
  description = "Database host container name"
  value       = docker_container.db.name
}

output "db_ip" {
  description = "Database host's IP on the private network"
  value = [
    for network in docker_container.db.network_data :
    network.ip_address if network.network_name == "gw_private"
  ][0]
}