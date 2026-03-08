variable "name" {
  description = "Name of the Azure Kubernetes Fleet Manager resource."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group in which the Azure Kubernetes Fleet Manager will be created."
  type        = string
}

variable "location" {
  description = "Location of the resource group in which the Azure Kubernetes Fleet Manager will be created, if not set it will be the same as the resource group."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to be applied to the Azure Kubernetes Fleet Manager."
  type        = map(string)
  default     = {}
}

variable "members" {
  description = "List of Kubernetes Cluster IDs to be added as members to the Fleet Manager."
  type = list(object({
    name                  = string
    kubernetes_cluster_id = string
    group                 = optional(string)
  }))
  default = []
}

variable "update_strategies" {
  description = "List of update strategies to be created for the Fleet Manager."
  type = list(object({
    name = string
    stage = list(object({
      name = string
      group = list(object({
        name = string
      }))
      after_stage_wait_in_seconds = optional(number)
    }))
  }))
  default = []
}

variable "update_runs" {
  description = "List of update runs to be created for the Fleet Manager."
  type = list(object({
    name = string
    managed_cluster_update = object({
      upgrade = object({
        type               = string
        kubernetes_version = optional(string)
      })
      node_image_selection = optional(object({
        type = string
      }))
    })
    fleet_update_strategy_id = optional(string)
    stage = optional(list(object({
      name = string
      group = list(object({
        name = string
      }))
      after_stage_wait_in_seconds = optional(number)
    })))
  }))
  default = []
}
