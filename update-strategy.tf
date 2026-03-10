resource "azurerm_kubernetes_fleet_update_strategy" "this" {
  for_each = { for update_strategy in var.update_strategies : update_strategy.name => update_strategy }

  name                        = each.value.name
  kubernetes_fleet_manager_id = azurerm_kubernetes_fleet_manager.this.id

  dynamic "stage" {
    for_each = each.value.stage

    content {
      name                        = stage.value.name
      after_stage_wait_in_seconds = stage.value.after_stage_wait_in_seconds

      dynamic "group" {
        for_each = stage.value.group

        content {
          name = group.value.name
        }
      }
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_update_strategy"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_update_strategy"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_update_strategy"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_update_strategy"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
