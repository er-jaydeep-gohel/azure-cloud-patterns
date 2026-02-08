# Azure Container Apps Architecture (Terraform Template)

This module deploys a serverless container environment using Azure Container Apps (ACA), ideal for microservices without the complexity of Kubernetes management.

## 💡 Use Cases

- **Serverless Microservices**: Run containers that scale to zero when idle.
- **Event-Driven Processing**: Scale based on KEDA triggers (HTTP, Queues, Event Hubs).
- **Background Jobs**: Run scheduled or event-triggered containerized tasks.
- **API Endpoints**: Host lightweight APIs with built-in ingress and traffic splitting.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Container Apps Environment**: The secure boundary and environment for container apps.
- **Azure Container Registry (ACR)**: Stores container images.
- **Azure Container App**: A sample containerized application.
    - **Ingress**: Enabled (External/Public).
    - **Scaling**: Configured for HTTP traffic scaling.
- **Log Analytics Workspace**: Stores logs and metrics.
- **User Assigned Managed Identity**: For secure ACR pull access.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/04-container-apps
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myaca" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myaca" -var="environment=dev"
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
| `container_app_url` | The public URL of the deployed Container App. |
| `acr_login_server` | Login server URL for the Container Registry. |

## 🧪 Sample Application

A sample **Python** application with a `Dockerfile` is included in the `app/` directory.
- **Deployment**: The Terraform template builds the infrastructure, and the CI/CD pipeline (or manual steps) builds and deploys this app to the Container App resource.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myaca" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)