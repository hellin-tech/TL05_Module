# NovaTech Docker-Service Modul
# Erstellt einen konfigurierbaren Docker-Container

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# TODO: Erstelle eine docker_image Ressource
# - name: Nutze var.image
# resource "docker_image" "service" { }

# TODO: Erstelle eine docker_container Ressource
# - name: Nutze var.service_name
# - image: Referenz auf docker_image.service.image_id
# - ports: internal = var.internal_port, external = var.external_port
# - env: Nutze var.environment_variables (Liste von "KEY=VALUE" Strings)
# resource "docker_container" "service" { }
