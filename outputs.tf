output "kubernetes_fleet_manager" {
  description = "The Kubernetes Fleet Manager resource."
  value       = azurerm_kubernetes_fleet_manager.this
}

output "kubernetes_fleet_members" {
  description = "The Kubernetes Fleet Members resources."
  value       = azurerm_kubernetes_fleet_member.this
}

output "kubernetes_fleet_update_strategies" {
  description = "The Kubernetes Fleet Update Strategy resources."
  value       = azurerm_kubernetes_fleet_update_strategy.this
}

output "kubernetes_fleet_update_runs" {
  description = "The Kubernetes Fleet Update Run resources."
  value       = azurerm_kubernetes_fleet_update_run.this
}
