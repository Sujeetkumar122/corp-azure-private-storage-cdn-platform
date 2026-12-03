check "environment_name_validation" {
  assert {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Variable 'environment' must be one of: 'dev', 'stage', or 'prod'."
  }
}

check "vnet_address_space_check" {
  assert {
    condition     = alltrue([for vnet in var.vnets : length(vnet.address_space) > 0])
    error_message = "Every VNet must define at least one CIDR block."
  }
}
