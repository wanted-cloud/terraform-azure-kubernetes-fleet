output "kubernetes_fleet_manager" {
  description = "The Kubernetes Fleet Manager resource."
  value       = azurerm_kubernetes_fleet_manager.this
}

output "kubernetes_fleet_members" {
  description = "The Kubernetes Fleet Members resources."
  value       = azurerm_kubernetes_fleet_member.this
}