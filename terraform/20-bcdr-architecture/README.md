# BCDR Architecture (Terraform Template)

This module deploys a robust **Business Continuity and Disaster Recovery (BCDR)** foundation using Azure Recovery Services Vault.

## 💡 Use Cases

- **Data Protection**: Automated backup for Azure Virtual Machines, SQL Databases, and File Shares.
- **Disaster Recovery**: Orchestrate replication and failover of workloads to a secondary region (ASR).
- **Compliance**: Meet regulatory requirements for data retention.

## 🏗️ Architecture

This template provisions the following resources:

- **Recovery Services Vault (RSV)**:
    - **SKU**: Standard.
    - **Soft Delete**: Enabled (protection against accidental deletion).
- **Backup Policy (VM)**:
    - **Frequency**: Daily at 23:00 UTC.
    - **Retention**: 30 days daily, 12 weeks weekly, 12 months monthly.
- **Storage Account**:
    - **Purpose**: Staging area for Site Recovery or diagnostics.
- **Security**:
    - **User Assigned Managed Identity (UAMI)**: For secure management access.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/20-bcdr-architecture
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=mybcdr" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=mybcdr" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `recovery_services_vault_name` | Name of the RSV. |
| `backup_policy_id` | ID of the created VM Backup Policy. |

## 🧪 Sample Application

A **Python Script** (`app/manage_backup.py`) is included to inspect the vault.
- **Functionality**: Connects to the RSV and lists protected items.
- **Usage**:
    ```bash
    export AZURE_SUBSCRIPTION_ID="<sub-id>"
    export AZURE_RESOURCE_GROUP="<rg-name>"
    export AZURE_RECOVERY_VAULT_NAME="<rsv-name>"
    python app/manage_backup.py
    ```

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=mybcdr" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)