// resource group
resource "azurerm_resource_group" "contoso" {
  name     = "ContosoResourceGroup"
  location = "Central US"
}

// app service plan central us
resource "azurerm_service_plan" "centralus" {
  name                = "myAppServicePlanCentralUS"
  location            = "Central US"
  resource_group_name = azurerm_resource_group.contoso.name
  os_type             = "Windows"
  sku_name            = "S1"
}

// web app central us
resource "azurerm_windows_web_app" "centralus" {
  name                = "webapp-contoso-rmr-1"
  location            = "Central US"
  resource_group_name = azurerm_resource_group.contoso.name
  service_plan_id     = azurerm_service_plan.centralus.id

  site_config {
    application_stack {
      dotnet_version = "v8.0"
    }
  }
}

// app service plan west europe
resource "azurerm_service_plan" "westeurope" {
  name                = "myAppServicePlanWestEU"
  location            = "West Europe"
  resource_group_name = azurerm_resource_group.contoso.name
  os_type             = "Windows"
  sku_name            = "S1"
}

// web app west europe
resource "azurerm_windows_web_app" "westeurope" {
  name                = "webapp-contoso-rmr-2"
  location            = "West Europe"
  resource_group_name = azurerm_resource_group.contoso.name
  service_plan_id     = azurerm_service_plan.westeurope.id

  site_config {
    application_stack {
      dotnet_version = "v8.0"
    }
  }
}
