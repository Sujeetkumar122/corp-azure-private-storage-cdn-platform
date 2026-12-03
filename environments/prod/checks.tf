check "environment_name_validation" {
  assert {
    condition     = var.environment == "prod"
    error_message = "Production configuration must set 'environment' strictly to 'prod'."
  }
}

check "vnet_address_space_check" {
  assert {
    condition     = alltrue([for vnet in var.vnets : length(vnet.address_space) > 0])
    error_message = "Every VNet must define at least one CIDR block."
  }
}
