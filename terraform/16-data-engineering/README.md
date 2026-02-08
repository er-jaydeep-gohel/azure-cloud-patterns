# Data Engineering Architecture (Terraform Template)

This module deploys a modern data engineering platform on Azure, featuring Data Lake Storage Gen2, Data Factory, and Databricks.

## 💡 Use Cases

- **Big Data Analytics**: Process and analyze large datasets.
- **ETL/ELT Pipelines**: Orchestrate data movement and transformation.
- **Data Science**: Collaborative environment for machine learning and data exploration.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Data Lake Storage Gen2 (ADLS)**:
    - **Hierarchical Namespace**: Enabled for file system semantics.
    - **Container**: `raw-data` for landing data.
- **Azure Data Factory (ADF)**:
    - **Managed Identity**: System-assigned identity enabled.
- **Azure Databricks Workspace**:
    - **SKU**: Standard.
- **Security**:
    - **User Assigned Managed Identity (UAMI)**: Used for secure, passwordless access to ADLS from external apps/scripts.
    - **RBAC**: UAMI and ADF Managed Identity are granted `Storage Blob Data Contributor` on the ADLS account.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/16-data-engineering
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=mydata" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=mydata" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `adls_endpoint` | The DFS endpoint for ADLS Gen2. |
| `adf_name` | Name of the Data Factory. |
| `databricks_workspace_url` | URL to access the Databricks workspace. |

## 🧪 Sample Application

A **Python Script** (`app/ingest.py`) is included to demonstrate secure data ingestion.
- **Functionality**: Uploads a sample CSV file to the `raw-data` container in ADLS.
- **Authentication**: Uses `DefaultAzureCredential` (supports UAMI, Azure CLI, etc.).
- **Usage**:
    ```bash
    export ADLS_ENDPOINT="<your-adls-endpoint>"
    export ADLS_FILESYSTEM="raw-data"
    python app/ingest.py
    ```

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=mydata" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)