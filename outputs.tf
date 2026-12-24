output "spoke_vnet_ids" {
  description = "Map of environment keys to provisioned Spoke Virtual Network IDs."
  value = {
    for env, mod in module.hub_spoke_network : env => mod.vnet_id
  }
}

output "spoke_subnet_ids" {
  description = "Map of environment keys to subnet IDs."
  value = {
    for env, mod in module.hub_spoke_network : env => mod.subnet_ids
  }
}
