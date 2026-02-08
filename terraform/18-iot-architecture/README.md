# IoT Architecture (Terraform Template)

This module deploys a scalable IoT platform using Azure IoT Hub, Device Provisioning Service (DPS), and Stream Analytics.

## 💡 Use Cases

- **Device Management**: Securely connect and manage millions of IoT devices.
- **Real-time Telemetry**: Ingest and process streaming data from sensors.
- **Zero-touch Provisioning**: Automatically register devices to the correct IoT Hub.

## 🏗️ Architecture

This template provisions the following resources:

- **Azure IoT Hub**:
    - **SKU**: S1 (Standard).
    - **Identity**: System-assigned identity enabled.
- **Device Provisioning Service (DPS)**:
    - **Linked Hub**: Connected to the provisioned IoT Hub.
- **Azure Stream Analytics (ASA)**:
    - **Job**: Configured with a basic query shell (Input -> Output).
- **Storage Account**:
    - **Container**: `telemetry` for data archiving or ASA checkpoints.
- **Security**:
    - **User Assigned Managed Identity (UAMI)**: For secure access to resources.

## 🛠️ Prerequisites

- **Terraform** (v1.0+)
- **Azure CLI**
- **Azure Subscription**

## 🚀 Getting Started

### 1. Navigate to Directory
```bash
cd terraform/18-iot-architecture
```

### 2. Initialize
```bash
terraform init
```

### 3. Plan
```bash
terraform plan -var="project_name=myiot" -var="environment=dev"
```

### 4. Apply
```bash
terraform apply -var="project_name=myiot" -var="environment=dev"
```

## ⚙️ Inputs

| Name | Description | Default | Type |
|------|-------------|---------|------|
| `project_name` | Project name. | `demo` | `string` |
| `environment` | Environment name. | `dev` | `string` |

## 📤 Outputs

| Name | Description |
|------|-------------|
| `iot_hub_name` | Name of the IoT Hub. |
| `iot_hub_hostname` | Hostname of the IoT Hub (e.g., `myhub.azure-devices.net`). |
| `dps_id_scope` | ID Scope for DPS. |

## 🧪 Sample Application

A **Python Script** (`app/device_simulator.py`) is included to simulate a device.
- **Functionality**: Connects to IoT Hub and sends random temperature/humidity telemetry.
- **Usage**:
    1.  Create a device in IoT Hub (via Portal or CLI) and get its connection string.
    2.  Run the simulator:
    ```bash
    export IOTHUB_DEVICE_CONNECTION_STRING="<your-device-connection-string>"
    python app/device_simulator.py
    ```

## 🧹 Clean Up

```bash
terraform destroy -var="project_name=myiot" -var="environment=dev"
```
---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)