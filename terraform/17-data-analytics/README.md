# Data Analytics Architecture (Terraform Template)

This module deploys an enterprise-grade analytics platform using Azure Synapse Analytics, integrating Data Warehousing (SQL Pool) and Big Data Processing (Spark Pool).

## 💡 Use Cases

- **Enterprise Data Warehousing**: Centralized repository for structured data.
- **Big Data Processing**: Analyze large volumes of unstructured data using Spark.
- **Unified Analytics**: Combine SQL and Spark in a single workspace.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Synapse Workspace**: The unified analytics service.
    - **Managed Identity**: System-assigned identity enabled.
- **Azure Data Lake Storage Gen2 (ADLS)**:
    - **Primary Storage**: Linked to the Synapse Workspace.
- **Dedicated SQL Pool**:
    - **SKU**: DW100c (Cost-effective starting point).
- **Apache Spark Pool**:
    - **Node Size**: Small (Memory Optimized).
    - **Auto-scale**: Enabled (3-3 nodes).
    - **Auto-pause**: Enabled (15 minutes).
- **Security**:
    - **User Assigned Managed Identity (UAMI)**: For secure access to resources.
    - **RBAC**: Synapse MSI and UAMI are granted `Storage Blob Data Contributor` on the ADLS account.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/17-data-analytics
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myanalytics" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myanalytics" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |
| `sql_admin_password` | SQL Admin Password. | *(Sensitive)* | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `synapse_workspace_name` | Name of the Synapse Workspace. |
| `synapse_sql_endpoint` | Endpoint for the Dedicated SQL Pool. |
| `synapse_sql_ondemand_endpoint` | Endpoint for Serverless SQL. |
| `synapse_dev_endpoint` | Endpoint for Synapse Studio. |

## 🧪 Sample Application

A **Python Script** (`app/query_synapse.py`) is included to demonstrate connectivity.
- **Functionality**: Acquires an Azure AD token for Synapse SQL using `DefaultAzureCredential` (UAMI).
- **Usage**:
    ```bash
    export SYNAPSE_SQL_ENDPOINT="<your-sql-endpoint>"
    python app/query_synapse.py
    ```

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myanalytics" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)