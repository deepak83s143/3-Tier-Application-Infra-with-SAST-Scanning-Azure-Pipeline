terraform {
  required_version = "1.13.3"
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "4.54.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "mademi-rg"
    storage_account_name = "mademistg1"
    container_name = "mdmstatefiles"
    key = "assignement3.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "345f5a23-b761-4ede-ab2b-beedb9d58ab1"
}