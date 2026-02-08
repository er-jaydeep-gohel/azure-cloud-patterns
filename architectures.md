# ☁️ Azure Architecture Documentation

[![Azure](https://img.shields.io/badge/Azure-0078D4?style=for-the-badge&logo=microsoft-azure&logoColor=white)](https://azure.microsoft.com)
[![Well-Architected](https://img.shields.io/badge/Well--Architected-Framework-orange?style=for-the-badge)](https://learn.microsoft.com/azure/well-architected/)
[![Architectures](https://img.shields.io/badge/Architectures-20+-blue?style=for-the-badge)](#table-of-contents)
[![Documentation](https://img.shields.io/badge/Documentation-Comprehensive-green?style=for-the-badge)](#)

---

### 🔗 Quick Links

- 📋 [Back to README](README.md)
- 🏭 [Industry Mapping](industries-map.md)
- 🖼️ [Diagrams Folder](diagrams/)
- 📦 [Terraform Templates Folder](terraform/)

---
> 🚀 **Comprehensive reference for common Azure architectures**, adhering to the **Azure Well-Architected Framework**.

## 📋 Table of Contents

### 🌐 Web & Application Architectures
- [🌐 Web App on App Service](#-web-app-on-app-service)
- [🔌 API Gateway Architecture](#-api-gateway-architecture)
- [🐳 Microservices on AKS](#-microservices-on-aks)
- [📦 Azure Container Apps Architecture](#-azure-container-apps-architecture)
- [⚡ Serverless Architecture](#-serverless-architecture)
- [🎯 Event-driven Architecture](#-event-driven-architecture)

### 🔒 Security & Networking Architectures
- [🛡️ Azure Front Door + App Gateway WAF](#-azure-front-door--app-gateway-waf)
- [🌐 Hub-and-Spoke Network Architecture](#-hub-and-spoke-network-architecture)
- [🏗️ Azure Landing Zone](#-azure-landing-zone)
- [🔐 Zero Trust Architecture](#-zero-trust-architecture)
- [🆔 Identity Architecture](#-identity-architecture)

### 🌍 High Availability & Disaster Recovery
- [🌐 Multi-region Active/Active](#-multi-region-activeactive)
- [🔄 Active/Passive DR Architecture](#-activepassive-dr-architecture)
- [🌍 Cosmos DB Global Distribution](#-cosmos-db-global-distribution)
- [💾 BCDR Architecture](#-bcdr-architecture)

### 💾 Data & Database Architectures
- [🗄️ PostgreSQL / MySQL / SQL with Private Endpoints](#-postgresql--mysql--sql-with-private-endpoints)
- [🔧 Data Engineering Architecture](#-data-engineering-architecture)
- [📊 Data Analytics Architecture](#-data-analytics-architecture)

### 🤖 Advanced & Specialized Architectures
- [📡 IoT Architecture](#-iot-architecture)
- [🧠 AI/ML Architecture](#-aiml-architecture)

---

## 🌐 Web & Application Architectures

---

## 🌐 Web App on App Service

### 🎨 High-Level ASCII Diagram

```
👤 [User] -> 🌐 [Azure DNS] -> 🌍 [Azure Front Door / CDN]
                                  |
                          🖥️ [App Service Plan]
                     +--------------------------+
                     |      🌐 [Web App]        |
                     |  📦 (Deployment Slots)   |
                     +-----------+--------------+
                                 |
              +------------------+------------------+
              |                  |                  |
      🗄️ [Azure SQL DB]    🔐 [Key Vault]    📊 [App Insights]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Web App on App Service (PaaS) |
| **🔧 Components Used** | App Service, Azure SQL, Key Vault, App Insights, Azure DNS/CDN |
| **🔄 Flow Explanation** | User requests are routed via DNS/CDN to the App Service. The app retrieves secrets from Key Vault and data from SQL DB. Telemetry is sent to App Insights. |
| **✅ Advantages** | Fully managed, auto-scaling, built-in DevOps integration, high availability. |
| **❌ Disadvantages** | Less control over underlying infrastructure compared to VMs/AKS. |
| **🎯 Best Use Cases** | Standard web applications, APIs, CMS, rapid development. |
| **📈 Scalability** | Vertical (scale up) and Horizontal (scale out) auto-scaling. |
| **🔒 Security Considerations** | Use Managed Identity, VNet Integration, Private Endpoints for backend services. |
| **💰 Cost Considerations** | Pay for App Service Plan tier. Cost effective for predictable workloads. |
| **⭐ Recommended SKUs** | Standard (S1+) for production, Premium V3 for high performance. |
| **🌍 Multi-region Options** | Deploy in multiple regions with Front Door for global routing. |
| **🔄 Alternatives** | Azure Container Apps, Static Web Apps, VMs. |
| **⚠️ When Not to Use** | When you need full OS control, require custom networking beyond VNet integration, have strict compliance requiring on-premises, or need to run long-running background processes (>10 min). |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Managed Identity, Private Endpoints, Key Vault integration
- ⚡ **Reliability**: Auto-scaling, deployment slots, regional redundancy
- 🚀 **Performance**: CDN integration, auto-scaling capabilities
- 💰 **Cost Optimization**: Pay-per-use pricing model
- 🏛️ **Operational Excellence**: Built-in DevOps, monitoring, and diagnostics

---

## 🔌 API Gateway Architecture

### 🎨 High-Level ASCII Diagram

```
📱 [Client Apps] -> 🚪 [Azure API Management] -> ⚡ [Azure Functions / App Service]
                            |
                      📊 [Azure Monitor]
                            |
                      🔐 [Key Vault]
                            |
                      🗄️ [Backend DBs]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | API Gateway with APIM |
| **🔧 Components Used** | API Management, Azure Functions/App Service, Monitor, Key Vault |
| **🔄 Flow Explanation** | APIM acts as a facade, handling auth, throttling, and routing to backend services. |
| **✅ Advantages** | Centralized policy management, security, and monitoring. Developer portal included. |
| **❌ Disadvantages** | Additional cost and complexity layer. |
| **🎯 Best Use Cases** | Exposing APIs to external partners, unifying microservices, legacy modernization. |
| **📈 Scalability** | APIM scales automatically (Premium/Standard) or manually. |
| **🔒 Security Considerations** | OAuth2/OIDC, subscription keys, IP filtering, VNet integration. |
| **💰 Cost Considerations** | APIM Consumption tier is cheap; Premium is expensive but offers VNet support. |
| **⭐ Recommended SKUs** | Standard or Premium for production; Consumption for serverless. |
| **🌍 Multi-region Options** | APIM Premium supports multi-region deployment. |
| **🔄 Alternatives** | App Gateway, Ocelot (self-hosted). |
| **⚠️ When Not to Use** | When you have simple APIs without complex policies, need low latency for internal services, have budget constraints, or require custom gateway logic not supported by APIM. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: OAuth2/OIDC, IP filtering, VNet integration
- ⚡ **Reliability**: Auto-scaling, multi-region support
- 🚀 **Performance**: Caching, throttling, load balancing
- 💰 **Cost Optimization**: Consumption tier for sporadic workloads
- 🏛️ **Operational Excellence**: Centralized monitoring, developer portal

---

## 🐳 Microservices on AKS

### 🎨 High-Level ASCII Diagram

```
👤 [User] -> 🛡️ [App Gateway (WAF)] -> ☸️ [AKS Cluster]
                                     |
                               +-----+-----+
                               |  🚪 Ingress|
                               +-----+-----+
                                     |
                           +---------+---------+
                           |  🐳 Microservices |
                           +---------+---------+
                                     |
                             🗄️ [Cosmos DB / SQL]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Microservices on Azure Kubernetes Service |
| **🔧 Components Used** | AKS, App Gateway/AGIC, ACR, Cosmos DB, Key Vault, Monitor |
| **🔄 Flow Explanation** | Ingress controller routes traffic to specific services within the cluster. Services communicate via internal networking. |
| **✅ Advantages** | Standard Kubernetes API, massive scalability, rich ecosystem. |
| **❌ Disadvantages** | High operational complexity, steep learning curve. |
| **🎯 Best Use Cases** | Complex, large-scale applications, container orchestration. |
| **📈 Scalability** | Cluster autoscaler, HPA (Horizontal Pod Autoscaler). |
| **🔒 Security Considerations** | RBAC, Network Policies, Private Cluster, Pod Identity/Workload Identity. |
| **💰 Cost Considerations** | Pay for VMs (nodes). Management plane is free (Standard tier recommended for SLA). |
| **⭐ Recommended SKUs** | Standard Tier (Uptime SLA), VM sizes based on workload (e.g., D-series). |
| **🌍 Multi-region Options** | AKS in multiple regions with Traffic Manager/Front Door. |
| **🔄 Alternatives** | Azure Container Apps, Service Fabric. |
| **⚠️ When Not to Use** | When you have simple monolithic apps, lack Kubernetes expertise, have small teams with limited DevOps resources, or need rapid prototyping without container orchestration complexity. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: RBAC, Network Policies, Private Cluster
- ⚡ **Reliability**: Cluster autoscaler, pod autoscaling
- 🚀 **Performance**: Horizontal scaling, load balancing
- 💰 **Cost Optimization**: Pay for nodes only, efficient resource utilization
- 🏛️ **Operational Excellence**: Standard Kubernetes tooling, monitoring

---

## 📦 Azure Container Apps Architecture

### 🎨 High-Level ASCII Diagram

```
👤 [User] -> 🌐 [Envoy Ingress (Managed)] -> 📦 [Container App Environment]
                                               |
                                       +-------+-------+
                                       | 📦 Container App|
                                       |   📦 (Revision) |
                                       +-------+-------+
                                               |
                                         🔧 [Dapr / KEDA]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Serverless Containers on ACA |
| **🔧 Components Used** | Container Apps, Container Registry, Log Analytics, Dapr, KEDA |
| **🔄 Flow Explanation** | Managed ingress routes HTTP/TCP traffic. Apps scale to zero based on events (KEDA). |
| **✅ Advantages** | Serverless containers, no K8s management, built-in Dapr/KEDA. |
| **❌ Disadvantages** | Less control than AKS, some K8s features not available. |
| **🎯 Best Use Cases** | Microservices, event-driven processing, background jobs. |
| **📈 Scalability** | Event-driven autoscaling (HTTP, CPU, Queue, etc.). |
| **🔒 Security Considerations** | VNet injection, internal-only ingress, Managed Identity. |
| **💰 Cost Considerations** | Pay per vCPU/GB-s. Consumption or Dedicated plan. |
| **⭐ Recommended SKUs** | Consumption plan for variable loads; Dedicated for consistent high load. |
| **🌍 Multi-region Options** | Deploy to multiple regions, route via Front Door. |
| **🔄 Alternatives** | AKS, App Service for Containers. |
| **⚠️ When Not to Use** | When you need full Kubernetes control, require custom networking beyond VNet injection, have complex orchestration needs, or need to run Windows containers (limited support). |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: VNet injection, Managed Identity, internal ingress
- ⚡ **Reliability**: Built-in Dapr, KEDA autoscaling
- 🚀 **Performance**: Event-driven scaling, zero cold start
- 💰 **Cost Optimization**: Pay-per-use, scale-to-zero
- 🏛️ **Operational Excellence**: Managed infrastructure, built-in observability

---

## ⚡ Serverless Architecture

### 🎨 High-Level ASCII Diagram

```
🎯 [Event Source] -> 📨 [Event Grid] -> ⚡ [Azure Function] -> 🗄️ [Cosmos DB]
       |                                   |
📦 [Blob Storage]                      🔧 [Logic App]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Event-Driven Serverless |
| **🔧 Components Used** | Functions, Logic Apps, Event Grid, Cosmos DB, Blob Storage |
| **🔄 Flow Explanation** | Events trigger functions or workflows. Stateless execution. |
| **✅ Advantages** | No infrastructure management, pay-per-execution, instant scale. |
| **❌ Disadvantages** | Cold starts, execution time limits, monitoring complexity. |
| **🎯 Best Use Cases** | Data processing, glue code, scheduled tasks, real-time stream processing. |
| **📈 Scalability** | Massive parallel execution. |
| **🔒 Security Considerations** | Function keys, Managed Identity, IP restrictions. |
| **💰 Cost Considerations** | Very low cost for sporadic workloads (Consumption plan). |
| **⭐ Recommended SKUs** | Consumption or Premium (for VNet/no cold start). |
| **🌍 Multi-region Options** | Deploy functions in multiple regions. |
| **🔄 Alternatives** | Container Apps, WebJobs. |
| **⚠️ When Not to Use** | When you have long-running processes (>10 min), require stateful applications, need consistent performance without cold starts, or have predictable high-load workloads. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Function keys, Managed Identity, IP restrictions
- ⚡ **Reliability**: Auto-scaling, regional redundancy
- 🚀 **Performance**: Instant scale, massive parallelism
- 💰 **Cost Optimization**: Pay-per-execution, no idle costs
- 🏛️ **Operational Excellence**: Event-driven, stateless execution

---

## 🎯 Event-driven Architecture

### 🎨 High-Level ASCII Diagram

```
📤 [Producer] -> 📨 [Event Hubs] -> 📊 [Stream Analytics] -> 📈 [Power BI / SQL]
                   |
            ⚡ [Azure Function] -> 🗄️ [Cosmos DB]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | High-Volume Event Ingestion |
| **🔧 Components Used** | Event Hubs, Service Bus, Event Grid, Stream Analytics, Functions |
| **🔄 Flow Explanation** | Ingests millions of events/sec, processes in real-time or batch. |
| **✅ Advantages** | Decoupling, buffering, real-time insights. |
| **❌ Disadvantages** | Complexity in debugging, ordering guarantees (partitioning). |
| **🎯 Best Use Cases** | IoT telemetry, clickstreams, financial transactions. |
| **📈 Scalability** | Partition-based scaling (Throughput Units). |
| **🔒 Security Considerations** | SAS tokens, Private Endpoints. |
| **💰 Cost Considerations** | Volume-based pricing. |
| **⭐ Recommended SKUs** | Standard or Premium for Event Hubs/Service Bus. |
| **🌍 Multi-region Options** | Geo-disaster recovery for Service Bus/Event Hubs. |
| **🔄 Alternatives** | Kafka on AKS/HDInsight. |
| **⚠️ When Not to Use** | When you have simple request/response patterns, need strict ordering guarantees across partitions, have low-volume event streams, or require simple synchronous processing. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: SAS tokens, Private Endpoints, encryption
- ⚡ **Reliability**: Partition-based scaling, geo-replication
- 🚀 **Performance**: High-throughput ingestion, real-time processing
- 💰 **Cost Optimization**: Volume-based pricing, pay for what you use
- 🏛️ **Operational Excellence**: Decoupled services, event-driven design

---

## 🔒 Security & Networking Architectures

---

## 🛡️ Azure Front Door + App Gateway WAF

### 🎨 High-Level ASCII Diagram

```
🌍 [Global User] -> 🛡️ [Azure Front Door (WAF)]
                        |
          +-------------+-------------+
          |                           |
🛡️ [Region A App Gateway]    🛡️ [Region B App Gateway]
          |                           |
    🌐 [App Service A]         🌐 [App Service B]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Global Load Balancing with WAF |
| **🔧 Components Used** | Front Door, App Gateway, WAF Policies |
| **🔄 Flow Explanation** | Front Door handles global routing and edge security. App Gateway handles regional ingress and WAF. |
| **✅ Advantages** | Global reach, double layer of security, SSL offload at edge. |
| **❌ Disadvantages** | Cost, certificate management complexity. |
| **🎯 Best Use Cases** | Global web applications requiring high security and availability. |
| **📈 Scalability** | Global scale. |
| **🔒 Security Considerations** | End-to-end TLS, restrict backend access to FD/AppGw only. |
| **💰 Cost Considerations** | Data transfer costs, WAF rules costs. |
| **⭐ Recommended SKUs** | Front Door Premium (for Private Link), App Gateway WAF v2. |
| **🌍 Multi-region Options** | Inherently multi-region. |
| **🔄 Alternatives** | Traffic Manager (DNS based). |
| **⚠️ When Not to Use** | When you have single-region deployments, have budget constraints, need simple load balancing without WAF, or have applications that don't require global distribution. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Double WAF layer, end-to-end TLS, DDoS protection
- ⚡ **Reliability**: Global anycast, automatic failover
- 🚀 **Performance**: Edge caching, SSL offload, global routing
- 💰 **Cost Optimization**: Efficient data transfer, caching
- 🏛️ **Operational Excellence**: Centralized management, unified security

---

## 🌐 Hub-and-Spoke Network Architecture

### 🎨 High-Level ASCII Diagram

```
      🏢 [On-Premises]
            | (VPN/ExpressRoute)
            v
    +-------+-------+
    |   🏛️ Hub VNet | <---> 🛡️ [Azure Firewall]
    | (GatewaySubnet)|
    +-------+-------+
            ^
            | (Peering)
    +-------+-------+       +-------+-------+
    | 🌐 Spoke VNet A |     | 🌐 Spoke VNet B |
    |  (Workload A)   |     |  (Workload B)   |
    +---------------+       +---------------+
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Hub-and-Spoke Topology |
| **🔧 Components Used** | VNets, VNet Peering, VPN Gateway/ER, Azure Firewall, Bastion |
| **🔄 Flow Explanation** | Central Hub manages connectivity and security. Spokes host workloads. |
| **✅ Advantages** | Isolation, centralized management, cost savings on gateways. |
| **❌ Disadvantages** | Latency (minor) due to hops, peering limits. |
| **🎯 Best Use Cases** | Enterprise network segmentation, hybrid connectivity. |
| **📈 Scalability** | Add spokes as needed (up to peering limits). |
| **🔒 Security Considerations** | NSGs on subnets, Firewall rules, UDRs to force traffic through Hub. |
| **💰 Cost Considerations** | Peering costs, Firewall hourly cost. |
| **⭐ Recommended SKUs** | Azure Firewall Standard/Premium. |
| **🌍 Multi-region Options** | Global VNet Peering. |
| **🔄 Alternatives** | Virtual WAN (managed hub-and-spoke). |
| **⚠️ When Not to Use** | When you have simple single-VNet deployments, small-scale environments, or when the complexity outweighs benefits for simple workloads. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Centralized firewall, NSGs, network segmentation
- ⚡ **Reliability**: Redundant gateways, regional peering
- 🚀 **Performance**: Optimized routing, reduced latency
- 💰 **Cost Optimization**: Shared gateway costs, efficient peering
- 🏛️ **Operational Excellence**: Centralized management, hybrid connectivity

---

## 🏗️ Azure Landing Zone

### 🎨 High-Level ASCII Diagram

```
🏢 [Tenant Root Group]
        |
📋 [Management Group] (Contoso)
        |
    +---+---+------------------+
    |       |                  |
🏗️ [Platform] 🎯 [Landing Zones]  🧪 [Sandbox]
    |           |
🆔 [Identity]   🏢 [Corp]
🌐 [Connectivity] 🌐 [Online]
📊 [Management]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Enterprise Scale Landing Zone |
| **🔧 Components Used** | Management Groups, Subscriptions, Policy, RBAC, Blueprints/Bicep |
| **🔄 Flow Explanation** | Hierarchical organization of resources for governance and scale. |
| **✅ Advantages** | Scalable governance, democratization of subscriptions. |
| **❌ Disadvantages** | Complexity for small orgs. |
| **🎯 Best Use Cases** | Large enterprises, regulated industries. |
| **📈 Scalability** | Supports thousands of subscriptions. |
| **🔒 Security Considerations** | Policy-driven governance, least privilege. |
| **💰 Cost Considerations** | Free (governance tools), pay for resources deployed. |
| **⭐ Recommended SKUs** | N/A |
| **🌍 Multi-region Options** | Policies can enforce regional deployments. |
| **🔄 Alternatives** | Single subscription (not recommended for enterprise). |
| **⚠️ When Not to Use** | When you have small organizations, simple workloads, limited Azure expertise, or when governance complexity outweighs benefits. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Policy-driven governance, RBAC, least privilege
- ⚡ **Reliability**: Scalable governance, standardized deployments
- 🚀 **Performance**: Optimized resource organization
- 💰 **Cost Optimization**: Centralized cost management, policy enforcement
- 🏛️ **Operational Excellence**: Standardized deployments, automated governance

---

## 🔐 Zero Trust Architecture

### 🎨 High-Level ASCII Diagram

```
👤 [User/Device] -> 🆔 [Entra ID (Verify)] -> 🔐 [Conditional Access]
                                              |
                                     +--------+--------+
                                     |                 |
                                🔗 [App Proxy]      ☁️ [SaaS Apps]
                                     |
                                🏢 [Internal App]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Zero Trust Security Model |
| **🔧 Components Used** | Entra ID, Conditional Access, Intune, Defender for Cloud |
| **🔄 Flow Explanation** | "Never trust, always verify." Explicit verification of identity, device health, and context. |
| **✅ Advantages** | Enhanced security posture, reduced blast radius. |
| **❌ Disadvantages** | Implementation complexity, user friction if not tuned. |
| **🎯 Best Use Cases** | Modern work, remote access, high security environments. |
| **📈 Scalability** | Cloud-native scale. |
| **🔒 Security Considerations** | MFA, Device Compliance, Least Privilege Access. |
| **💰 Cost Considerations** | Requires E5 or P2 licenses for advanced features. |
| **⭐ Recommended SKUs** | Entra ID P2. |
| **🌍 Multi-region Options** | Global identity plane. |
| **🔄 Alternatives** | VPN-based perimeter security (legacy). |
| **⚠️ When Not to Use** | When you have legacy systems that can't support modern auth, have budget constraints for premium licenses, or when user experience friction outweighs security benefits. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: MFA, device compliance, least privilege access
- ⚡ **Reliability**: Global identity plane, high availability
- 🚀 **Performance**: Fast authentication, conditional access
- 💰 **Cost Optimization**: Reduced VPN costs, efficient access control
- 🏛️ **Operational Excellence**: Centralized identity management, automated policies

---

## 🆔 Identity Architecture

### 🎨 High-Level ASCII Diagram

```
🏢 [On-Prem AD] --(Connect Sync)--> 🆔 [Entra ID]
                                      |
                              🔑 [Managed Identity]
                                      |
                              ☁️ [Azure Resource]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Hybrid Identity with Managed Identity |
| **🔧 Components Used** | Entra ID (Azure AD), AD Connect, Managed Identities |
| **🔄 Flow Explanation** | Sync on-prem users to cloud. Resources use Managed Identity to access other Azure services without secrets. |
| **✅ Advantages** | Single Sign-On (SSO), no credential rotation needed for services. |
| **❌ Disadvantages** | Dependency on on-prem AD (for hybrid). |
| **🎯 Best Use Cases** | All Azure deployments. |
| **📈 Scalability** | Supports millions of objects. |
| **🔒 Security Considerations** | Disable legacy auth, enforce MFA. |
| **💰 Cost Considerations** | Free for basic; Premium for advanced security. |
| **⭐ Recommended SKUs** | Entra ID Free/P1/P2. |
| **🌍 Multi-region Options** | Global service. |
| **🔄 Alternatives** | Cloud-only identity. |
| **⚠️ When Not to Use** | When you have no on-premises AD, require cloud-only identity, or when hybrid complexity outweighs benefits for simple scenarios. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: MFA, conditional access, managed identity
- ⚡ **Reliability**: Global identity service, high availability
- 🚀 **Performance**: Fast authentication, SSO
- 💰 **Cost Optimization**: Free tier available, reduced credential management
- 🏛️ **Operational Excellence**: Centralized identity, automated sync

---

## 🌍 High Availability & Disaster Recovery

---

## 🌐 Multi-region Active/Active

### 🎨 High-Level ASCII Diagram

```
        🌐 [Traffic Manager / Front Door]
               /             \
      (Region A)             (Region B)
    🌐 [App Service]         🌐 [App Service]
          |                       |
    🗄️ [Cosmos DB] <--(Sync)--> 🗄️ [Cosmos DB]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Active/Active High Availability |
| **🔧 Components Used** | Front Door, App Service, Cosmos DB (Multi-master) |
| **🔄 Flow Explanation** | Traffic distributed to both regions. Database syncs in real-time. |
| **✅ Advantages** | 99.99%+ SLA, low latency for global users. |
| **❌ Disadvantages** | Data conflict resolution complexity, cost (double resources). |
| **🎯 Best Use Cases** | Mission-critical global apps. |
| **📈 Scalability** | Linear scale with regions. |
| **🔒 Security Considerations** | Consistent security posture across regions. |
| **💰 Cost Considerations** | High (2x compute + replication costs). |
| **⭐ Recommended SKUs** | Premium tiers. |
| **🌍 Multi-region Options** | N/A (It is the option). |
| **🔄 Alternatives** | Active/Passive. |
| **⚠️ When Not to Use** | When you have budget constraints, simple workloads that don't require 99.99%+ SLA, or when data conflict complexity outweighs benefits. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Consistent security across regions
- ⚡ **Reliability**: 99.99%+ SLA, automatic failover
- 🚀 **Performance**: Low latency, global routing
- 💰 **Cost Optimization**: Premium pricing for high availability
- 🏛️ **Operational Excellence**: Global monitoring, unified management

---

## 🔄 Active/Passive DR Architecture

### 🎨 High-Level ASCII Diagram

```
        🌐 [Traffic Manager]
               |
      (Primary Region)        (Secondary Region - Standby)
      🌐 [App Service]         🌐 [App Service (Stopped)]
            |                       |
      🗄️ [SQL DB (Primary)] --(Geo-Repl)--> 🗄️ [SQL DB (Secondary)]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Active/Passive Disaster Recovery |
| **🔧 Components Used** | Traffic Manager/Front Door, ASR, SQL Geo-Replication |
| **🔄 Flow Explanation** | Traffic goes to Primary. Failover to Secondary only during disaster. |
| **✅ Advantages** | Lower cost than Active/Active. |
| **❌ Disadvantages** | Higher RTO/RPO. |
| **🎯 Best Use Cases** | Cost-sensitive apps requiring DR. |
| **📈 Scalability** | N/A |
| **🔒 Security Considerations** | Ensure DR region has same security controls. |
| **💰 Cost Considerations** | Lower (pay for storage/replication, compute is minimal until failover). |
| **⭐ Recommended SKUs** | Standard/Premium. |
| **🌍 Multi-region Options** | Paired Regions. |
| **🔄 Alternatives** | Backup/Restore (Cold DR). |
| **⚠️ When Not to Use** | When you need near-zero RTO/RPO, have mission-critical workloads requiring instant failover, or when higher RTO/RPO is unacceptable. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Consistent security controls across regions
- ⚡ **Reliability**: Automated failover, geo-replication
- 🚀 **Performance**: Fast failover, minimal downtime
- 💰 **Cost Optimization**: Lower cost than Active/Active
- 🏛️ **Operational Excellence**: Automated DR testing, monitoring

---

## 🌍 Cosmos DB Global Distribution

### 🎨 High-Level ASCII Diagram

```
      🌐 [App (West US)]      🌐 [App (East US)]
            |                    |
    🗄️ [Cosmos DB (West)] <-> 🗄️ [Cosmos DB (East)]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Globally Distributed Database |
| **🔧 Components Used** | Azure Cosmos DB |
| **🔄 Flow Explanation** | Data replicated transparently to any Azure region. |
| **✅ Advantages** | <10ms latency, 99.999% availability, turnkey distribution. |
| **❌ Disadvantages** | Expensive if not optimized. |
| **🎯 Best Use Cases** | Global gaming, retail, IoT. |
| **📈 Scalability** | Unlimited horizontal scale. |
| **🔒 Security Considerations** | IP Firewall, VNet Service Endpoints. |
| **💰 Cost Considerations** | Request Units (RUs) per region. |
| **⭐ Recommended SKUs** | Autoscale Provisioned Throughput. |
| **🌍 Multi-region Options** | Multi-master support. |
| **🔄 Alternatives** | SQL Geo-replication (slower RPO). |
| **⚠️ When Not to Use** | When you have single-region deployments, budget constraints, or when you don't need <10ms latency and 99.999% availability. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: IP firewall, VNet service endpoints, encryption
- ⚡ **Reliability**: 99.999% availability, automatic failover
- 🚀 **Performance**: <10ms latency, multi-master writes
- 💰 **Cost Optimization**: Autoscale throughput, efficient RU usage
- 🏛️ **Operational Excellence**: Turnkey distribution, global consistency

---

## 💾 BCDR Architecture

### 🎨 High-Level ASCII Diagram

```
🌍 [Primary Region]             🌍 [Recovery Region]
🖥️ [VMs] --(ASR Replication)--> 🏦 [Recovery Vault]
🗄️ [SQL] --(Geo-Restore)------> 🗄️ [SQL Server]
💾 [Backup] ------------------> 💾 [GRS Storage]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Business Continuity & Disaster Recovery |
| **🔧 Components Used** | Azure Site Recovery (ASR), Azure Backup |
| **🔄 Flow Explanation** | Continuous replication of VMs and data to a secondary region. |
| **✅ Advantages** | Minimal downtime (RTO), minimal data loss (RPO). |
| **❌ Disadvantages** | Cost of replication. |
| **🎯 Best Use Cases** | Compliance, mission-critical workloads. |
| **📈 Scalability** | N/A |
| **🔒 Security Considerations** | Encrypted backups. |
| **💰 Cost Considerations** | Per-instance fee + storage. |
| **⭐ Recommended SKUs** | N/A |
| **🌍 Multi-region Options** | Cross-region restore. |
| **🔄 Alternatives** | High Availability (within region). |
| **⚠️ When Not to Use** | When you have non-critical workloads, budget constraints, or when DR requirements don't justify replication costs. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Encrypted backups, secure replication
- ⚡ **Reliability**: Minimal RTO/RPO, automated failover
- 🚀 **Performance**: Fast recovery, minimal downtime
- 💰 **Cost Optimization**: Pay for replication, efficient storage
- 🏛️ **Operational Excellence**: Automated DR testing, monitoring

---

## 💾 Data & Database Architectures

---

## 🗄️ PostgreSQL / MySQL / SQL with Private Endpoints

### 🎨 High-Level ASCII Diagram

```
🌐 [VNet]
  |
  +--- 🌐 [Subnet: App] --- 🖥️ [VM / App Service]
  |                             |
  +--- 🗄️ [Subnet: DB] ---- 🔗 [Private Endpoint]
                                 |
                         🗄️ [Azure SQL / PGSQL]
                         (Public Access OFF)
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Database Private Connectivity |
| **🔧 Components Used** | Azure SQL/PostgreSQL, Private Link, Private DNS Zone |
| **🔄 Flow Explanation** | Traffic stays on Microsoft backbone network, never hitting public internet. |
| **✅ Advantages** | Enhanced security, data exfiltration protection. |
| **❌ Disadvantages** | DNS resolution complexity. |
| **🎯 Best Use Cases** | Compliance-heavy workloads, secure enterprise apps. |
| **📈 Scalability** | Standard PaaS scaling. |
| **🔒 Security Considerations** | Deny public network access. |
| **💰 Cost Considerations** | Private Endpoint hourly cost + data processing. |
| **⭐ Recommended SKUs** | General Purpose or Business Critical. |
| **🌍 Multi-region Options** | Private Link works across regions (Global Peering). |
| **🔄 Alternatives** | VNet Service Endpoints. |
| **⚠️ When Not to Use** | When you have simple workloads without compliance requirements, budget constraints, or when DNS resolution complexity outweighs security benefits. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Private endpoints, no public access, encrypted traffic
- ⚡ **Reliability**: High availability, geo-replication
- 🚀 **Performance**: Low latency via Microsoft backbone
- 💰 **Cost Optimization**: Efficient data transfer, reduced egress costs
- 🏛️ **Operational Excellence**: Simplified networking, reduced attack surface

---

## 🔧 Data Engineering Architecture

### 🎨 High-Level ASCII Diagram

```
📥 [Source] -> 🏭 [Data Factory] -> 📦 [Data Lake Gen2] -> 🔧 [Databricks] -> 📊 [Synapse]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | Modern Data Warehouse |
| **🔧 Components Used** | ADF, ADLS Gen2, Databricks, Synapse Analytics |
| **🔄 Flow Explanation** | Ingest (ADF) -> Store (ADLS) -> Process (Databricks) -> Serve (Synapse). |
| **✅ Advantages** | Separates compute and storage, supports structured and unstructured data. |
| **❌ Disadvantages** | Integration complexity. |
| **🎯 Best Use Cases** | ETL/ELT, Big Data analytics. |
| **📈 Scalability** | Petabyte scale. |
| **🔒 Security Considerations** | RBAC on Data Lake, VNet injection for Databricks. |
| **💰 Cost Considerations** | Pay-per-use (compute) + storage. |
| **⭐ Recommended SKUs** | Premium Databricks for VNet. |
| **🌍 Multi-region Options** | GRS for storage. |
| **🔄 Alternatives** | Fabric (SaaS). |
| **⚠️ When Not to Use** | When you have simple ETL needs, small data volumes, or when integration complexity outweighs benefits for basic data processing. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: RBAC, VNet injection, encryption
- ⚡ **Reliability**: Geo-redundant storage, fault tolerance
- 🚀 **Performance**: Distributed processing, parallel execution
- 💰 **Cost Optimization**: Pay-per-use compute, efficient storage
- 🏛️ **Operational Excellence**: Orchestration, monitoring, automation

---

## 📊 Data Analytics Architecture

### 🎨 High-Level ASCII Diagram

```
📊 [Synapse / SQL] -> 📈 [Power BI Service] -> 👥 [Users]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | BI and Reporting |
| **🔧 Components Used** | Synapse, Analysis Services, Power BI |
| **🔄 Flow Explanation** | Data modeling and visualization. |
| **✅ Advantages** | Interactive insights, self-service BI. |
| **❌ Disadvantages** | Licensing costs. |
| **🎯 Best Use Cases** | Executive dashboards, operational reporting. |
| **📈 Scalability** | Power BI Premium capacity. |
| **🔒 Security Considerations** | Row-level security (RLS). |
| **💰 Cost Considerations** | Power BI Pro/Premium per user. |
| **⭐ Recommended SKUs** | Power BI Premium. |
| **🌍 Multi-region Options** | Power BI Multi-geo. |
| **🔄 Alternatives** | Tableau, Looker. |
| **⚠️ When Not to Use** | When you have simple reporting needs, budget constraints for licensing, or when you don't need self-service BI capabilities. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Row-level security, role-based access
- ⚡ **Reliability**: High availability, automatic failover
- 🚀 **Performance**: In-memory processing, caching
- 💰 **Cost Optimization**: Shared capacity, efficient licensing
- 🏛️ **Operational Excellence**: Self-service, governed data access

---

## 🤖 Advanced & Specialized Architectures

---

## 📡 IoT Architecture

### 🎨 High-Level ASCII Diagram

```
📱 [Devices] -> 📨 [IoT Hub] -> 📊 [Stream Analytics] -> 🗄️ [Cosmos DB]
                 |
           ⚡ [Functions] -> 🔧 [Logic Apps]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | IoT Hot/Warm/Cold Path |
| **🔧 Components Used** | IoT Hub, DPS, Stream Analytics, Time Series Insights |
| **🔄 Flow Explanation** | Device provisioning, telemetry ingestion, real-time processing. |
| **✅ Advantages** | Bi-directional communication, device management. |
| **❌ Disadvantages** | Complexity. |
| **🎯 Best Use Cases** | Smart factories, connected cars. |
| **📈 Scalability** | Millions of devices. |
| **🔒 Security Considerations** | Per-device identity, X.509 certs. |
| **💰 Cost Considerations** | Message count pricing. |
| **⭐ Recommended SKUs** | IoT Hub Standard. |
| **🌍 Multi-region Options** | IoT Hub Device Provisioning Service (DPS). |
| **🔄 Alternatives** | Event Hubs (telemetry only). |
| **⚠️ When Not to Use** | When you have simple telemetry needs without device management, low device counts, or when complexity outweighs benefits for basic data collection. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Per-device identity, X.509 certificates, encryption
- ⚡ **Reliability**: Device provisioning, fault tolerance
- 🚀 **Performance**: High-throughput ingestion, real-time processing
- 💰 **Cost Optimization**: Message-based pricing, efficient scaling
- 🏛️ **Operational Excellence**: Device management, monitoring, automation

---

## 🧠 AI/ML Architecture

### 🎨 High-Level ASCII Diagram

```
📦 [Data Lake] -> 🧠 [Azure ML Workspace] -> 🖥️ [Training Cluster]
                                             |
                                      📦 [Model Registry]
                                             |
                                      ☸️ [AKS Inference]
```

### 📊 Architecture Details

| Category | Description |
| :--- | :--- |
| **🏷️ Architecture Name** | MLOps End-to-End |
| **🔧 Components Used** | Azure Machine Learning, ACR, AKS, Key Vault |
| **🔄 Flow Explanation** | Train models on compute clusters, register, deploy to AKS for inference. |
| **✅ Advantages** | Reproducibility, versioning, scalable training/inference. |
| **❌ Disadvantages** | Learning curve. |
| **🎯 Best Use Cases** | Predictive maintenance, image recognition. |
| **📈 Scalability** | GPU clusters for training. |
| **🔒 Security Considerations** | Private Link for workspace. |
| **💰 Cost Considerations** | GPU compute costs. |
| **⭐ Recommended SKUs** | NC-series VMs. |
| **🌍 Multi-region Options** | Replicate models. |
| **🔄 Alternatives** | Databricks ML. |
| **⚠️ When Not to Use** | When you have simple ML needs, lack ML expertise, have budget constraints for GPU compute, or when you don't need end-to-end MLOps capabilities. |

### 🎯 Well-Architected Framework Alignment

- 🛡️ **Security**: Private Link, RBAC, encryption
- ⚡ **Reliability**: Model versioning, reproducible training
- 🚀 **Performance**: GPU acceleration, distributed training
- 💰 **Cost Optimization**: Spot instances, efficient resource utilization
- 🏛️ **Operational Excellence**: MLOps pipelines, automated deployment



---

## 📚 Additional Resources

### 📖 Azure Well-Architected Framework

- 🛡️ [Security](https://learn.microsoft.com/azure/well-architected/security/)
- ⚡ [Reliability](https://learn.microsoft.com/azure/well-architected/reliability/)
- 🚀 [Performance Efficiency](https://learn.microsoft.com/azure/well-architected/performance-efficiency/)
- 💰 [Cost Optimization](https://learn.microsoft.com/azure/well-architected/cost-optimization/)
- 🏛️ [Operational Excellence](https://learn.microsoft.com/azure/well-architected/operational-excellence/)

### 🔗 Quick Links

- 📋 [Back to README](README.md)
- 🏭 [Industry Mapping](industries-map.md)
- 🖼️ [Diagrams Folder](diagrams/)
- 📦 [Terraform Templates Folder](terraform/)

---

<div align="center">

---

### 🌟 Star this repository if you find it helpful!

Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)

[⬆ Back to Top](#-web-app-on-app-service)

</div>
