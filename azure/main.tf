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