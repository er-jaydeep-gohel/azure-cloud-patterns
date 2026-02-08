# Azure Front Door + WAF Architecture (Terraform Template)

This module deploys a secure, global load balancing solution using Azure Front Door with Web Application Firewall (WAF) protecting a backend Web App.

## 💡 Use Cases

- **Global Load Balancing**: Route users to the nearest available backend.
- **Security (WAF)**: Protect against common web attacks (SQLi, XSS) at the edge.
- **SSL Offloading**: Terminate HTTPS at the edge for performance.
- **High Availability**: Automatic failover if a region goes down.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Front Door (Standard/Premium)**: Global CDN and Load Balancer.
    - **Endpoint**: The public entry point.
    - **Origin Group**: Contains the backend(s).
    - **Route**: Maps traffic from endpoint to origin.
- **Azure Application Gateway (WAF v2)**: Regional load balancer with WAF.
    - **WAF Policy**: Security rules (OWASP).
- **Azure Web App**: The backend application (protected behind App Gateway).
- **Virtual Network (VNet)**: Hosts the Application Gateway.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/07-front-door-waf
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myfd" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myfd" -var="environment=dev"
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
| `front_door_endpoint` | The global URL for accessing the application. |
| `app_gateway_public_ip` | Public IP of the regional App Gateway. |
| `backend_webapp_url` | Direct URL of the backend (should be locked down in prod). |

## 🧪 Sample Application

A sample **Python Flask** web application is included in the `app/` directory.
- **Deployment**: Deployed to the backend Azure Web App.
- **Verification**: Access via the Front Door URL to test routing and WAF protection.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myfd" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)