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

module "webserver" {
  source        = "./modules/docker-service"
  service_name  = "novatech-web"
  image         = "nginx:1.25-alpine"
  internal_port = 80
  external_port = 8080
}

module "api" {
  source        = "./modules/docker-service"
  service_name  = "novatech-api"
  image         = "node:18-alpine"
  internal_port = 3000
  external_port = 3000
  environment_variables = [
    "NODE_ENV=development",
    "PORT=3000"
  ]
}

module "cache" {
  source        = "./modules/docker-service"
  service_name  = "novatech-cache"
  image         = "redis:7-alpine"
  internal_port = 6379
  external_port = 6379
}

output "webserver_url" {
  value = module.webserver.service_url
}

output "api_url" {
  value = module.api.service_url
}

output "all_services" {
  value = {
    webserver = module.webserver.service_url
    api       = module.api.service_url
    cache     = "redis://localhost:6379"
  }
}
