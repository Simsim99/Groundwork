resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory.ini"

  content = <<-EOT
    [front]
    ${docker_container.front.name}

    [database]
    ${docker_container.db.name}

    [all:vars]
    ansible_connection=community.docker.docker
    ansible_python_interpreter=/usr/local/bin/python3
  EOT

  file_permission = "0644"
}