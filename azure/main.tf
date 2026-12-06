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
