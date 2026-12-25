
resource "docker_network" "public" {
  name   = "${var.project}_public"
  driver = "bridge"
}

resource "docker_network" "private" {
  name     = "${var.project}_private"
  driver   = "bridge"
  internal = false
}

resource "docker_image" "host" {
  name         = var.host_image
  keep_locally = true
}

resource "docker_container" "front" {
  name     = "${var.project}_front"
  image    = docker_image.host.image_id
  hostname = "front"
  command  = ["sleep", "infinity"]
  restart  = "unless-stopped"

  networks_advanced {
    name = docker_network.public.name
  }

  networks_advanced {
    name = docker_network.private.name
  }

  ports {
    internal = var.app_port
    external = var.front_port
  }
}

resource "docker_container" "db" {
  name     = "${var.project}_db"
  image    = docker_image.host.image_id
  hostname = "db"
  command  = ["sleep", "infinity"]
  restart  = "unless-stopped"

  networks_advanced {
    name = docker_network.private.name
  }
}
