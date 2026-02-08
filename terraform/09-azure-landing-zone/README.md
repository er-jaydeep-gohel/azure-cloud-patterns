# Azure Landing Zone Architecture (Terraform Template)

This module deploys a foundational Azure Landing Zone structure using Management Groups and Azure Policy to enforce governance and compliance at scale.

## 💡 Use Cases

- **Governance**: Enforce organizational standards (e.g., allowed regions, tagging).
- **Hierarchy**: Organize subscriptions logically (Platform vs. Landing Zones).
- **Compliance**: Audit resources against regulatory requirements.
- **Scale**: Manage policies across hundreds of subscriptions efficiently.

## 🏗️ Architecture

This template provisions the following resources:

- **Management Group Hierarchy**:
    - **Root Group**: Top-level organization group.
    - **Platform**: For shared services (Identity, Connectivity).
    - **Landing Zones**: For application workloads.
    - **Sandbox**: For experimentation.
- **Azure Policy Definition**: A custom policy example ("Allowed Locations").
- **Policy Assignment**: Assigns the policy to the Root Management Group, enforcing it on all children.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**
- **Permissions**: You must have `Owner` or `Contributor` access at the Tenant Root Group scope to create Management Groups.

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/09-azure-landing-zone
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="root_id=myorg" -var="root_name=MyOrganization"
```

### 4. Apply
```bash
terraform apply -var="root_id=myorg" -var="root_name=MyOrganization"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `root_id` | ID for the Root Management Group. | `myorg` | `string` |
| `root_name` | Display name for the Root Group. | `My Organization` | `string` |
| `allowed_locations` | List of Azure regions allowed for deployment. | `["eastus", "westus"]` | `list` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `root_management_group_id` | ID of the created Root Management Group. |
| `landing_zones_management_group_id` | ID of the Landing Zones group. |

## 🧪 Sample Application

A **Python Compliance Script** (`compliance_check.py`) is included in the `app/` directory.
- **Functionality**: Scans the subscription to identify resources that are non-compliant with the assigned policies.
- **Usage**: Run locally or in CI/CD to validate governance.

## 🧹 Clean Up

```bash
terraform destroy -var="root_id=myorg"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)