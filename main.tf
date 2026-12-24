terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }

  # Configure remote backend in CI/CD or backend.hcl
  # backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "platform" {
  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location
  tags     = merge(var.common_tags, each.value.tags)
}

module "hub_spoke_network" {
  source = "./modules/hub-spoke-network"

  for_each = var.spoke_networks

  environment         = each.key
  location            = each.value.location
  resource_group_name = azurerm_resource_group.platform[each.value.rg_key].name
  vnet_name           = each.value.vnet_name
  address_space       = each.value.address_space
  subnets             = each.value.subnets
  nsg_rules           = each.value.nsg_rules
  tags                = merge(var.common_tags, { Environment = each.key })
}
