
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.6.2"
    }
  }
}

provider "docker" {
  host = "npipe:////.//pipe//docker_engine"
}

# Pull the Nginx image
resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

# Create a container from that image
resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "nginx_server"

  ports {
    internal = 80
    external = 8080
  }
}
