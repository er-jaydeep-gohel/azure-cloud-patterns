# Identity Architecture (Terraform Template)

This module deploys a comprehensive Identity and Access Management (IAM) foundation using Azure Active Directory (Entra ID), Service Principals, and Managed Identities.

## 💡 Use Cases

- **Application Authentication**: Create identities for apps to authenticate against Azure AD.
- **Secret Management**: Securely rotate and store Service Principal credentials.
- **Passwordless Access**: Use Managed Identities to eliminate secrets in code.
- **RBAC Management**: Automate role assignments for identities.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure AD Application**: Represents the application definition in Entra ID.
- **Service Principal (SP)**: The instance of the app in the directory, used for login.
- **Service Principal Password**: A client secret generated for the SP.
- **User Assigned Managed Identity (UAMI)**: A managed identity for Azure resources.
- **Azure Key Vault**: Securely stores the generated SP Client Secret.
    - **Access Policy**: The UAMI is granted permission to *read* the secret from Key Vault.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**
- **Permissions**: You need permissions to create App Registrations in Azure AD (e.g., Application Administrator or Global Administrator).

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/11-identity
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myid" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myid" -var="environment=dev"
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
| `azure_ad_app_id` | Client ID of the App Registration. |
| `service_principal_id` | Object ID of the Service Principal. |
| `key_vault_name` | Name of the Key Vault storing the secret. |
| `secret_name` | Name of the secret containing the SP password. |

## 🧪 Sample Application

A **Python Auth Script** (`auth_test.py`) is included in the `app/` directory.
- **Flow**:
    1. Authenticates as the UAMI to retrieve the SP Secret from Key Vault.
    2. Uses the retrieved Secret to authenticate as the Service Principal.
- **Demonstrates**: Secure secret retrieval and Service Principal login flows.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myid" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)