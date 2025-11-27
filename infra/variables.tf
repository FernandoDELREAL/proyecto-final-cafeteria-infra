variable "project_name" {
  type    = string
  default = "cafeteria-iteso"
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "docker_frontend_image" {
  type    = string
  default = "fernandodelreal14/cafeteria-frontend:v2"
}

variable "docker_backend_image" {
  type    = string
  default = "fernandodelreal14/cafeteria-backend:latest"
}

variable "app_service_sku" {
  type    = string
  default = "B1"
}
