resource "azurerm_kubernetes_fleet_member" "this" {
  for_each = { for member in var.members : member.name => member }

  kubernetes_cluster_id = each.value.kubernetes_cluster_id
  kubernetes_fleet_id   = azurerm_kubernetes_fleet_manager.this.id
  name                  = each.value.name
  group                 = each.value.group != null ? each.value.group : null

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_member"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_member"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_member"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_member"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}