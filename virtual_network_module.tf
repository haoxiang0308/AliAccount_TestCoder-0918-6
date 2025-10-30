# Terraform module to deploy a virtual network

# Define the resource group (for Azure)
resource "azurerm_resource_group" "network_rg" {
  name     = var.resource_group_name
  location = var.location
}

# Define the virtual network
resource "azurerm_virtual_network" "main" {
  name                = var.vnet_name
  address_space       = var.address_space
  location            = azurerm_resource_group.network_rg.location
  resource_group_name = azurerm_resource_group.network_rg.name

  tags = var.tags
}

# Define subnets within the virtual network
resource "azurerm_subnet" "subnets" {
  for_each = var.subnets

  name                 = each.value.name
  resource_group_name  = azurerm_resource_group.network_rg.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = each.value.address_prefixes
}

# Define variables for the module
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the resources"
  type        = string
  default     = "East US"
}

variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
  default     = "main-vnet"
}

variable "address_space" {
  description = "Address space for the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnets" {
  description = "Map of subnets to create within the virtual network"
  type = map(object({
    name             = string
    address_prefixes = list(string)
  }))
  default = {
    subnet1 = {
      name             = "subnet1"
      address_prefixes = ["10.0.1.0/24"]
    }
    subnet2 = {
      name             = "subnet2"
      address_prefixes = ["10.0.2.0/24"]
    }
  }
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default = {
    Environment = "dev"
    Project     = "terraform-vnet"
  }
}

# Output the virtual network ID
output "vnet_id" {
  description = "ID of the created virtual network"
  value       = azurerm_virtual_network.main.id
}

# Output the subnet IDs
output "subnet_ids" {
  description = "IDs of the created subnets"
  value       = { for k, v in azurerm_subnet.subnets : k => v.id }
}

# Output the resource group name
output "resource_group_name" {
  description = "Name of the created resource group"
  value       = azurerm_resource_group.network_rg.name
}