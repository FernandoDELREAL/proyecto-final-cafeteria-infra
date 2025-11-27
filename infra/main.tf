#-------------------------------
# Resource Group
#-------------------------------
resource "azurerm_resource_group" "rg" {
  name     = "${var.project_name}-rg"
  location = var.location
}

#-------------------------------
# App Service Plan
#-------------------------------
resource "azurerm_app_service_plan" "plan" {
  name                = "${var.project_name}-plan"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  sku {
    tier = "Basic"
    size = var.app_service_sku
  }

  os_type = "Linux"
}

#-------------------------------
# FRONTEND (Docker)
#-------------------------------
resource "azurerm_linux_web_app" "frontend" {
  name                = "${var.project_name}-frontend"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_app_service_plan.plan.id

  site_config {
    application_stack {
      docker_image     = var.docker_frontend_image
      docker_image_tag = "v2"
    }
  }

  app_settings = {
    WEBSITES_PORT = "80"
  }
}

#-------------------------------
# BACKEND (Docker)
#-------------------------------
resource "azurerm_linux_web_app" "backend" {
  name                = "${var.project_name}-backend"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_app_service_plan.plan.id

  site_config {
    application_stack {
      docker_image     = var.docker_backend_image
      docker_image_tag = "latest"
    }
  }

  app_settings = {
    WEBSITES_PORT = "3000"
  }
}
