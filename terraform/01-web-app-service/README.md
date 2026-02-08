# Azure Web App on App Service (Terraform Template)

This module deploys a secure, scalable web application architecture using Azure App Service, Azure SQL Database, and Azure Key Vault.

## 💡 Use Cases

- **Monolithic Web Applications**: Ideal for hosting traditional web apps (Python, Node.js, .NET, Java).
- **Internal Line-of-Business Apps**: Securely host internal tools with managed identity integration.
- **CMS Hosting**: Run content management systems like WordPress or Drupal.
- **Rapid Prototyping**: Quickly deploy a web frontend with a managed database backend.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure App Service Plan (Linux)**: The compute infrastructure for the web app.
- **Azure Web App**: The hosting environment for your application code.
- **Azure SQL Database**: Managed relational database service.
- **Azure Key Vault**: Securely stores database connection strings and secrets.
- **User Assigned Managed Identity (UAMI)**:
    - Assigned to the Web App.
    - Granted access to Key Vault secrets (`Key Vault Secrets User`).
    - Used for passwordless authentication to Azure SQL (if configured).
- **Application Insights**: Monitoring and performance analytics.

## 🛠️ Prerequisites

Before you begin, ensure you have the following:

- **Terraform** (v1.0+) installed.
- **Azure CLI** installed and authenticated (`az login`).
- An active **Azure Subscription**.

## 🚀 Getting Started

### 1. Clone the Repository
Navigate to the module directory:
```bash
cd terraform/01-web-app-service
```

### 2. Initialize Terraform
Initialize the backend and download provider plugins:
```bash
terraform init
```

### 3. Plan the Deployment
Preview the resources that will be created. You can override default variables:
```bash
terraform plan -var="project_name=myproject" -var="environment=dev"
```

### 4. Deploy Infrastructure
Apply the configuration to create resources in Azure:
```bash
terraform apply -var="project_name=myproject" -var="environment=dev"
```
*Type `yes` when prompted to confirm.*

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Name of the project (used in resource naming). | `demo` | `string` |
| `environment` | Deployment environment (e.g., `dev`, `prod`). | `dev` | `string` |
| `location` | Azure region for resources. | `eastus` | `string` |
| `sql_admin_password` | Password for the SQL Server admin. | *(Sensitive)* | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `webapp_url` | The default URL of the deployed Web App. |
| `sql_server_fqdn` | Fully Qualified Domain Name of the SQL Server. |
| `key_vault_name` | Name of the created Key Vault. |

## 🧪 Sample Application

A sample **Python Flask** application is included in the `app/` directory.
- **Features**: Connects to Azure SQL and Key Vault using the Managed Identity.
- **Deployment**: The Terraform template configures the Web App to run this code (via GitHub Actions or manual zip deploy).

## 🧹 Clean Up

To remove all resources created by this module:
```bash
terraform destroy -var="project_name=myproject" -var="environment=dev"
```

---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)