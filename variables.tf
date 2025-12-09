variable "resource_group_name" {
  type        = string
  description = "Name of the Azure resource group"
  default = "TF-AppConfig-RG"
}

variable "location" {
  type        = string
  default     = "eastus"
  description = "Azure region"
}

variable "app_config_name" {
  type        = string
  description = "Base name for the App Configuration instance"
  default = "TfAppConfigDemo-221"
}

variable "environment" {
  type        = string
  default     = "dev"
}

variable "api_base_url" {
  type        = string
  description = "Base URL for your API"
  default = "google.com"
}