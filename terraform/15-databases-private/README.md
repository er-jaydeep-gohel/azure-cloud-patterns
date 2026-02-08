# Databases with Private Endpoints (Terraform Template)

This module deploys Azure SQL, MySQL, and PostgreSQL databases secured with Private Endpoints and configured for User Assigned Managed Identity (UAMI) authentication.

## 💡 Use Cases

- **Enhanced Security**: Databases are not accessible from the public internet.
- **Identity-Based Access**: Use Azure AD identities instead of passwords.
- **Compliance**: Meet strict data protection requirements.

## 🏗️ Architecture

This template provisions the following resources:

- **Virtual Network (VNet)**:
    - **Endpoints Subnet**: Hosts Private Endpoints.
    - **VM Subnet**: Hosts the Jumpbox VM.
- **Databases**:
    - **Azure SQL Server & Database**.
    - **Azure MySQL Flexible Server**.
    - **Azure PostgreSQL Flexible Server**.
- **Security**:
    - **Private Endpoints**: Connects databases to the VNet.
    - **User Assigned Managed Identity (UAMI)**: Set as the Azure AD Admin for all databases.
- **Jumpbox VM**: A Linux VM with the UAMI assigned, used to verify connectivity.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/15-databases-private
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=mydb" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=mydb" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |
| `admin_password` | Admin password for DBs and VM. | *(Sensitive)* | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `sql_server_fqdn` | FQDN of the SQL Server. |
| `vm_public_ip` | Public IP of the Jumpbox VM. |

## 🧪 Verification

1. **SSH into the Jumpbox**:
    ```bash
    ssh azureuser@<vm_public_ip>
    ```
2. **Run the Test Script**:
    The `app/test_connectivity.py` script demonstrates how to acquire an access token using the assigned UAMI. You can copy this script to the VM and run it to verify that the VM can authenticate to the databases without a password.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=mydb" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)