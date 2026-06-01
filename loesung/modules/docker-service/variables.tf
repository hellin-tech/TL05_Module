variable "service_name" {
  type        = string
  description = "Name des Docker-Containers"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]+$", var.service_name))
    error_message = "Service-Name darf nur Kleinbuchstaben, Zahlen und Bindestriche enthalten."
  }
}

variable "image" {
  type        = string
  description = "Docker Image (z.B. nginx:1.25-alpine)"
}

variable "internal_port" {
  type        = number
  description = "Interner Container-Port"
}

variable "external_port" {
  type        = number
  description = "Externer Host-Port"

  validation {
    condition     = var.external_port >= 1024 && var.external_port <= 65535
    error_message = "Externer Port muss zwischen 1024 und 65535 liegen."
  }
}

variable "environment_variables" {
  type        = list(string)
  default     = []
  description = "Umgebungsvariablen als KEY=VALUE Liste"
}
