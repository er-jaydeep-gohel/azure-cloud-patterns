# Active/Passive Disaster Recovery Architecture (Terraform Template)

This module deploys a robust Disaster Recovery (DR) solution using Azure Traffic Manager with Priority Routing to failover from a Primary region to a Secondary region.

## 💡 Use Cases

- **Disaster Recovery**: Protect against regional outages.
- **Business Continuity**: Ensure critical applications remain available.
- **Cost Optimization**: Keep the secondary region in a lower tier or scaled down until needed (though this template deploys identical tiers for simplicity).

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Traffic Manager**: A DNS-based traffic load balancer.
    - **Routing Method**: `Priority`.
- **Primary Region (Active)**:
    - **App Service Plan**: Compute resources.
    - **Web App**: Application instance.
    - **Priority**: 1 (Traffic goes here by default).
- **Secondary Region (Passive/Standby)**:
    - **App Service Plan**: Compute resources.
    - **Web App**: Application instance.
    - **Priority**: 2 (Traffic only goes here if Primary is unhealthy).
- **Endpoints**: Both Web Apps are registered as endpoints in the Traffic Manager profile.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/13-active-passive-dr
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=mydr" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=mydr" -var="environment=dev"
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
- **Verification**:
    1. Visit the Traffic Manager URL. You should see "Primary (Active)".
    2. Stop the Primary Web App in the Azure Portal.
    3. Wait for Traffic Manager to detect the failure (approx. 30s - 1m).
    4. Refresh the Traffic Manager URL. You should see "Secondary (Passive)".

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=mydr" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)