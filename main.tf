terraform {
  required_version = ">=1.3.7"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.43.0"
    }
  }
}

provider "azurerm" {
  features {}
  skip_provider_registration = true
}

resource "azurerm_resource_group" "rg" {
  name     = "Terraform_Study"
  location = "East US"
}

module "securestorage" {
  source               = "app.terraform.io/Ankit_Terraform_Study/securestorage/azurerm"
  version              = "1.0.1"
  resource_group_name  = azurerm_resource_group.rg.name
  location             = azurerm_resource_group.rg.location
  storage_account_name = "ankitluckystorage"
  environment          = "Production"
  acct_tier            = "Standard"
}
