// front door profile
resource "azurerm_cdn_frontdoor_profile" "fd" {
  name                = "fd-contoso-rmr"
  resource_group_name = azurerm_resource_group.contoso.name
  sku_name            = "Standard_AzureFrontDoor"
}

// endpoint
resource "azurerm_cdn_frontdoor_endpoint" "fd_endpoint" {
  name                     = "fdendpoint-rmr"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.fd.id
}

// origin group
resource "azurerm_cdn_frontdoor_origin_group" "fd_origin_group" {
  name                     = "fd-origin-group"
  cdn_frontdoor_profile_id = azurerm_cdn_frontdoor_profile.fd.id

  health_probe {
    interval_in_seconds = 30
    path                = "/"
    protocol            = "Http"
    request_type        = "GET"
  }

  load_balancing {
    sample_size                 = 4
    successful_samples_required = 3
  }
}

// origin central us
resource "azurerm_cdn_frontdoor_origin" "centralus" {
  name                          = "centralus-origin"
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.fd_origin_group.id

  host_name                      = azurerm_windows_web_app.centralus.default_hostname
  origin_host_header             = azurerm_windows_web_app.centralus.default_hostname
  http_port                      = 80
  https_port                     = 443
  certificate_name_check_enabled = false
  enabled                        = true

  priority = 1
  weight   = 100
}

// origin west europe
resource "azurerm_cdn_frontdoor_origin" "westeurope" {
  name                          = "westeurope-origin"
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.fd_origin_group.id

  host_name                      = azurerm_windows_web_app.westeurope.default_hostname
  origin_host_header             = azurerm_windows_web_app.westeurope.default_hostname
  http_port                      = 80
  https_port                     = 443
  certificate_name_check_enabled = false
  enabled                        = true

  priority = 1
  weight   = 100
}

// route
resource "azurerm_cdn_frontdoor_route" "fd_route" {
  name                          = "default-route"
  cdn_frontdoor_endpoint_id     = azurerm_cdn_frontdoor_endpoint.fd_endpoint.id
  cdn_frontdoor_origin_group_id = azurerm_cdn_frontdoor_origin_group.fd_origin_group.id

  cdn_frontdoor_origin_ids = [
    azurerm_cdn_frontdoor_origin.centralus.id,
    azurerm_cdn_frontdoor_origin.westeurope.id
  ]

  supported_protocols    = ["Http"]
  patterns_to_match      = ["/*"]
  forwarding_protocol    = "HttpOnly"
  link_to_default_domain = true
  https_redirect_enabled = false

  depends_on = [
    azurerm_cdn_frontdoor_origin.centralus,
    azurerm_cdn_frontdoor_origin.westeurope
  ]
}
