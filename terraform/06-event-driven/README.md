# Event-Driven Architecture (Terraform Template)

This module deploys a robust event-driven system using Azure Event Grid and Azure Service Bus to decouple producers and consumers.

## 💡 Use Cases

- **Decoupled Microservices**: Asynchronous communication between services.
- **Load Leveling**: Buffer high-volume requests using Service Bus queues.
- **Fan-out**: Distribute a single event to multiple handlers via Event Grid.
- **Reliable Messaging**: Ensure message delivery with Service Bus.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure Event Grid Topic**: The entry point for events.
- **Azure Service Bus Namespace & Queue**: Reliable message queuing.
- **Event Grid Subscription**: Forwards events from the Topic to the Service Bus Queue.
- **Azure Function App**: Consumes messages from the Service Bus Queue.
- **Azure Storage Account**: For Function App state.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/06-event-driven
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myevent" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myevent" -var="environment=dev"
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
| `event_grid_topic_endpoint` | Endpoint for publishing events. |
| `service_bus_queue_name` | Name of the queue buffering events. |
| `function_app_name` | Name of the consumer Function App. |

## 🧪 Sample Application

A sample **Python Azure Function** is included in the `app/` directory.
- **Trigger**: Service Bus Queue Trigger.
- **Flow**: Event Grid -> Service Bus Queue -> Function App (Process Message).

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myevent" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)