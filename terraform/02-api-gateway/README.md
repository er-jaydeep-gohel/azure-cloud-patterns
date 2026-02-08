# Azure API Gateway Architecture (Terraform Template)

This module deploys a robust API management solution using Azure API Management (APIM) fronting an Azure Function App backend.

## 💡 Use Cases

- **API Facade**: Create a unified entry point for multiple backend services.
- **Legacy Modernization**: Wrap legacy SOAP/REST services with a modern API layer.
- **Serverless APIs**: Expose Azure Functions securely with rate limiting and policies.
- **Monetization**: Manage API keys, subscriptions, and developer portals.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure API Management (APIM)**: The API Gateway for routing, throttling, and securing API calls.
- **Azure Function App (Consumption)**: A serverless backend service (Python).
- **Azure Key Vault**: Stores secrets and API keys.
- **Application Insights**: integrated monitoring for both APIM and Functions.
- **APIM Policy**: Configures the API to route requests to the Function App.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/02-api-gateway
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myapi" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myapi" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |
| `location` | Azure region. | `eastus` | `string` |
| `publisher_name` | Name of the API publisher (for APIM). | `My Company` | `string` |
| `publisher_email` | Email of the API publisher. | `admin@example.com` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `apim_gateway_url` | The public URL of the API Management Gateway. |
| `function_app_name` | Name of the backend Function App. |

## 🧪 Sample Application

A sample **Python Azure Function** (HTTP Trigger) is included in the `app/` directory.
- **Functionality**: Returns a "Hello World" message.
- **Integration**: The APIM instance is pre-configured to import this function as an API operation.

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myapi" -var="environment=dev"
```

---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)