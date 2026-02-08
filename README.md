# ☁️ Azure Architecture Patterns Package

[![Azure](https://img.shields.io/badge/Azure-0078D4?style=for-the-badge&logo=microsoft-azure&logoColor=white)](https://azure.microsoft.com)
[![Documentation](https://img.shields.io/badge/Documentation-Comprehensive-green?style=for-the-badge)](architectures.md)
[![Architectures](https://img.shields.io/badge/Architectures-20+-blue?style=for-the-badge)](#architecture-index)
[![Well-Architected](https://img.shields.io/badge/Well--Architected-Framework-orange?style=for-the-badge)](https://learn.microsoft.com/azure/well-architected/)

> 🚀 **Comprehensive documentation and diagrams for common Azure architectures**, designed to adhere to the **Azure Well-Architected Framework**.

## ✨ Features

- 📚 **20+ Architecture Patterns** - Covering web apps, microservices, serverless, and more
- 🎨 **High-Quality Diagrams** - Visual representations in PNG and SVG formats
- 📖 **Detailed Documentation** - In-depth explanations, tables, and ASCII diagrams
- 🏗️ **Terraform Ready** - Infrastructure as Code templates included
- 🏭 **Industry Mapping** - Architecture patterns mapped to specific industries
- 🔒 **Security Focused** - Zero Trust, Identity, and BCDR architectures
- 🌍 **Global Designs** - Multi-region and disaster recovery patterns

## 📋 Table of Contents

- [🏠 Architecture Documentation](architectures.md)
- [🖼️ Diagrams Folder](diagrams/)
- [🛠️ Terraform Folder](terraform/)
- [🏭 Industry-Specific Mapping](industries-map.md)

---

## 🏗️ Architecture Index

### 🌐 Web & Application Architectures

#### 1️⃣ Web App on App Service
- 📄 [Architecture Documentation](architectures.md#web-app-on-app-service)
- 🖼️ [Diagram](diagrams/01-web-app-service.png)
- 🏷️ **Tags**: `web`, `app-service`, `paas`

#### 2️⃣ API Gateway Architecture
- 📄 [Architecture Documentation](architectures.md#api-gateway-architecture)
- 🖼️ [Diagram](diagrams/02-api-gateway.png)
- 🏷️ **Tags**: `api`, `gateway`, `microservices`

#### 3️⃣ Microservices on AKS
- 📄 [Architecture Documentation](architectures.md#microservices-on-aks)
- 🖼️ [Diagram](diagrams/03-aks-microservices.png)
- 🏷️ **Tags**: `kubernetes`, `aks`, `microservices`, `containers`

#### 4️⃣ Azure Container Apps Architecture
- 📄 [Architecture Documentation](architectures.md#azure-container-apps-architecture)
- 🖼️ [Diagram](diagrams/04-container-apps.png)
- 🏷️ **Tags**: `container-apps`, `serverless-containers`, `microservices`

#### 5️⃣ Serverless Architecture
- 📄 [Architecture Documentation](architectures.md#serverless-architecture)
- 🖼️ [Diagram](diagrams/05-serverless.png)
- 🏷️ **Tags**: `serverless`, `functions`, `event-driven`

#### 6️⃣ Event-driven Architecture
- 📄 [Architecture Documentation](architectures.md#event-driven-architecture)
- 🖼️ [Diagram](diagrams/06-event-driven.png)
- 🏷️ **Tags**: `events`, `messaging`, `async`

---

### 🔒 Security & Networking Architectures

#### 7️⃣ Azure Front Door + App Gateway WAF
- 📄 [Architecture Documentation](architectures.md#azure-front-door--app-gateway-waf)
- 🖼️ [Diagram](diagrams/07-front-door-waf.png)
- 🏷️ **Tags**: `waf`, `front-door`, `security`, `ddos`

#### 8️⃣ Hub-and-Spoke Network Architecture
- 📄 [Architecture Documentation](architectures.md#hub-and-spoke-network-architecture)
- 🖼️ [Diagram](diagrams/08-hub-and-spoke.svg)
- 🏷️ **Tags**: `networking`, `hub-spoke`, `vnet`

#### 9️⃣ Azure Landing Zone
- 📄 [Architecture Documentation](architectures.md#azure-landing-zone)
- 🖼️ [Diagram](diagrams/09-azure-landing-zone.svg)
- 🏷️ **Tags**: `landing-zone`, `enterprise`, `governance`

#### 🔟 Zero Trust Architecture
- 📄 [Architecture Documentation](architectures.md#zero-trust-architecture)
- 🖼️ [Diagram](diagrams/10-zero-trust.svg)
- 🏷️ **Tags**: `zero-trust`, `security`, `identity`

#### 1️⃣1️⃣ Identity Architecture
- 📄 [Architecture Documentation](architectures.md#identity-architecture)
- 🖼️ [Diagram](diagrams/11-identity.svg)
- 🏷️ **Tags**: `entra-id`, `identity`, `aad`

---

### 🌍 High Availability & Disaster Recovery

#### 1️⃣2️⃣ Multi-region Active/Active
- 📄 [Architecture Documentation](architectures.md#multi-region-activeactive)
- 🖼️ [Diagram](diagrams/12-multi-region-active-active.svg)
- 🏷️ **Tags**: `multi-region`, `ha`, `active-active`

#### 1️⃣3️⃣ Active/Passive DR Architecture
- 📄 [Architecture Documentation](architectures.md#activepassive-dr-architecture)
- 🖼️ [Diagram](diagrams/13-active-passive-dr.svg)
- 🏷️ **Tags**: `disaster-recovery`, `dr`, `active-passive`

#### 1️⃣4️⃣ Cosmos DB Global Distribution
- 📄 [Architecture Documentation](architectures.md#cosmos-db-global-distribution)
- 🖼️ [Diagram](diagrams/14-cosmos-db-global.svg)
- 🏷️ **Tags**: `cosmos-db`, `global`, `multi-master`

#### 2️⃣0️⃣ BCDR Architecture
- 📄 [Architecture Documentation](architectures.md#bcdr-architecture)
- 🖼️ [Diagram](diagrams/20-bcdr-architecture.svg)
- 🏷️ **Tags**: `bcdr`, `backup`, `recovery`

---

### 💾 Data & Database Architectures

#### 1️⃣5️⃣ PostgreSQL / MySQL / SQL with Private Endpoints
- 📄 [Architecture Documentation](architectures.md#postgresql--mysql--sql-with-private-endpoints)
- 🖼️ [Diagram](diagrams/15-databases-private.svg)
- 🏷️ **Tags**: `database`, `private-endpoint`, `sql`, `postgresql`, `mysql`

#### 1️⃣6️⃣ Data Engineering Architecture
- 📄 [Architecture Documentation](architectures.md#data-engineering-architecture)
- 🖼️ [Diagram](diagrams/16-data-engineering.svg)
- 🏷️ **Tags**: `data-engineering`, `etl`, `pipelines`

#### 1️⃣7️⃣ Data Analytics Architecture
- 📄 [Architecture Documentation](architectures.md#data-analytics-architecture)
- 🖼️ [Diagram](diagrams/17-data-analytics.svg)
- 🏷️ **Tags**: `analytics`, `bi`, `synapse`, `databricks`

---

### 🤖 Advanced & Specialized Architectures

#### 1️⃣8️⃣ IoT Architecture
- 📄 [Architecture Documentation](architectures.md#iot-architecture)
- 🖼️ [Diagram](diagrams/18-iot-architecture.svg)
- 🏷️ **Tags**: `iot`, `edge`, `devices`

#### 1️⃣9️⃣ AI/ML Architecture
- 📄 [Architecture Documentation](architectures.md#aiml-architecture)
- 🖼️ [Diagram](diagrams/19-ai-ml-architecture.svg)
- 🏷️ **Tags**: `ai`, `ml`, `machine-learning`, `cognitive`

---

## 📖 Quick Start Guide

### 🚀 Getting Started

1. **📂 View Diagrams**
   - Navigate to the [`/diagrams`](diagrams/) folder to view high-resolution PNGs and SVGs
   - Each architecture has a corresponding visual diagram

2. **📚 Read Documentation**
   - Open [`architectures.md`](architectures.md) for detailed explanations
   - Includes comprehensive tables and ASCII diagrams
   - Each section covers components, patterns, and best practices

3. **🧭 Navigation**
   - Use the Table of Contents in [`architectures.md`](architectures.md) to jump to specific sections
   - Links are provided for quick access to each architecture

4. **💡 Usage**
   - This package is designed to be dropped into a GitHub repository or internal wiki
   - Perfect for architecture reviews, documentation, and training
   - Use as reference for Azure Well-Architected Framework compliance

### 🎯 Architecture Categories

| Category | Architectures | Focus |
|----------|--------------|-------|
| 🌐 **Web & Apps** | 6 | Application hosting and APIs |
| 🔒 **Security** | 4 | Identity, networking, and protection |
| 🌍 **HA & DR** | 4 | High availability and disaster recovery |
| 💾 **Data** | 3 | Databases and analytics |
| 🤖 **Advanced** | 2 | IoT and AI/ML |

---

## 🛠️ Well-Architected Framework Alignment

These architectures follow the **Azure Well-Architected Framework** pillars:

- 🛡️ **Security** - Protect your applications and data
- ⚡ **Reliability** - Ensure resilience and availability
- 🚀 **Performance** - Optimize for speed and scalability
- 💰 **Cost Optimization** - Minimize and optimize costs
- 🏛️ **Operational Excellence** - Improve deployment and operations

---

## 📊 Statistics

- 📦 **Total Architectures**: 20+
- 🖼️ **Total Diagrams**: 20+
- 📄 **Documentation Pages**: Comprehensive
- 🏭 **Industries Covered**: Multiple
- 🛠️ **Terraform Templates**: Included

---

## 🤝 Contributing

Contributions are welcome! Feel free to:
- 🐛 Report bugs or issues
- 💡 Suggest new architecture patterns
- 📝 Improve documentation
- 🎨 Enhance diagrams

---

## 📄 License

This documentation package is provided as-is for educational and reference purposes.

---

<div align="center">

### 🌟 Star this repository if you find it helpful!

Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)

</div>