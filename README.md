# Corporate Azure Private Storage & Private Endpoint Platform

## Overview
Enterprise-grade, zero-trust **Azure Storage Account & Private Endpoint Architecture** deployed using 100% pure Terraform HCL. Disables public network access, enforces TLS 1.2+, resolves traffic strictly over **Private DNS Zones (`privatelink.blob.core.windows.net`)**, and stores storage security secrets in **Azure Key Vault**.

---

## Architecture Topology
```text
+----------------------------------------------------------------------------------------------------+
|                              VIRTUAL NETWORK (Zero-Trust Storage Network)                          |
|                                                                                                    |
|  [ Private Endpoint Subnet ]                                  [ Private DNS Zone ]                 |
|   • Private Endpoint (pe-st-...)  ───────────────────────────► privatelink.blob.core.windows.net   |
|     └── Subresource: blob (Static VNet Private IP)             └── Linked directly to VNet         |
|                                                                                                    |
|  [ Storage & Security ]                                                                            |
|   • Azure Storage Account (public_network_access_enabled = false, TLS1_2, Containers)              |
|   • Azure Key Vault (Soft Delete + Purge Protection)                                               |
+----------------------------------------------------------------------------------------------------+
```

---

## Repository Directory Structure
Zero loose `.tf` files in root.
```text
corp-azure-private-storage-cdn-platform/
├── .gitignore
├── .tflint.hcl                        # Enterprise TFLint Azure ruleset
├── README.md                          # Architecture & operational runbook
├── environments/
│   ├── dev/                           # provider.tf, data.tf, variables.tf, main.tf, outputs.tf, checks.tf, terraform.tfvars
│   └── prod/                          # provider.tf, data.tf, variables.tf, main.tf, outputs.tf, checks.tf, terraform.tfvars
└── modules/
    ├── azurerm_resource_group/
    ├── azurerm_virtual_network/
    ├── azurerm_private_dns/
    ├── azurerm_storage_account/
    ├── azurerm_private_endpoint/
    └── azurerm_key_vault/
```

---

## Quick Start
```bash
cd environments/dev
terraform init
terraform plan -out=dev.tfplan
terraform apply dev.tfplan
```
