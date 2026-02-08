# Zero Trust Architecture (Terraform Template)

This module deploys a highly secure "Zero Trust" environment where resources are locked down by default and accessed only via explicit, identity-based verification.

## 💡 Use Cases

- **High Security Environments**: Banking, Healthcare, Government workloads.
- **Data Exfiltration Prevention**: Prevent public access to data stores.
- **Identity-Based Access**: Replace connection strings/keys with Azure AD identities.
- **Network Isolation**: Ensure traffic stays on the Microsoft backbone network.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Key Vault**:
    - **Public Access**: DISABLED.
    - **Access Control**: RBAC (Role Based Access Control).
    - **Connectivity**: Private Endpoint only.
- **Azure Storage Account**:
    - **Public Access**: DISABLED.
    - **Connectivity**: Private Endpoint only.
- **User Assigned Managed Identity (UAMI)**:
    - The trusted identity granted access to these resources.
- **Private Endpoints & DNS**:
    - Connects PaaS services securely to the VNet.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/10-zero-trust
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myzt" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myzt" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |
| `location` | Azure region. | `eastus` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `key_vault_name` | Name of the locked-down Key Vault. |
| `storage_account_name` | Name of the locked-down Storage Account. |
| `kv_private_endpoint_ip` | Private IP address of the Key Vault. |

## 🧪 Sample Application

A **Python Secure Access Script** (`secure_app.py`) is included in the `app/` directory.
- **Functionality**: Demonstrates how to connect to these private resources using `DefaultAzureCredential`.
- **Note**: This script must be run from *within* the VNet (e.g., on a VM) to reach the Private Endpoints.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myzt" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)