terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "2c372593-9d6b-4200-8783-54e9ba531093"
  tenant_id       = "45e869a7-baec-4d4c-b9aa-ba7ad0bb4935"
  

}

resource "azurerm_resource_group" "rg" {
  name     = "TfAppConfigDemoRG"
  location = var.location
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  numeric = true
  special = false
}

resource "azurerm_app_configuration" "appconfig" {
  name                = "TfAppConfigDemo-221"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  sku = "free"

  tags = {
    environment = var.environment
  }
}

resource "azurerm_app_configuration_key" "sentinel" {
  configuration_store_id = azurerm_app_configuration.appconfig.id

  key   = "AppSettings:Sentinel"
  value = "v1"
}


resource "azurerm_app_configuration_key" "api_base_url" {
  configuration_store_id = azurerm_app_configuration.appconfig.id

  key   = "Api:BaseUrl"
  value = var.api_base_url
  label = var.environment
}


resource "azurerm_app_configuration_key" "feature_config" {
  configuration_store_id = azurerm_app_configuration.appconfig.id

  key          = "Features:Config"
  content_type = "application/json"

  value = jsonencode({
    ExperimentA = true
    ExperimentB = false
    MaxUsers    = 100
    Kvref= {
      uri= "https://accesvault.vault.azure.net/secrets/Test"
    }
  })
}

resource "azurerm_app_configuration_key" "json_config" {
  configuration_store_id = azurerm_app_configuration.appconfig.id

  key          = "MySettings:Config"
  label        = "Developement"
  content_type = "application/json"
  value = file("${path.module}/test.json")

}
