terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "inventions-rg"
    storage_account_name = "inventionsstorage098"
    container_name = "tfstate"
    key = "prod.today.terraform.tfstate"  
    }
}

provider "azurerm" {
  features {}
}