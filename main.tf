terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "python_app" {
  name = "naveedkhvn/my-python-app:latest"
}

resource "docker_container" "python_app" {
  image = docker_image.python_app.image_id
  name  = "terraform-python-app"
  ports {
    internal = 5000
    external = 5000
  }
}
