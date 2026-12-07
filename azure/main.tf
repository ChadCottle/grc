# configure azure provider
terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "4.20.0"
        }
    }
}

# configure the Azure provider features
provider "azure" {
    features{}
}

# create a resource group
resource "azurerm_resource_group" "main" {
    name            =   "rg-terraform-dem"
    location        =   "West US 2"
    tags            =   {
        environment =   "dev"
        project     = "terraform-demo"
    }
}

# create a virtual network
resource "azurerm_virutal_network" "main" {
    name            = "vnet-terraform-demo"
    address_space   = ["10.0.0.0/24"]
    location        = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name

    tags {
        managed_by  =   "terraform"
        environment =   "dev"
    }
}