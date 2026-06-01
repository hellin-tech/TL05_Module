terraform {
  required_version = ">= 1.0.0"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

# TODO 1: Rufe das docker-service Modul auf, um einen Nginx-Webserver zu erstellen
# module "webserver" {
#   source        = "./modules/docker-service"
#   service_name  = "novatech-web"
#   image         = "nginx:1.25-alpine"
#   internal_port = 80
#   external_port = 8080
# }

# TODO 2: Rufe das Modul erneut auf für einen Redis-Cache
# module "cache" {
#   source        = "./modules/docker-service"
#   service_name  = ???
#   image         = ???
#   internal_port = ???
#   external_port = ???
# }

# TODO 3: Erstelle Outputs, die die Modul-Outputs anzeigen
# output "webserver_url" {
#   value = module.webserver.service_url
# }
