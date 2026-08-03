terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.65.0"
    }
  }
  #Backend blcok is used to store the state file in a remote location, such as Azure Storage, to enable collaboration and ensure the state is not lost.
  backend "azurerm" {
    resource_group_name  = "VisualStudioOnline-6F0250B29E9444F3AF90A3CFE11A58EF"
    storage_account_name = "stgaccbkend"
    container_name       = "statecontainer"
    key                  = "terraform.tfstate"
  }

}

provider "azurerm" {
  features {}
  #   subscription_id = "f8ef43aa-34bb-4791-b2ed-50d415215ac5"
}
