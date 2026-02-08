# Cosmos DB Global Distribution (Terraform Template)

This module deploys a globally distributed Azure Cosmos DB account (SQL API) with multi-region replication.

## 💡 Use Cases

- **Global Scale**: Serve users worldwide with low latency by replicating data to their region.
- **High Availability**: Automatic failover to secondary regions in case of outages.
- **Elastic Scalability**: Handle massive throughput requirements.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Cosmos DB Account (SQL API)**:
    - **Consistency Level**: Session (default).
    - **Write Region**: Primary location (e.g., East US).
    - **Read Region**: Secondary location (e.g., West US).
    - **Automatic Failover**: Enabled.
- **SQL Database**: A logical container for collections.
- **SQL Container**: Stores JSON documents.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/14-cosmos-db-global
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=mycosmos" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=mycosmos" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |
| `location` | Primary (Write) Region. | `eastus` | `string` |
| `failover_location` | Secondary (Read) Region. | `westus` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `cosmos_db_endpoint` | The URI for the Cosmos DB account. |
| `cosmos_db_primary_key` | The master key for authentication (Sensitive). |

## 🧪 Sample Application

A **Python Script** (`app.py`) is included in the `app/` directory.
- **Functionality**: Connects to the database using **User Assigned Managed Identity (UAMI)** (or your local Azure CLI credential), creates a "ToDo" item, and reads it back.
- **Usage**:
    ```bash
    export COSMOS_ENDPOINT="<your-endpoint>"
    # Ensure you are logged in via 'az login' if running locally, 
    # or that the environment has the UAMI assigned.
    python app.py
    ```

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=mycosmos" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)