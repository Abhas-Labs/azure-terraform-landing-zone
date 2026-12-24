# 🏗️ Azure Terraform Enterprise Landing Zone

Production-grade, modular **Terraform** framework implementing **Microsoft Cloud Adoption Framework (CAF)** Landing Zone patterns with a **Hub-and-Spoke** network topology, **Zero-Trust** NSG micro-segmentation, and automated **DevSecOps** CI/CD validation.

---

## ✨ Key Terraform Patterns Implemented

- **`map(object(...))` Variables:** Strongly typed maps for multi-environment spokes, subnets, and NSG rules.
- **`for_each` Meta-Argument:** Iterative provisioning of spoke VNets, subnets, peerings, and NSGs without index-shift drift.
- **Reusable Modules:** Clean separation between root composition and `./modules/hub-spoke-network`.
- **`dynamic` Blocks:** Data-driven `dynamic "security_rule"` blocks inside Network Security Groups for maintainable, zero-duplication firewall rules.

---

## 🧭 Architecture Overview

```
                    [ Hub VNet (10.0.0.0/16) ]
                     |-- AzureFirewallSubnet
                     |-- GatewaySubnet
                     `-- SharedServicesSubnet
                                |
           +--------------------+--------------------+
           | (VNet Peering)                          | (VNet Peering)
           v                                         v
[ Spoke: Production (10.10.0.0/16) ]     [ Spoke: UAT (10.20.0.0/16) ]
  |-- App Tier Subnet + NSG                |-- App Tier Subnet + NSG
  |-- Data Tier Subnet + NSG               |-- Data Tier Subnet + NSG
  `-- Private Endpoints Subnet             `-- Private Endpoints Subnet
```

---

## 📁 Repository Structure

```text
azure-terraform-landing-zone/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── .github/
│   └── workflows/
│       └── terraform-ci.yml
└── modules/
    └── hub-spoke-network/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

---

## 🚀 Quick Start

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -out=tfplan
```

---

## 🔐 Remote State & Security Best Practices

- Remote state stored in an encrypted **Azure Storage Account** with blob lease locking and **Managed Identity** authentication.
- Automated `tflint`, `checkov`, `trivy`, and `infracost` checks run on every Pull Request before merge.
