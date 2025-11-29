terraform {
  required_version = "~>1.13.3"
  required_providers {
    # azure
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.54.0"
    }
    # tls: for private and public key creation

    tls = {
      source  = "hashicorp/tls"
      version = "4.1.0"
    }

    local = {
      source  = "hashicorp/local"
      version = "2.6.1"
    }
  }
}

provider "azurerm" {
  features {}
}