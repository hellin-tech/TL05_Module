terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

resource "docker_image" "service" {
  name         = var.image
  keep_locally = false
}

resource "docker_container" "service" {
  name  = var.service_name
  image = docker_image.service.image_id

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  dynamic "env" {
    for_each = var.environment_variables
    content {
      # Wird als einzelne Strings "KEY=VALUE" übergeben
    }
  }

  env = var.environment_variables

  restart = "unless-stopped"

  labels {
    label = "managed-by"
    value = "terraform"
  }

  labels {
    label = "project"
    value = "novatech"
  }
}
