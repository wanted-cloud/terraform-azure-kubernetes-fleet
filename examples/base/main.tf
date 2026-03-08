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
