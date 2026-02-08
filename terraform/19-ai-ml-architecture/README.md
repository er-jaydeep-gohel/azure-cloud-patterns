# AI/ML Architecture (Private) (Terraform Template)

This module deploys a secure, enterprise-grade **MLOps** platform using Azure Machine Learning, with **strict network isolation** via Private Endpoints.

## 💡 Use Cases

- **Secure Model Training**: Train models on data that cannot leave the private network.
- **Regulated Industries**: Finance, Healthcare, and Government sectors requiring strict compliance.
- **MLOps**: End-to-end machine learning lifecycle management.

## 🏗️ Architecture

This template provisions the following resources, all secured within a Virtual Network:

- **Virtual Network (VNet)**:
    - **Subnets**: `snet-private-endpoints`, `snet-compute`.
- **Azure Machine Learning Workspace**:
    - **Public Access**: Disabled.
    - **Private Endpoint**: Enabled.
- **Dependencies (All with Private Endpoints)**:
    - **Azure Storage Account** (Blob & File).
    - **Azure Key Vault**.
    - **Azure Container Registry (ACR)** (Premium SKU).
- **AML Compute Cluster**:
    - **Public IP**: Disabled (Nodes communicate via VNet).
- **Private DNS Zones**:
    - Configured for all services (`api.azureml.ms`, `blob.core.windows.net`, etc.) to ensure internal name resolution.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**
- **VPN / Jumpbox**: Since public access is disabled, you must be connected to the VNet to access the Workspace or run the sample app.

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/19-ai-ml-architecture
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myai" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myai" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `aml_workspace_name` | Name of the AML Workspace. |
| `aml_workspace_private_ip` | Private IP address of the Workspace. |
| `vnet_id` | ID of the Virtual Network. |

## 🧪 Sample Application

A **Python Script** (`app/control_aml.py`) is included to verify connectivity.
> **Note**: This script MUST be run from a machine inside the VNet (e.g., a Jumpbox VM) or via VPN.

- **Functionality**: Connects to the Workspace via Private Endpoint and lists compute resources.
- **Usage**:
    ```bash
    export AZURE_SUBSCRIPTION_ID="<sub-id>"
    export AZURE_RESOURCE_GROUP="<rg-name>"
    export AZURE_AML_WORKSPACE_NAME="<ws-name>"
    python app/control_aml.py
    ```

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myai" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)