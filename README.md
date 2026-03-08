<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azure-kubernetes-fleet

Terraform building block module managing Azure Kubernetes Service Fleet Manager and its resources.

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.9)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (>=4.20.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (4.63.0)

## Required Inputs

The following input variables are required:

### <a name="input_name"></a> [name](#input\_name)

Description: Name of the Azure Kubernetes Fleet Manager resource.

Type: `string`

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: Name of the resource group in which the Azure Kubernetes Fleet Manager will be created.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_location"></a> [location](#input\_location)

Description: Location of the resource group in which the Azure Kubernetes Fleet Manager will be created, if not set it will be the same as the resource group.

Type: `string`

Default: `""`

### <a name="input_members"></a> [members](#input\_members)

Description: List of Kubernetes Cluster IDs to be added as members to the Fleet Manager.

Type:

```hcl
list(object({
    name                  = string
    kubernetes_cluster_id = string
    group                 = optional(string)
  }))
```

Default: `[]`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_tags"></a> [tags](#input\_tags)

Description: Tags to be applied to the Azure Kubernetes Fleet Manager.

Type: `map(string)`

Default: `{}`

### <a name="input_update_runs"></a> [update\_runs](#input\_update\_runs)

Description: List of update runs to be created for the Fleet Manager.

Type:

```hcl
list(object({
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
```

Default: `[]`

### <a name="input_update_strategies"></a> [update\_strategies](#input\_update\_strategies)

Description: List of update strategies to be created for the Fleet Manager.

Type:

```hcl
list(object({
    name = string
    stage = list(object({
      name = string
      group = list(object({
        name = string
      }))
      after_stage_wait_in_seconds = optional(number)
    }))
  }))
```

Default: `[]`

## Outputs

The following outputs are exported:

### <a name="output_kubernetes_fleet_manager"></a> [kubernetes\_fleet\_manager](#output\_kubernetes\_fleet\_manager)

Description: The Kubernetes Fleet Manager resource.

### <a name="output_kubernetes_fleet_members"></a> [kubernetes\_fleet\_members](#output\_kubernetes\_fleet\_members)

Description: The Kubernetes Fleet Members resources.

### <a name="output_kubernetes_fleet_update_runs"></a> [kubernetes\_fleet\_update\_runs](#output\_kubernetes\_fleet\_update\_runs)

Description: The Kubernetes Fleet Update Run resources.

### <a name="output_kubernetes_fleet_update_strategies"></a> [kubernetes\_fleet\_update\_strategies](#output\_kubernetes\_fleet\_update\_strategies)

Description: The Kubernetes Fleet Update Strategy resources.

## Resources

The following resources are used by this module:

- [azurerm_kubernetes_fleet_manager.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/kubernetes_fleet_manager) (resource)
- [azurerm_kubernetes_fleet_member.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/kubernetes_fleet_member) (resource)
- [azurerm_kubernetes_fleet_update_run.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/kubernetes_fleet_update_run) (resource)
- [azurerm_kubernetes_fleet_update_strategy.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/kubernetes_fleet_update_strategy) (resource)
- [azurerm_resource_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) (data source)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/..."
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "kubernetes_fleet" {
  source = "../.."

  name                = "example-fleet"
  resource_group_name = "example-rg"

  members = [
    {
      name                  = "member-one"
      kubernetes_cluster_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.ContainerService/managedClusters/cluster-one"
      group                 = "production"
    },
    {
      name                  = "member-two"
      kubernetes_cluster_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/example-rg/providers/Microsoft.ContainerService/managedClusters/cluster-two"
      group                 = "production"
    }
  ]

  update_strategies = [
    {
      name = "rolling-strategy"
      stage = [
        {
          name                        = "stage-one"
          after_stage_wait_in_seconds = 600
          group = [
            { name = "production" }
          ]
        }
      ]
    }
  ]

  update_runs = [
    {
      name = "upgrade-run"
      managed_cluster_update = {
        upgrade = {
          type               = "Full"
          kubernetes_version = "1.30"
        }
        node_image_selection = {
          type = "Latest"
        }
      }
      stage = [
        {
          name                        = "stage-one"
          after_stage_wait_in_seconds = 600
          group = [
            { name = "production" }
          ]
        }
      ]
    }
  ]

  tags = {
    Environment = "example"
  }
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->