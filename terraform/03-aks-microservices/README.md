# Microservices on AKS (Terraform Template)

This module deploys a production-ready Kubernetes environment using Azure Kubernetes Service (AKS) for hosting microservices.

## 💡 Use Cases

- **Microservices Orchestration**: Manage complex, distributed applications with many services.
- **Containerized Workloads**: Run Docker containers at scale.
- **CI/CD Targets**: A robust destination for automated deployment pipelines.
- **High Availability**: resilient infrastructure for mission-critical apps.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Kubernetes Service (AKS)**: Managed Kubernetes cluster.
    - **System Node Pool**: For system pods (CoreDNS, Metrics Server).
    - **User Node Pool**: For application workloads.
- **Azure Container Registry (ACR)**: Private registry for Docker images.
    - **Integration**: AKS is granted `AcrPull` permission to pull images.
- **Log Analytics Workspace**: Centralized logging for container insights.
- **User Assigned Managed Identity**: Identity for the AKS cluster control plane.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **kubectl** (optional, for interacting with the cluster)
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/03-aks-microservices
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myaks" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myaks" -var="environment=dev"
```

### 5. Connect to Cluster
After deployment, configure `kubectl`:
```bash
az aks get-credentials --resource-group <rg_name> --name <aks_name>
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |
| `location` | Azure region. | `eastus` | `string` |
| `node_count` | Number of worker nodes. | `1` | `number` |
| `vm_size` | VM size for nodes. | `Standard_DS2_v2` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `aks_cluster_name` | Name of the created AKS cluster. |
| `acr_login_server` | Login server URL for the Container Registry. |
| `aks_kube_config` | Raw kubeconfig (sensitive). |

## 🧪 Sample Application

A sample **Python Flask** application with a `Dockerfile` and Kubernetes manifests (`deployment.yaml`, `service.yaml`) is included in the `app/` directory.
- **Workflow**: Build image -> Push to ACR -> Deploy to AKS.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myaks" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)