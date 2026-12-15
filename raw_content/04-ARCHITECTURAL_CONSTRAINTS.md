# Architectural Constraints & Decisions

## Technical Constraints

### Language & Runtime
- **Backend**: Go 1.21+ (chosen for performance and concurrency)
- **Frontend**: TypeScript + React (web), Swift + Kotlin (mobile)
- **Desktop Clients**: Python + pywebdav (cross-platform compatibility)
- **Build**: Container images must run on Kubernetes 1.27+

### Storage Constraints
- **Maximum file size**: 1TB per file
- **Maximum objects per namespace**: 1 billion
- **Storage backend diversity**: Must support S3, GCS, Azure Blob, NFS, MinIO
- **Data residency**: GDPR requires EU data stay in EU

### Network Constraints
- **Protocol Support**: HTTP/1.1, HTTP/2, gRPC for internal communication
- **NAT Traversal**: Support for clients behind corporate firewalls
- **Bandwidth**: Support clients on 1Mbps connections (mobile users)
- **DNS**: Geo-DNS routing for latency optimization

### Security Constraints
- **Encryption**: TLS 1.3 mandatory, TLS 1.2 deprecated post-launch
- **Key Management**: HSM-based key storage for PII/PHI data
- **Secret Storage**: Vault integration required (not hardcoded configs)
- **Audit**: Complete immutable audit trail (12-year retention)

### Integration Constraints
- **Legacy Support**: Must integrate with Oracle 11g and PostgreSQL 9.6
- **Message Queue**: Support Kafka, RabbitMQ, GCP Pub/Sub
- **API Gateway**: Istio/Envoy for service mesh (not custom gateway)
- **Monitoring**: Prometheus/Grafana stack mandatory

## Deployment Model Constraints

### Multi-Cloud Support
- **Primary**: AWS (US-East-1, Europe-West-1)
- **Secondary**: GCP (us-central1, europe-west1)
- **Tertiary**: Azure (East US, West Europe)
- **Self-Hosted**: Docker Compose + Kubernetes Helm for on-prem

### High Availability Requirements
- **Region Failover**: Active-active across 3 regions
- **Zone Redundancy**: Minimum 3 zones per region
- **Database Replication**: RPO 5 minutes, RTO 15 minutes
- **Cache Layer**: Redis distributed across zones

### Scaling Constraints
- **Horizontal Scaling**: Stateless API servers (auto-scale 1-1000 instances)
- **Vertical Scaling**: Max 128 GB RAM per instance (cost-performance tradeoff)
- **Connection Pooling**: Max 10K connections per server
- **Rate Limiting**: Token bucket algorithm, 1M requests/sec global

## Organizational Constraints

### Team Constraints
- **Skills Available**: Go expertise (high), Kubernetes (medium), ML (none)
- **Training Time**: 4 weeks per engineer for new domain knowledge
- **External Expertise**: Budget for 3-month contract architect consultant

### Process Constraints
- **Release Cycle**: 2-week sprints, releases every sprint
- **Code Review**: 2 approvals required (1 architecture, 1 security)
- **Testing**: >80% code coverage required for PR merge
- **Documentation**: API docs auto-generated from OpenAPI specs

### Schedule Constraints
- **MVP Launch**: 6 months (by June 2024)
- **Beta**: 3 months (June-August)
- **General Availability**: September 2024
- **Phase 1 Features**: WebDAV core + auth + versioning only
- **Phase 2 Features**: Search, collaboration, mobile (by Dec 2024)

## Data Model Constraints

### Consistency Model
- **Strong Consistency**: Metadata operations (permissions, locks)
- **Eventual Consistency**: File content (5-second max lag)
- **Atomic Transactions**: Transaction log replicated to all regions

### Schema Evolution
- **Backward Compatibility**: 2 schema versions supported simultaneously
- **Migration**: Zero-downtime migrations required
- **Versioning**: API versioning via Accept-Version header

## Compliance & Policy Constraints

### Security Policies
- **Password Policy**: Min 12 chars, complexity requirements, 90-day rotation
- **IP Whitelisting**: Supported but not required
- **Device Compliance**: Mobile MDM integration available
- **VPN Requirement**: Optional, can be enforced per customer

### Data Retention
- **Active Data**: Kept indefinitely (customer configurable)
- **Deleted Data**: Soft-delete with 30-day recovery window
- **Audit Logs**: 10-year retention mandatory
- **Backups**: 7-year cold storage for compliance

### Regulatory Compliance
- **Data Residency**: GDPR (EU), CCPA (California), LGPD (Brazil)
- **Industry**: Healthcare (HIPAA), Finance (SOC2), Federal (FedRAMP roadmap)
- **Export Controls**: US ITAR/EAR compliance for file transfer

## Third-Party Dependencies

### Critical Dependencies
| Component | Version | Risk | Alternative |
|-----------|---------|------|-------------|
| Go Standard Library | 1.21+ | Low | N/A |
| gRPC | 1.60+ | Medium | Custom protocol (not recommended) |
| PostgreSQL | 14+ | Medium | TimescaleDB (managed) |
| Redis | 7.0+ | Medium | Memcached (less feature-rich) |
| Kubernetes | 1.27+ | Medium | Docker Swarm (operational burden) |
| Istio | 1.17+ | High | Linkerd (learning curve) |
| Prometheus | 2.40+ | Low | Datadog (vendor dependency) |

### Acceptable Risk Mitigation
- Two container orchestration strategies identified
- Database failover tested quarterly
- Vendor lock-in assessed for each dependency
