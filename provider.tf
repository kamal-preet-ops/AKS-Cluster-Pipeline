terraform {
  backend "azurerm" {
     resource_group_name = "Kamal_test_AKS" 
      storage_account_name = "aksstorage13456789"
      container_name = "akskacontainer"
      key = "aks.tfstate"

  }
  required_providers {
    azurerm= {
        source = "hashicorp/azurerm"
        version = "4.73.0"
    }
  }
}

provider "azurerm" {
    features {}
    subscription_id = ""
  
}