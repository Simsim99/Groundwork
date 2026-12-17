
resource "docker_network" "public" {
  name   = "gw_public"
  driver = "bridge"
}

resource "docker_network" "private" {
  name     = "gw_private"
  driver   = "bridge"
  internal = false
}

resource "docker_image" "host" {
  name         = "python:3.12-slim"
  keep_locally = true
}

resource "docker_container" "front" {
  name     = "gw_front"
  image    = docker_image.host.image_id
  hostname = "front"
  command  = ["sleep", "infinity"]

  networks_advanced {
    name = docker_network.public.name
  }

  networks_advanced {
    name = docker_network.private.name
  }

  ports {
    internal = 80
    external = 8080
  }
}

resource "docker_container" "db" {
  name     = "gw_db"
  image    = docker_image.host.image_id
  hostname = "db"
  command  = ["sleep", "infinity"]

  networks_advanced {
    name = docker_network.private.name
  }
}
