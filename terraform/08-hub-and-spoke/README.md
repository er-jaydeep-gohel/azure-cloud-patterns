# Hub-and-Spoke Network Architecture (Terraform Template)

This module deploys a classic Hub-and-Spoke network topology in Azure, featuring a central Hub VNet with Azure Bastion and a connected Spoke VNet for workloads.

## 💡 Use Cases

- **Network Isolation**: Segregate workloads into different Spoke VNets.
- **Centralized Management**: Shared services (Firewall, Bastion, VPN) in the Hub.
- **Secure Access**: Access VMs via Bastion without exposing public IPs.
- **Enterprise Scale**: Standard pattern for scaling Azure networking.

## 🏗️ Architecture

This template provisions the following resources:

- **Hub VNet**: The central connectivity hub.
    - **Azure Bastion**: Managed PaaS service for secure RDP/SSH access.
    - **GatewaySubnet**: (Placeholder for VPN/ExpressRoute).
- **Spoke VNet**: The workload network.
    - **Workload Subnet**: Hosts the application VMs.
- **VNet Peering**: Bi-directional connection between Hub and Spoke.
- **Linux Virtual Machine**: A sample workload in the Spoke VNet.
    - **No Public IP**: Accessible only via Bastion.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/08-hub-and-spoke
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=mynet" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=mynet" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |
| `location` | Azure region. | `eastus` | `string` |
| `admin_username` | VM Admin Username. | `azureuser` | `string` |
| `admin_password` | VM Admin Password. | *(Sensitive)* | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `hub_vnet_id` | Resource ID of the Hub VNet. |
| `spoke_vnet_id` | Resource ID of the Spoke VNet. |
| `bastion_public_ip` | Public IP to connect to Bastion. |
| `vm_private_ip` | Private IP of the Spoke VM. |

## 🧪 Sample Application

A simple **Python HTTP Server** script is injected into the VM via `custom_data` (cloud-init).
- **Verification**: Connect to the VM via Bastion and `curl localhost:8000` to see the response.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=mynet" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)