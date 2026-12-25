locals {
  # The db's NIC on the private network, straight from Terraform state.
  db_private_net = [
    for network in docker_container.db.network_data :
    network if network.network_name == "gw_private"
  ][0]

  db_private_ip = local.db_private_net.ip_address
  # A stopped container has no assigned IP ("", 0) and cidrsubnet("") is a hard
  # plan error — which bricks terraform itself. try() turns that into a harmless
  # empty string: the plan always completes. Empty output = alarm, not lockout.
  db_private_cidr = try(
    cidrsubnet("${local.db_private_net.ip_address}/${local.db_private_net.ip_prefix_length}", 0, 0),
    ""
  )
}


resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory.ini"

  content = <<-EOT
    [front]
    ${docker_container.front.name}

    [database]
    ${docker_container.db.name}

    [database:vars]
    database_private_ip=${local.db_private_ip}
    database_private_cidr=${local.db_private_cidr}

    [all:vars]
    ansible_connection=community.docker.docker
    ansible_python_interpreter=/usr/bin/python3
  EOT

  file_permission = "0644"
}