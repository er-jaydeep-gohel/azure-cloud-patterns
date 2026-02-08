# Multi-Region Active/Active Architecture (Terraform Template)

This module deploys a highly available, global web application architecture using Azure Traffic Manager and redundant Web Apps across multiple regions.

## 💡 Use Cases

- **High Availability**: Ensure application uptime even if an entire Azure region fails.
- **Performance**: Route users to the geographically closest application instance.
- **Disaster Recovery**: Automatic failover capabilities.
- **Global Scale**: Serve users worldwide with low latency.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Traffic Manager**: A DNS-based traffic load balancer.
    - **Routing Method**: `Performance` (routes to the fastest endpoint).
- **Primary Region (e.g., East US)**:
    - **App Service Plan**: Compute resources.
    - **Web App**: Application instance.
- **Secondary Region (e.g., West US)**:
    - **App Service Plan**: Compute resources.
    - **Web App**: Application instance.
- **Endpoints**: Both Web Apps are registered as endpoints in the Traffic Manager profile.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/12-multi-region-active-active
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myglobal" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myglobal" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |
| `region_primary` | Primary Azure region. | `eastus` | `string` |
| `region_secondary` | Secondary Azure region. | `westus` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `traffic_manager_dns_name` | The global DNS URL for the application. |
| `primary_web_app_url` | Direct URL for the primary region instance. |
| `secondary_web_app_url` | Direct URL for the secondary region instance. |

## 🧪 Sample Application

A **Region-Aware Python Flask App** is included in the `app/` directory.
- **Functionality**: Displays a "Hello" message along with the region it is currently running in (injected via `REGION_NAME` env var).
- **Verification**: Visit the Traffic Manager URL. You should see the region name. Use a VPN to switch locations and observe the region change.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myglobal" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)