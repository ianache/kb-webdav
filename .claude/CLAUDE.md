# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project: CVWD — CloudVault WebDAV Document Management Service

**Status**: Architecture Phase (G2 → G3)  
**Scope**: Enterprise WebDAV service with 100K concurrent users, multi-cloud, 99.95% SLA, SOC2 compliance  
**Timeline**: MVP M6 (single-region), GA M9 (multi-region, mobile roadmap M12+)  
**Tech Stack**: Go 1.21+, Kubernetes 1.27+, PostgreSQL 15, Redis 7, Kafka 7.5, MinIO (dev)

---

## Knowledge Base Structure & Search Strategy

### Primary Knowledge Folders (Always Index)

```
business/               # Business objectives, context packs, compliance drivers
requirements/           # Requirement Context Packs (RCP), use cases, acceptance criteria
architecture/           # ASRs, ADRs, C4 views, decision records, handoffs
design/                 # Design specs, UI/UX (TODO: add in M5)
testing/                # Test strategies, load baselines (TODO: add in M4)
```

### Index Strategy: Use `/graphify` FIRST

**Rule**: Before answering questions about system design, requirements, or decisions, **always invoke `/graphify`** to explore knowledge graph connections.

```bash
/graphify                              # Graph the entire codebase
/graphify --query "WebDAV architecture"  # Find related documents
/graphify --filter business             # Focus on business objectives
```

**Why**: The project has deep OKF (OpenKAF) artifacts with cross-references:
- Requirements trace to Business Objectives (BOs)
- Architecture Decisions (ADRs) justify themselves with Attribute Scenarios (ASRs)
- Quality attributes link to Decisions via Evidence

Graphify reveals these chains; grep finds keywords.

### Key Documents by Phase

| Phase | Document | Purpose |
|-------|----------|---------|
| **G0** | `raw_content/01-PROBLEM_STATEMENT.md` | Problem statement, opportunity, constraints |
| | `business/objectives/BO-*.md` | Why we're building (compliance, cost, growth) |
| **G1** | `requirements/context-packs/RCP-001-*.md` | Requirements validated with traces |
| | `architecture/context/acp-001-webdav-context.md` | Decisions context, contradictions, unknowns |
| **G2** | `architecture/asrs/asr-00*.md` | Quality attribute scenarios (4 ASRs) |
| | `architecture/adrs/adr-00*.md` | Architecture decisions (5+ ADRs) |
| **G3** | `architecture/handoffs/adh-*.md` | Handoff to implementation |

---

## Architecture Overview

### System Context (C4 Level 1)

**Users**: Enterprise admins, end-users (native OS clients), integrators  
**External Systems**: S3/GCS/Azure (storage), PostgreSQL (metadata), Kafka (audit), OAuth/OIDC (auth)  
**Deployment**: Kubernetes (prod), Docker Compose (dev)

### Design Decisions (Resolved)

#### D-01: Storage Abstraction
**Decision**: Repository pattern with provider plugins (S3, GCS, Azure Blob, NFS, MinIO)  
**Why**: Multi-cloud requirement; dev-prod parity via MinIO S3-compatible interface  
**Impl**: `internal/storage/repository.go` interface + adapter per backend

#### D-02: Backend Language
**Decision**: Go 1.21+  
**Why**: Concurrency (100K connections with goroutines), performance, WebDAV ecosystem  
**Tradeoff**: Team talent acquisition (C-16, addressed via hiring M-1)

#### D-03: Orchestration
**Decision**: Kubernetes (prod), Docker Compose (dev)  
**Why**: Multi-cloud, Helm for on-premise, Istio for mTLS/observability  
**Dev**: Single `docker-compose up` without learning K8s

#### D-04: Consistency Model
**Decision**: Strong metadatas + Eventual content (5s)  
**Why**: Prevents lost updates on permissions/locks; content replication is eventual  
**Topology**: Hub-and-spoke (AWS primary, GCP/Azure secondary)

#### D-05: Audit & Event Sourcing
**Decision**: PostgreSQL transaction log → Kafka → S3 Glacier (12-year retention)  
**Why**: Immutable audit trail; searchable via Elasticsearch; complies with HIPAA  
**Tradeoff**: Operational complexity; mitigated via Event Sourcing patterns

#### D-06: Distributed Locks
**Decision**: etcd (Raft consensus) with auto-expiry  
**Why**: Part of K8s control plane; transparent to business logic  
**TTL**: 24h (FR-4.3), auto-renewal on client keepalive

#### D-07: Native WebDAV Auth (SSO + MFA)
**Decision**: Hybrid OAuth2 + Token Persistence  
**Why**: Native clients (Windows Explorer, Finder) can't do interactive OIDC  
**Solution**: Token stored in OS Keychain/Credential Manager; OAuth Proxy before Istio  
**MVP**: M4-M5 POC required (T-01 risk verification)

#### D-08: Resumable Uploads
**Decision**: HTTP Range + Custom WebDAV extension header  
**Why**: RFC 4918 doesn't define resumable uploads; Windows client limits 50 MB by default (T-02)  
**Impl**: Middleware in Go before WebDAV handler; validates chunk contiguity

#### D-09: Encryption Strategy
**Decision**: Bifurcated (MVP ≠ M12)  
- **MVP (M6-M9)**: Server-side cipher at rest (AES-256 in S3/GCS/Azure + HSM for PII)  
- **M12+**: Optional client-side E2E (requires search/diff index redesign)  
**Tradeoff**: Search/compression/diff unavailable if E2E chosen

#### D-10: Development Containers
**Decision**: MinIO for S3 storage (dev), PostgreSQL 15, Redis 7, Kafka 7.5  
**Why**: Zero AWS dependency; reproducible dev environment  
**Setup**: `make dev-setup` (single command)

---

## Development Workflow

### Quick Start

```bash
# 1. Setup environment
make env-setup                  # Create .env from template
make dev-setup                  # docker-compose up + verify health

# 2. Verify services
make check-health               # PostgreSQL, Redis, MinIO, Kafka, Prometheus ✅

# 3. View logs
make docker-logs                # API service logs
docker-compose logs -f postgres # PostgreSQL logs
```

### Common Commands (via Makefile)

```bash
# Docker Compose
make docker-up                  # Start all services
make docker-down                # Stop services
make docker-restart             # Restart after code changes
make docker-clean               # Reset (WARNING: loses data)

# Database
make postgres-cli               # Connect to PostgreSQL shell
make db-reset                   # Reinitialize schema (clears data)
make db-backup                  # Dump database to SQL file

# Testing & Linting
make test                       # Run unit tests
make test-coverage              # Generate coverage report
make test-integration           # Integration tests (requires docker-compose)
make lint                       # golangci-lint
make fmt                        # gofmt + goimports

# Development
make build                      # Build binary to ./tmp/api
make run                        # docker-compose + go run (hot development)
make shell-api                  # Exec into API container
make shell-postgres             # Exec into PostgreSQL container

# Monitoring
make check-health               # Service status (health checks)
make minio-console              # Print MinIO web console URL
make kafka-topics               # List Kafka topics
```

### Services & Access

| Service | Port | URL/Access | Credentials |
|---------|------|------------|-------------|
| **API** | 8080 | `http://localhost:8080` | — |
| **MinIO** | 9000/9001 | `http://localhost:9001` (web) | `minioadmin`/`minioadmin123` |
| **PostgreSQL** | 5432 | `make postgres-cli` | `cvwd`/`cvwd_dev_password` |
| **Redis** | 6379 | `make redis-cli` | — |
| **Kafka** | 9092 | `make kafka-topics` | — |
| **Prometheus** | 9090 | `http://localhost:9090` | — |
| **Grafana** | 3000 | `http://localhost:3000` | `admin`/`admin` |

---

## Project Decisions & Quality Attributes

### Resolved Contradictions (G2 Decisions)

| ID | Question | Resolution | ASR |
|----|----------|-----------|-----|
| C-02 | RTO/RPO: 15m/5m vs 60s/0? | **15 min RTO / 5 min RPO** | ASR-001 |
| C-04 | 99.95% uptime SLA? | **MVP 99.9%, GA 99.95%** | ASR-001 |
| C-05 | Throughput: 10K req/s per region? | **10K req/s confirmed** | ASR-002 |
| C-08 | Latency percentile: p95 vs p99? | **p99 (100ms intra-region)** | ASR-002 |
| C-11 | Write conflicts: LWW vs hub-spoke? | **Hub-and-spoke (home region wins)** | ASR-004 |
| C-13 | Token revocation: immediate vs 1h cache? | **5 min cache + 60 min fallback** | ASR-003 |

**Reference**: See `architecture/asrs/` for full Attribute Scenario details.

### Key ADRs (Architecture Decision Records)

- `adr-001-consistencia-topologia-escritura.md` — Consistency model, topology
- `adr-002-recuperacion-ante-desastres.md` — Failover, RTO/RPO
- `adr-003-autenticacion-clientes-nativos.md` — WebDAV native auth (OAuth + tokens)
- `adr-004-cifrado-contenido.md` — Encryption strategy (server-side MVP, E2E M12+)
- `adr-005-auditoria-escritura.md` — Event sourcing, immutable audit trail

**Convention**: ADRs use template `Status: [Draft | Proposed | Accepted | Deprecated]`  
**Decisions**: Accepted ADRs are binding; Proposed/Draft are under review

---

## Code Architecture (Backend - Go)

### Directory Layout

```
cmd/api/
  main.go                       # Entry point, server startup

internal/
  api/
    handlers.go                 # HTTP/WebDAV endpoints
  storage/
    repository.go               # Abstraction interface (D-01)
    s3.go, gcs.go, etc.         # Provider implementations
  db/
    models.go                   # Domain entities (File, Lock, Permission)
    queries.go                  # PostgreSQL access (sqlc-generated or manual)
  cache/
    locks.go                    # Distributed locks via etcd/Redis
  audit/
    events.go                   # Event sourcing, Kafka publishing
  auth/
    oauth.go                    # OAuth2 proxy (D-07)

pkg/
  webdav/
    protocol.go                 # RFC 4918 implementation helpers
  errors/
    errors.go                   # Domain error types
```

### Core Interfaces (Understand First)

1. **Storage Repository** (D-01)
   - Impl: `ReadObject`, `WriteObject`, `DeleteObject`, `ListObjects`
   - Backends: AWS S3, GCP GCS, Azure Blob, NFS, MinIO
   - Dev: MinIO replaces AWS; code is identical

2. **Lock Manager** (D-06)
   - Impl: Acquire, Release, Renew (via etcd leases)
   - Guarantees: Exclusive, auto-expiry 24h, FIFO queue

3. **Audit Log** (D-05)
   - Impl: Post event to Kafka → Glacier (asynchronous)
   - Guarantee: REJECT write if Kafka fails (C-12 decision)

4. **Auth Chain** (D-07)
   - OAuth Proxy → Token validation → ACL check
   - WebDAV native clients use token (Keychain-stored)

---

## Testing Strategy

### Layers

| Layer | Tool | Focus | Command |
|-------|------|-------|---------|
| **Unit** | Go testing | Storage adapters, lock logic, errors | `make test` |
| **Integration** | docker-compose + Go test tags | DB, Kafka, Redis | `make test-integration` |
| **Load** | wrk/locust | 10K req/s baseline, p99 latency | `make load-test` (TODO) |
| **E2E** | Postman/Newman | WebDAV protocol flows | (TODO) |

### Coverage Target

**Requirement**: >80% (R-08)  
**Check**: `make test-coverage`, view `coverage.html`

---

## Decision Documentation Standards

### When to Write

1. **ADR (Architecture Decision Record)**: When making a decision that affects >1 component or long-term constraints
2. **ASR (Attribute Scenario Record)**: When defining a quality attribute (latency, availability, etc.)
3. **Comment in code**: Only if the WHY is non-obvious or a workaround for a specific bug

### ADR Template

```markdown
# ADR-NNN: Title

## Status
Proposed | Accepted | Deprecated

## Decision
(The decision taken, in a few lines)

## Context
(Why we needed to decide; constraints; tradeoffs)

## Consequences
(What changes as a result; risks; mitigation)

## References
- Related ADR/ASR/RCP links
```

---

## Collaboration with External Tools

### Business Knowledge (OKF)

If asked about *why* we're building (compliance, revenue, cost):

```bash
/graphify --filter business
```

This surfaces:
- `business/objectives/BO-*.md` (Business Drivers)
- `business/context-packs/BCP-*.md` (Stakeholder context)

### Requirements Validation

If requirements need validation or traceability:

```bash
/graphify --filter requirements
```

This finds:
- `requirements/context-packs/RCP-*.md` (Requirements validated with sources)
- Traces back to `raw_content/*.md` (originating documents)

### Architecture Exploration

Before designing components:

```bash
/graphify --query "storage abstraction"
# Returns: D-01, relevant ASRs, test implications
```

---

## Performance Baselines (G2 Requirements)

**Collect in M2 via load testing** (see `testing/` folder when created):

- **PROPFIND (1000 items)**: <500 ms p99 ✓ (QA-01, ASR-002)
- **API latency**: <100 ms p99 intra-region ✓ (QA-02, ASR-002)
- **Throughput**: 10K req/s per region, no degradation ✓ (QA-05, ASR-002)
- **Failover time**: 60 s zone-to-zone, 15 min region-to-region ✓ (QA-01/03, ASR-001)
- **Lock contention**: <10 ms acquisition when no conflict ✓ (QA-03, ASR-004)
- **Audit latency**: <5 s query for 1 year of data ✓ (QA-04, ASR-003)

---

## CI/CD Integration (Future)

**When adding GitHub Actions** (M2+):

1. Run `make lint` on every PR
2. Run `make test` with 80% coverage gate
3. Build Docker image: `docker build -t cvwd-api:$COMMIT_SHA .`
4. Load tests (wrk to 10K req/s) on staging before merge

---

## Common Gotchas

### 1. MinIO vs AWS S3
- **Dev**: MinIO S3 API (identical to AWS)
- **Prod**: AWS S3 credentials in Vault
- **Env var**: `STORAGE_BACKEND=minio` (dev) vs `STORAGE_BACKEND=s3` (prod)

### 2. PostgreSQL Connection Issues
```bash
# If "connection refused":
docker-compose restart postgres
docker-compose exec postgres pg_isready
```

### 3. Hot Reload in Dev
```bash
# Option A: Air (auto-rebuild on file change)
go install github.com/cosmtrek/air@latest
air  # Requires .air.toml (included)

# Option B: Manual rebuild
make docker-rebuild
```

### 4. Locking Contention
- Locks are in etcd (not Redis) → lower latency for distributed consensus
- TTL 24h with auto-renewal on keepalive
- If lock expires: client must retry (not auto-renewed)

---

## Migration from Planning to Implementation (M1 Handoff)

**Handoff Document**: `architecture/handoffs/adh-001-handoff-desarrollo-webdav.md`

**Key Deliverables for Impl Team** (M1):
1. ✅ ADRs (5+) finalized
2. ✅ C4 component diagram
3. ✅ DB schema + migration strategy
4. ✅ OpenAPI spec (3.0+)
5. ✅ Error handling convention
6. ✅ Logging/tracing strategy (via Prometheus + Grafana)

---

## References

- **Setup**: See `SETUP.md` (complete onboarding)
- **Docker Compose**: `DOCKER_COMPOSE_README.md` (services, troubleshooting)
- **Decisions**: See `architecture/asrs/` and `architecture/adrs/` (Why, not what)
- **Business Context**: `business/objectives/` and `raw_content/` (Requirements origin)

---

## Questions or Changes?

If this guidance becomes outdated:
1. Update this file with the correction
2. Update the corresponding decision document (ADR/ASR)
3. Leave a comment in git explaining why

**Last Updated**: 2026-12-14  
**Next Review**: Before M2 (Load testing phase)
