# Serverless Architecture (Terraform Template)

This module deploys a purely serverless architecture using Azure Functions, Logic Apps, and Event Grid for event-driven workflows.

## 💡 Use Cases

- **Event Processing**: React to file uploads, database changes, or IoT messages.
- **Workflow Automation**: Orchestrate business processes with Logic Apps.
- **Glue Code**: Connect disparate systems (e.g., SaaS to Database) with minimal code.
- **Scheduled Tasks**: Run periodic cleanup or reporting jobs.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Function App (Consumption)**: Runs code on-demand (Python).
- **Azure Logic App (Standard/Consumption)**: Visual workflow orchestration.
- **Azure Event Grid Topic**: Pub/Sub messaging backbone.
- **Azure Storage Account**: Required for Function App state and file storage.
- **Application Insights**: Monitoring for serverless components.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/05-serverless
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myserverless" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myserverless" -var="environment=dev"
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
| `function_app_name` | Name of the Function App. |
| `event_grid_topic_endpoint` | Endpoint URL for the Event Grid Topic. |
| `logic_app_name` | Name of the Logic App. |

## 🧪 Sample Application

A sample **Python Azure Function** is included in the `app/` directory.
- **Trigger**: Configured to be triggered by Event Grid events.
- **Logic**: Logs the event data (demonstrating the event flow).

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myserverless" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)