# Industry Reference Guide for Azure Architectures

## Summary

This guide maps the **20 Azure Architectures** to specific industry verticals. Use this document to identify which architectural patterns are most relevant to your business domain, compliance requirements, and use cases.

---

## 🏭 Industry Mapping Table

| Industry | Key Use Cases | Recommended Architectures | Compliance Focus |
|----------|---------------|---------------------------|------------------|
| **Financial Services** (Banking, Insurance, Fintech) | • Real-time Transaction Processing<br>• Fraud Detection<br>• Risk Analytics<br>• Customer Portals<br>• Regulatory Reporting<br>• Algorithmic Trading | **[01]** Web App on App Service (Customer portals)<br>**[02]** API Gateway Architecture (API management)<br>**[06]** Event-driven Architecture (Transaction processing)<br>**[09]** Azure Landing Zone (Enterprise governance)<br>**[10]** Zero Trust Architecture (Security)<br>**[11]** Identity Architecture (SSO)<br>**[15]** PostgreSQL/MySQL/SQL with Private Endpoints (Transactional DB)<br>**[16]** Data Engineering Architecture (Analytics)<br>**[17]** Data Analytics Architecture (Reporting)<br>**[20]** BCDR Architecture (Business continuity) | • PCI-DSS<br>• SOX<br>• FCRA<br>• Basel III<br>• GDPR<br>• FFIEC<br>• OCC<br>• FINRA<br>• ISO 27001<br>• NIST 800-53 |
| **Healthcare & Life Sciences** (Providers, Pharma, MedTech) | • Patient Management Systems<br>• Medical Imaging<br>• Telemedicine<br>• Clinical Trials<br>• Genomic Analysis<br>• Drug Discovery<br>• Health Data Exchange | **[01]** Web App on App Service (Patient portals)<br>**[02]** API Gateway Architecture (API management)<br>**[03]** Microservices on AKS (Microservices)<br>**[10]** Zero Trust Architecture (HIPAA security)<br>**[11]** Identity Architecture (User access)<br>**[15]** PostgreSQL/MySQL/SQL with Private Endpoints (EHR systems)<br>**[16]** Data Engineering Architecture (Clinical analytics)<br>**[18]** IoT Architecture (Medical devices)<br>**[19]** AI/ML Architecture (Diagnostics)<br>**[20]** BCDR Architecture (Patient safety) | • HIPAA<br>• HITECH<br>• GDPR<br>• GxP<br>• 21 CFR Part 11<br>• HITRUST CSF<br>• FDA<br>• ISO 27001<br>• NIST 800-53 |
| **Retail & E-Commerce** | • Online Stores<br>• Inventory Management<br>• Personalized Recommendations<br>• Order Processing<br>• Supply Chain Optimization<br>• Customer Loyalty Programs | **[01]** Web App on App Service (Web apps)<br>**[02]** API Gateway Architecture (API backends)<br>**[04]** Azure Container Apps Architecture (Microservices)<br>**[05]** Serverless Architecture (Event processing)<br>**[07]** Azure Front Door + App Gateway WAF (Global CDN)<br>**[14]** Cosmos DB Global Distribution (Shopping carts)<br>**[16]** Data Engineering Architecture (Sales analytics)<br>**[17]** Data Analytics Architecture (Reporting)<br>**[19]** AI/ML Architecture (Recommendations) | • GDPR<br>• CCPA<br>• CPRA<br>• PCI-DSS<br>• Cookie Laws<br>• SOC 2<br>• ISO 27001 |
| **Manufacturing & Energy** (IoT, Automotive, Utilities) | • Predictive Maintenance<br>• Quality Control<br>• Digital Twins<br>• Supply Chain Management<br>• Energy Optimization<br>• Asset Tracking<br>• Production Monitoring | **[03]** Microservices on AKS (Factory apps)<br>**[08]** Hub-and-Spoke Network Architecture (Network isolation)<br>**[09]** Azure Landing Zone (Enterprise governance)<br>**[10]** Zero Trust Architecture (Security)<br>**[14]** Cosmos DB Global Distribution (Sensor data)<br>**[16]** Data Engineering Architecture (Data processing)<br>**[18]** IoT Architecture (Connected devices)<br>**[19]** AI/ML Architecture (Predictive analytics)<br>**[20]** BCDR Architecture (Production uptime) | • ISO 27001<br>• IEC 62443<br>• NERC CIP<br>• ISO 9001<br>• OSHA<br>• Safety Standards<br>• NIST<br>• GDPR |
| **Technology & SaaS** | • Multi-tenant Applications<br>• API Platforms<br>• Developer Tools<br>• Content Delivery<br>• Collaboration Platforms<br>• DevOps Automation | **[01]** Web App on App Service (Web apps)<br>**[02]** API Gateway Architecture (APIs)<br>**[03]** Microservices on AKS (Complex microservices)<br>**[04]** Azure Container Apps Architecture (Containerized apps)<br>**[05]** Serverless Architecture (Event processing)<br>**[07]** Azure Front Door + App Gateway WAF (Global CDN)<br>**[09]** Azure Landing Zone (Tenant isolation)<br>**[10]** Zero Trust Architecture (Security)<br>**[11]** Identity Architecture (User auth)<br>**[12]** Multi-region Active/Active (Global SaaS)<br>**[14]** Cosmos DB Global Distribution (User data)<br>**[20]** BCDR Architecture (Business continuity) | • SOC 2<br>• GDPR<br>• ISO 27001<br>• CCPA<br>• HIPAA (for health tech)<br>• Privacy Shield<br>• NIST 800-53 |
| **Public Sector & Defense** | • Citizen Services<br>• Document Management<br>• Surveillance/Security<br>• Emergency Response<br>• Intelligence Analysis<br>• Voting Systems<br>• Tax & Revenue | **[01]** Web App on App Service (Citizen portals)<br>**[09]** Azure Landing Zone (Agency isolation)<br>**[10]** Zero Trust Architecture (Defense-grade security)<br>**[11]** Identity Architecture (FedRAMP auth)<br>**[15]** PostgreSQL/MySQL/SQL with Private Endpoints (Government databases)<br>**[16]** Data Engineering Architecture (Policy analytics)<br>**[17]** Data Analytics Architecture (Reporting)<br>**[18]** IoT Architecture (Smart cities)<br>**[20]** BCDR Architecture (Mission-critical) | • FedRAMP<br>• DoD IL4/5/6<br>• FISMA<br>• NIST 800-53<br>• ITAR<br>• CJIS<br>• Data Sovereignty<br>• CMMC<br>• ISO 27001 |
| **Telecommunications** | • Network Management<br>• Customer Care Systems<br>• Billing & Revenue<br>• 5G Network Slicing<br>• Content Delivery<br>• IoT Connectivity<br>• Fraud Detection | **[01]** Web App on App Service (API gateways)<br>**[02]** API Gateway Architecture (API management)<br>**[06]** Event-driven Architecture (Event processing)<br>**[08]** Hub-and-Spoke Network Architecture (Network segmentation)<br>**[14]** Cosmos DB Global Distribution (CDR data)<br>**[16]** Data Engineering Architecture (Network analytics)<br>**[17]** Data Analytics Architecture (Reporting)<br>**[18]** IoT Architecture (Connected devices)<br>**[20]** BCDR Architecture (Network reliability) | • GDPR<br>• CPNI<br>• ISO 27001<br>• SOC 2<br>• CALEA<br>• E911<br>• PCI-DSS<br>• NERC CIP |
| **Media & Entertainment** | • Streaming Platforms<br>• Content Management<br>• Video Transcoding<br>• Ad Tech<br>• Gaming<br>• Social Media<br>• Digital Publishing | **[01]** Web App on App Service (Web apps)<br>**[02]** API Gateway Architecture (API backends)<br>**[04]** Azure Container Apps Architecture (Media processing)<br>**[05]** Serverless Architecture (Event processing)<br>**[07]** Azure Front Door + App Gateway WAF (Content delivery)<br>**[12]** Multi-region Active/Active (Global streaming)<br>**[14]** Cosmos DB Global Distribution (User sessions)<br>**[16]** Data Engineering Architecture (Audience analytics)<br>**[17]** Data Analytics Architecture (Reporting)<br>**[19]** AI/ML Architecture (Recommendations) | • GDPR<br>• CCPA<br>• COPPA<br>• DMCA<br>• Content regulations<br>• Privacy Shield<br>• SOC 2<br>• ISO 27001 |
| **Transportation & Logistics** | • Fleet Management<br>• Route Optimization<br>• Tracking & Visibility<br>• Warehouse Management<br>• Supply Chain<br>• Autonomous Vehicles | **[03]** Microservices on AKS (Logistics platforms)<br>**[06]** Event-driven Architecture (Event processing)<br>**[08]** Hub-and-Spoke Network Architecture (Network isolation)<br>**[14]** Cosmos DB Global Distribution (Tracking data)<br>**[18]** IoT Architecture (Vehicle sensors)<br>**[19]** AI/ML Architecture (Route optimization)<br>**[20]** BCDR Architecture (Operational continuity) | • ISO 27001<br>• GDPR<br>• DOT regulations<br>• IATA<br>• Safety Standards<br>• Customs regulations<br>• NERC CIP |
| **Education** | • Learning Management Systems<br>• Student Information Systems<br>• Online Learning Platforms<br>• Research Computing<br>• Campus Networks<br>• Virtual Classrooms | **[01]** Web App on App Service (Student portals)<br>**[02]** API Gateway Architecture (API management)<br>**[04]** Azure Container Apps Architecture (LMS platforms)<br>**[10]** Zero Trust Architecture (Student data protection)<br>**[11]** Identity Architecture (SSO for institutions)<br>**[15]** PostgreSQL/MySQL/SQL with Private Endpoints (Student records)<br>**[16]** Data Engineering Architecture (Institutional analytics)<br>**[17]** Data Analytics Architecture (Reporting)<br>**[19]** AI/ML Architecture (Personalized learning) | • FERPA<br>• GDPR<br>• COPPA<br>• ISO 27001<br>• SOC 2<br>• EDUCAUSE<br>• NIST 800-53 |

---

## 🧩 Cross-Industry Capabilities (Horizontal)

These architectures are **foundational** and apply to almost every industry, regardless of the specific use case.

| Capability | Architecture | Why it's critical |
|------------|--------------|-------------------|
| **Security Foundation** | **[08]** Hub-and-Spoke Network Architecture | Essential for network isolation and security. Foundation for all Azure deployments. |
| **Identity & Access** | **[11]** Identity Architecture | Critical for centralized authentication and authorization. Required for compliance. |
| **Zero Trust Security** | **[10]** Zero Trust Architecture | Modern security approach. "Never trust, always verify" for all access. |
| **Enterprise Governance** | **[09]** Azure Landing Zone | Essential for enterprise environments. Provides governance, billing separation, and blast radius reduction. |
| **Disaster Recovery** | **[20]** BCDR Architecture | Mandatory for production workloads. Ensures business continuity and RTO/RPO compliance. |
| **High Availability** | **[12]** Multi-region Active/Active Architecture | Critical for global applications requiring 99.99%+ availability and low latency. |
| **Global Content Delivery** | **[07]** Azure Front Door + App Gateway WAF | Global reach, edge security, and SSL offload for web applications. |
| **Modern Applications** | **[01]** Web App on App Service | Fully managed PaaS for web applications with auto-scaling and DevOps integration. |
| **Container Workloads** | **[04]** Azure Container Apps Architecture | Ideal for containerized applications. Serverless containers with Dapr/KEDA. |
| **Complex Microservices** | **[03]** Microservices on AKS | For organizations with Kubernetes expertise. Standard K8s API, vast ecosystem. |
| **API Management** | **[02]** API Gateway Architecture | Centralized API management, security, throttling, and developer portal. |
| **Serverless Processing** | **[05]** Serverless Architecture | Event-driven processing, no infrastructure management, pay-per-execution. |
| **Event Streaming** | **[06]** Event-driven Architecture | Real-time event ingestion, processing, and decoupling of services. |
| **Global Database** | **[14]** Cosmos DB Global Distribution | Globally distributed database with <10ms latency and 99.999% availability. |
| **Secure Database** | **[15]** PostgreSQL/MySQL/SQL with Private Endpoints | Enhanced security with private endpoints, data exfiltration protection. |
| **Data Engineering** | **[16]** Data Engineering Architecture | Modern data warehouse with ETL/ELT, big data analytics, and petabyte scale. |
| **Data Analytics** | **[17]** Data Analytics Architecture | BI and reporting with interactive insights and self-service analytics. |
| **IoT Platform** | **[18]** IoT Architecture | Device provisioning, telemetry ingestion, real-time processing, and device management. |
| **AI/ML Platform** | **[19]** AI/ML Architecture | End-to-end MLOps with training, versioning, and scalable inference. |

---

## 📚 Architecture Quick Lookup

| ID | Name | Primary Use Case | Complexity |
|----|------|------------------|------------|
| **01** | Web App on App Service | Standard web applications, APIs, CMS, rapid development | ⭐⭐ |
| **02** | API Gateway Architecture | API management, external partners, microservices unification | ⭐⭐⭐ |
| **03** | Microservices on AKS | Complex microservices, large-scale applications, K8s expertise | ⭐⭐⭐⭐ |
| **04** | Azure Container Apps Architecture | Microservices, event-driven processing, background jobs | ⭐⭐⭐ |
| **05** | Serverless Architecture | Data processing, glue code, scheduled tasks, real-time stream processing | ⭐⭐ |
| **06** | Event-driven Architecture | IoT telemetry, clickstreams, financial transactions | ⭐⭐⭐ |
| **07** | Azure Front Door + App Gateway WAF | Global web applications requiring high security and availability | ⭐⭐⭐ |
| **08** | Hub-and-Spoke Network Architecture | Enterprise network segmentation, hybrid connectivity | ⭐⭐⭐ |
| **09** | Azure Landing Zone | Large enterprises, regulated industries, governance at scale | ⭐⭐⭐⭐⭐ |
| **10** | Zero Trust Architecture | Modern work, remote access, high security environments | ⭐⭐⭐⭐ |
| **11** | Identity Architecture | All Azure deployments, hybrid identity, SSO | ⭐⭐ |
| **12** | Multi-region Active/Active | Mission-critical global apps (banking, streaming) | ⭐⭐⭐⭐⭐ |
| **13** | Active/Passive DR Architecture | Cost-sensitive apps requiring DR | ⭐⭐⭐ |
| **14** | Cosmos DB Global Distribution | Global gaming, retail, IoT, low-latency requirements | ⭐⭐⭐ |
| **15** | PostgreSQL/MySQL/SQL with Private Endpoints | Compliance-heavy workloads, secure enterprise apps | ⭐⭐⭐ |
| **16** | Data Engineering Architecture | ETL/ELT, Big Data analytics, modern data warehouse | ⭐⭐⭐⭐ |
| **17** | Data Analytics Architecture | Executive dashboards, operational reporting, BI | ⭐⭐⭐ |
| **18** | IoT Architecture | Smart factories, connected cars, device management | ⭐⭐⭐⭐ |
| **19** | AI/ML Architecture | Predictive maintenance, image recognition, MLOps | ⭐⭐⭐⭐ |
| **20** | BCDR Architecture | Compliance, mission-critical workloads, business continuity | ⭐⭐⭐ |

---

## 🎯 Use Case to Architecture Mapping

### Real-Time Transaction Processing (Financial Services)
**Primary**: [06] Event-driven Architecture (Real-time event ingestion), [14] Cosmos DB Global Distribution (Transaction storage)
**Supporting**: [02] API Gateway Architecture (API management), [15] PostgreSQL/MySQL/SQL with Private Endpoints (Transactional DB)
**Foundation**: [08] Hub-and-Spoke Network Architecture (Network isolation), [10] Zero Trust Architecture (Security)

### Patient Management Systems (Healthcare)
**Primary**: [15] PostgreSQL/MySQL/SQL with Private Endpoints (EHR systems), [11] Identity Architecture (User access)
**Supporting**: [10] Zero Trust Architecture (HIPAA security), [20] BCDR Architecture (Compliance)
**Foundation**: [08] Hub-and-Spoke Network Architecture (Network security), [09] Azure Landing Zone (Enterprise governance)

### Personalized Recommendations (Retail)
**Primary**: [19] AI/ML Architecture (Recommendation engines), [14] Cosmos DB Global Distribution (User behavior data)
**Supporting**: [06] Event-driven Architecture (Clickstream data), [17] Data Analytics Architecture (Analytics)
**Foundation**: [07] Azure Front Door + App Gateway WAF (Content delivery), [01] Web App on App Service (Web apps)

### Predictive Maintenance (Manufacturing)
**Primary**: [18] IoT Architecture (Sensor data collection), [19] AI/ML Architecture (Predictive analytics)
**Supporting**: [06] Event-driven Architecture (Real-time telemetry), [16] Data Engineering Architecture (Data processing)
**Foundation**: [08] Hub-and-Spoke Network Architecture (Network foundation), [20] BCDR Architecture (Production uptime)

### Multi-Tenant SaaS Platform (Technology)
**Primary**: [09] Azure Landing Zone (Tenant isolation), [12] Multi-region Active/Active (Global availability)
**Supporting**: [10] Zero Trust Architecture (Security), [11] Identity Architecture (User auth)
**Foundation**: [08] Hub-and-Spoke Network Architecture (Network isolation), [14] Cosmos DB Global Distribution (User data)

### Citizen Services Portal (Public Sector)
**Primary**: [01] Web App on App Service (API backends), [11] Identity Architecture (FedRAMP auth)
**Supporting**: [10] Zero Trust Architecture (Defense-grade security), [09] Azure Landing Zone (Agency isolation)
**Foundation**: [20] BCDR Architecture (Mission-critical), [15] PostgreSQL/MySQL/SQL with Private Endpoints (Government databases)

### Network Management (Telecommunications)
**Primary**: [08] Hub-and-Spoke Network Architecture (Network segmentation), [06] Event-driven Architecture (Network events)
**Supporting**: [16] Data Engineering Architecture (Network analytics), [18] IoT Architecture (Connected devices)
**Foundation**: [10] Zero Trust Architecture (Security), [20] BCDR Architecture (Network reliability)

### Content Streaming Platform (Media)
**Primary**: [07] Azure Front Door + App Gateway WAF (Content delivery), [06] Event-driven Architecture (Real-time engagement)
**Supporting**: [19] AI/ML Architecture (Recommendations), [17] Data Analytics Architecture (Audience analytics)
**Foundation**: [12] Multi-region Active/Active (Global streaming), [14] Cosmos DB Global Distribution (User sessions)

### Fleet Management (Transportation)
**Primary**: [18] IoT Architecture (Vehicle sensors), [14] Cosmos DB Global Distribution (Tracking data)
**Supporting**: [06] Event-driven Architecture (Real-time tracking), [19] AI/ML Architecture (Route optimization)
**Foundation**: [08] Hub-and-Spoke Network Architecture (Network isolation), [20] BCDR Architecture (Operational continuity)

### Learning Management System (Education)
**Primary**: [04] Azure Container Apps Architecture (LMS platform), [15] PostgreSQL/MySQL/SQL with Private Endpoints (Student records)
**Supporting**: [11] Identity Architecture (SSO for institutions), [19] AI/ML Architecture (Personalized learning)
**Foundation**: [01] Web App on App Service (Course content), [10] Zero Trust Architecture (Student data protection)

---

## 🔒 Compliance Requirements by Industry

### Financial Services
- **Data Security**: PCI-DSS → Use [10] Zero Trust Architecture and [08] Hub-and-Spoke Network Architecture
- **Audit Trails**: SOX → Use [16] Data Engineering Architecture and [17] Data Analytics Architecture for comprehensive logging
- **Explainability**: FCRA, SR 11-7 → Use [19] AI/ML Architecture with model explainability
- **Data Residency**: GDPR → Use [12] Multi-region Active/Active with data sovereignty controls
- **Privacy**: PCI-DSS → Use [10] Zero Trust Architecture for PII protection
- **High Availability**: Regulatory requirements → Use [12] Multi-region Active/Active and [20] BCDR Architecture

### Healthcare
- **Patient Privacy**: HIPAA → Use [10] Zero Trust Architecture and [11] Identity Architecture
- **Data Encryption**: HIPAA → Use encryption at rest/transit in all architectures
- **Audit Logs**: HIPAA → Use [16] Data Engineering Architecture and [17] Data Analytics Architecture for comprehensive logging
- **Business Continuity**: Patient safety → Use [20] BCDR Architecture with appropriate RTO/RPO
- **Data Access Control**: HIPAA → Use [11] Identity Architecture with least privilege
- **Secure Messaging**: HITECH → Use [06] Event-driven Architecture with encryption

### Retail
- **Consumer Privacy**: GDPR, CCPA → Use [10] Zero Trust Architecture for consent management
- **Data Deletion**: GDPR Right to Erasure → Use [15] PostgreSQL/MySQL/SQL with Private Endpoints and [14] Cosmos DB Global Distribution with deletion support
- **Payment Security**: PCI-DSS → Use VNet isolation in [08] Hub-and-Spoke Network Architecture
- **Cookie Compliance**: Cookie Laws → Use [01] Web App on App Service for cookie management
- **Data Portability**: GDPR → Use [16] Data Engineering Architecture for data export capabilities

### Manufacturing
- **Industrial Security**: IEC 62443 → Use [10] Zero Trust Architecture and [08] Hub-and-Spoke Network Architecture
- **Network Segmentation**: IEC 62443 → Use [08] Hub-and-Spoke Network Architecture for isolation
- **Safety Standards**: OSHA, Safety Standards → Use [20] BCDR Architecture for production safety
- **Energy Sector**: NERC CIP → Use [08] Hub-and-Spoke Network Architecture for secure connectivity
- **Quality Management**: ISO 9001 → Use [19] AI/ML Architecture for quality control

### Technology & SaaS
- **Security Certification**: SOC 2 → Use [10] Zero Trust Architecture and [09] Azure Landing Zone for compliance monitoring
- **Data Protection**: GDPR, CCPA → Use [10] Zero Trust Architecture for data protection
- **Multi-Tenancy**: SaaS requirements → Use [09] Azure Landing Zone for tenant isolation
- **API Security**: OWASP → Use [02] API Gateway Architecture with security features
- **Incident Response**: SOC 2 → Use [06] Event-driven Architecture for automated response

### Public Sector
- **FedRAMP Authorization**: FedRAMP → Use [09] Azure Landing Zone and [10] Zero Trust Architecture for continuous monitoring
- **Data Sovereignty**: FedRAMP, DoD IL4/5/6 → Use [12] Multi-region Active/Active with region controls
- **Encryption**: DoD IL4/5 → Use Azure Key Vault/BYOK in all architectures
- **Audit Requirements**: FISMA, NIST 800-53 → Use [16] Data Engineering Architecture and [17] Data Analytics Architecture for comprehensive logging
- **Defense Security**: DoD IL4/5/6 → Use [10] Zero Trust Architecture for defense-grade security
- **Classified Information**: ITAR → Use [09] Azure Landing Zone for isolation

### Telecommunications
- **Customer Privacy**: CPNI → Use [10] Zero Trust Architecture for customer data protection
- **Network Security**: ISO 27001 → Use [08] Hub-and-Spoke Network Architecture for network isolation
- **Emergency Services**: E911 → Use [20] BCDR Architecture for critical services
- **Lawful Intercept**: CALEA → Use [06] Event-driven Architecture for data capture
- **Payment Security**: PCI-DSS → Use VNet isolation in [08] Hub-and-Spoke Network Architecture

### Media & Entertainment
- **Child Privacy**: COPPA → Use [10] Zero Trust Architecture for child data protection
- **Content Protection**: DMCA → Use [16] Data Engineering Architecture with DRM
- **User Privacy**: GDPR, CCPA → Use [11] Identity Architecture for consent management
- **Content Regulations**: Various → Use [16] Data Engineering Architecture and [17] Data Analytics Architecture for content compliance
- **Age Verification**: COPPA → Use [11] Identity Architecture with age verification

---

## 🚀 Getting Started by Industry

### Financial Services
1. Start with [09] Azure Landing Zone (regulatory requirement for governance)
2. Implement [10] Zero Trust Architecture (defense-grade security)
3. Deploy [11] Identity Architecture (centralized authentication)
4. Add [15] PostgreSQL/MySQL/SQL with Private Endpoints (secure databases)
5. Implement [20] BCDR Architecture (business continuity)

### Healthcare
1. Start with [10] Zero Trust Architecture (HIPAA compliance)
2. Implement [11] Identity Architecture (user access management)
3. Deploy [15] PostgreSQL/MySQL/SQL with Private Endpoints (EHR systems)
4. Add [16] Data Engineering Architecture (audit trails)
5. Implement [20] BCDR Architecture (patient safety)

### Retail
1. Start with [01] Web App on App Service (content delivery)
2. Implement [07] Azure Front Door + App Gateway WAF (global CDN)
3. Deploy [14] Cosmos DB Global Distribution (shopping carts)
4. Add [19] AI/ML Architecture (recommendations)
5. Implement [17] Data Analytics Architecture (analytics)

### Manufacturing
1. Start with [08] Hub-and-Spoke Network Architecture (network foundation)
2. Implement [10] Zero Trust Architecture (security)
3. Deploy [18] IoT Architecture (sensor data collection)
4. Add [19] AI/ML Architecture (predictive analytics)
5. Implement [20] BCDR Architecture (production uptime)

### Technology & SaaS
1. Start with [09] Azure Landing Zone (tenant isolation)
2. Implement [10] Zero Trust Architecture (security)
3. Deploy [11] Identity Architecture (user authentication)
4. Add [12] Multi-region Active/Active (global availability)
5. Implement [14] Cosmos DB Global Distribution (user data)

### Public Sector
1. Start with [09] Azure Landing Zone (agency isolation)
2. Implement [10] Zero Trust Architecture (defense-grade security)
3. Deploy [11] Identity Architecture (FedRAMP auth)
4. Add [15] PostgreSQL/MySQL/SQL with Private Endpoints (secure databases)
5. Implement [20] BCDR Architecture (mission-critical)

### Telecommunications
1. Start with [08] Hub-and-Spoke Network Architecture (network segmentation)
2. Implement [02] API Gateway Architecture (API management)
3. Deploy [06] Event-driven Architecture (network events)
4. Add [18] IoT Architecture (connected devices)
5. Implement [20] BCDR Architecture (network reliability)

### Media & Entertainment
1. Start with [07] Azure Front Door + App Gateway WAF (content delivery)
2. Implement [01] Web App on App Service (web apps)
3. Deploy [06] Event-driven Architecture (real-time engagement)
4. Add [19] AI/ML Architecture (recommendations)
5. Implement [12] Multi-region Active/Active (global streaming)

### Transportation & Logistics
1. Start with [08] Hub-and-Spoke Network Architecture (network isolation)
2. Implement [03] Microservices on AKS (logistics platforms)
3. Deploy [18] IoT Architecture (vehicle sensors)
4. Add [14] Cosmos DB Global Distribution (tracking data)
5. Implement [20] BCDR Architecture (operational continuity)

### Education
1. Start with [04] Azure Container Apps Architecture (LMS platform)
2. Implement [01] Web App on App Service (course content)
3. Deploy [11] Identity Architecture (SSO for institutions)
4. Add [15] PostgreSQL/MySQL/SQL with Private Endpoints (student records)
5. Implement [19] AI/ML Architecture (personalized learning)

---

## 📊 Architecture Adoption by Industry (Typical)

| Industry | Most Common Architectures | Key Focus |
|----------|--------------------------|-----------|
| **Financial Services** | [09], [10], [11], [15], [16], [17], [20] | Compliance, security, real-time processing, high availability |
| **Healthcare** | [10], [11], [15], [18], [19], [20] | Privacy, data quality, patient safety, regulatory compliance |
| **Retail** | [01], [02], [04], [07], [14], [16], [17], [19] | Personalization, scalability, customer experience, cost optimization |
| **Manufacturing** | [03], [08], [09], [14], [16], [18], [19], [20] | IoT integration, predictive analytics, operational efficiency, uptime |
| **Technology & SaaS** | [01], [02], [03], [04], [07], [09], [10], [11], [12], [14], [20] | Multi-tenancy, rapid deployment, security, global availability |
| **Public Sector** | [09], [10], [11], [15], [16], [17], [18], [20] | Security, compliance, data sovereignty, mission-critical operations |
| **Telecommunications** | [02], [06], [08], [14], [16], [17], [18], [20] | Network management, real-time processing, global connectivity, reliability |
| **Media & Entertainment** | [01], [04], [05], [07], [12], [14], [16], [17], [19] | Content delivery, user engagement, scalability, global reach |
| **Transportation & Logistics** | [03], [06], [08], [14], [18], [19], [20] | Real-time tracking, IoT integration, route optimization, operational continuity |
| **Education** | [01], [02], [04], [10], [11], [15], [16], [17], [19] | Learning management, student data, personalized learning, research computing |

---

## 🔗 Related Resources

- **[README.md](README.md)** - Complete architecture catalog
- **[architectures.md](architectures.md)** - Detailed architecture documentation
- **[Architecture Files](terraform/)** - Terraform code for each architecture
- **[Diagrams](diagrams/)** - Visual architecture diagrams
- **Azure Well-Architected Framework** - https://learn.microsoft.com/azure/architecture/framework/
- **Azure Compliance Center** - https://azure.microsoft.com/en-us/support/trust-center/compliance/
- **Azure Industry Solutions** - https://azure.microsoft.com/en-us/industry/

---

## 💡 Tips for Architecture Selection

1. **Start Simple**: Begin with [08] Hub-and-Spoke Network Architecture and [11] Identity Architecture as foundations
2. **Foundation First**: Implement core networking and identity before advanced patterns
3. **Compliance Early**: Address [10] Zero Trust Architecture and [09] Azure Landing Zone from day one in regulated industries
4. **Cost Awareness**: Always consider serverless options ([04], [05]) for variable workloads
5. **Production Readiness**: Don't skip [20] BCDR Architecture - it's critical for all production workloads
6. **Global Reach**: Leverage [07] Azure Front Door + App Gateway WAF and [12] Multi-region Active/Active for global applications
7. **Scalability First**: Choose architectures that scale automatically ([01], [04], [05], [14])
8. **Security First**: Implement [10] Zero Trust Architecture for all modern applications
9. **Data Strategy**: Use [16] Data Engineering Architecture for analytics and ML workloads
10. **API Strategy**: Use [02] API Gateway Architecture for centralized API management and security

---

## 📞 Support

For industry-specific guidance or architecture selection assistance, consult with your Azure solutions architect or refer to the detailed architecture documentation in the `terraform/` directory and `architectures.md` file.

---
#### Made with ❤️ by [Jaydeep Gohel](https://jaydeepgohel.com)