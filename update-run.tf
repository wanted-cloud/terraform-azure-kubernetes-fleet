resource "azurerm_kubernetes_fleet_update_run" "this" {
  for_each = { for update_run in var.update_runs : update_run.name => update_run }

  name                        = each.value.name
  kubernetes_fleet_manager_id = azurerm_kubernetes_fleet_manager.this.id
  fleet_update_strategy_id    = each.value.fleet_update_strategy_id != null ? each.value.fleet_update_strategy_id : null

  managed_cluster_update {
    upgrade {
      type               = each.value.managed_cluster_update.upgrade.type
      kubernetes_version = each.value.managed_cluster_update.upgrade.kubernetes_version != null ? each.value.managed_cluster_update.upgrade.kubernetes_version : null
    }

    dynamic "node_image_selection" {
      for_each = each.value.managed_cluster_update.node_image_selection != null ? [each.value.managed_cluster_update.node_image_selection] : []

      content {
        type = node_image_selection.value.type
      }
    }
  }

  dynamic "stage" {
    for_each = each.value.stage != null ? each.value.stage : []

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
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_update_run"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_update_run"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_update_run"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_kubernetes_fleet_update_run"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
