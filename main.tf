/*
 * # wanted-cloud/terraform-azure-kubernetes-fleet
 * 
 * Terraform building block module managing Azure Kubernetes Service Fleet Manager and its resources.
 */

resource "azurerm_kubernetes_fleet_manager" "this" {
  location            = var.location != "" ? var.location : data.azurerm_resource_group.this.location
  name                = var.name
  resource_group_name = data.azurerm_resource_group.this.name

  tags = merge(local.metadata.tags, var.tags)

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_manager"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_manager"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_manager"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_manager"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}