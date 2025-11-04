variable "name" {
  description = "Name of the Azure virtual machine resource."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group in which the Azure virtual machine will be created."
  type        = string
}

variable "location" {
  description = "Location of the resource group in which the Azure virtual machine will be created, if not set it will be the same as the resource group."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to be applied to the Azure virtual machine."
  type        = map(string)
  default     = {}
}

variable "members" {
  description = "List of Kubernetes Cluster IDs to be added as members to the Fleet Manager."
  type = list(obeject({
    name                  = string
    kubernetes_cluster_id = string
    group                 = optional(string)
  }))
  default = []
}