---
type: C4
id: "CVWD-C4-001"
title: "C4 nivel 1 — Contexto del servicio WebDAV"
description: "Personas y sistemas externos que interactúan con el servicio WebDAV de CloudVault (To-Be propuesto)."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, c4]
product: "CVWD"
pack: architecture-design
skill: architecture-context-and-evidence-designer
generated:
  by: "architecture-context-and-evidence-designer/0.4.0"
  at: "2026-12-13T18:38:24-05:00"
sources:
  - id: s01
    resource: raw_content/01-PROBLEM_STATEMENT.md
  - id: s02
    resource: raw_content/02-REQUIREMENTS.md
  - id: s03
    resource: raw_content/03-STAKEHOLDERS_CONTEXT.md
  - id: s04
    resource: raw_content/04-ARCHITECTURAL_CONSTRAINTS.md
  - id: s05
    resource: raw_content/05-USE_CASES_SCENARIOS.md
  - id: s06
    resource: raw_content/06-ARCHITECTURE_VISION.md
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
related: ["CVWD-ACP-001"]
---

# CVWD-C4-001 — Contexto del servicio WebDAV

# Objetivo

Acordar la frontera del sistema antes de diseñar la solución. Audiencia: interesados y arquitectura. Contexto: [CVWD-ACP-001](../../context/acp-001-webdav-context.md).

# Nivel y alcance

Nivel: contexto
Alcance: WebDAV Document Management Service (To-Be propuesto, incluye sus aplicaciones web, móvil y de escritorio).

# Elementos

| ID | Nombre | Tipo (persona, sistema, contenedor, componente, sistema externo) | Responsabilidad | Tecnología | Fuente |
|---|---|---|---|---|---|
| P-01 | Administrador empresarial | persona | Gestiona espacios, ACL e identidad | — | s03, s05 |
| P-02 | Usuario final | persona | Accede y edita documentos | — | s03, s05 |
| P-03 | Desarrollador integrador | persona | Automatiza mediante API | — | s03, s05 |
| P-04 | Oficial de cumplimiento | persona | Consulta auditoría | — | s05 |
| P-05 | Operaciones | persona | Opera y recupera el servicio | — | s05 |
| S-01 | Servicio WebDAV | sistema | Gestión documental: acceso, permisos, locks, versiones, auditoría, búsqueda | Por decidir | s01 |
| X-01 | Clientes nativos y Office | sistema externo | Montaje y edición sobre WebDAV | Windows, macOS, Linux, Office | s01 |
| X-02 | Proveedores de identidad | sistema externo | Autenticación y grupos | AD, LDAP, Okta, Azure AD, Auth0 | s07 |
| X-03 | Almacenamiento de objetos y archivos | sistema externo | Guarda el contenido | S3, GCS, Azure Blob, MinIO, NFS | s04, s07 |
| X-04 | Sistemas heredados | sistema externo | Datos y almacenamiento existentes | Oracle 11g, PostgreSQL 9.6 | s03, s04 |
| X-05 | Consumidores de eventos | sistema externo | Reciben notificaciones y webhooks | Kafka, RabbitMQ, Pub/Sub, SQS, HTTP | s05, s07 |
| X-06 | Observabilidad | sistema externo | Métricas, logs, trazas | Prometheus, Grafana, OpenTelemetry | s04, s07 |
| X-07 | Gestión de claves y secretos | sistema externo | Claves y secretos | HSM, Vault | s04 |
| X-08 | Facturación | sistema externo | Cobro por uso | Stripe, Zuora o propio | s07 |
| X-09 | Correo | sistema externo | Avisos transaccionales | SendGrid, SES | s07 |

# Relaciones

| Desde | Hacia | Descripción | Protocolo o mecanismo | Fuente |
|---|---|---|---|---|
| P-01 | S-01 | Administra | HTTPS (consola) | s05 UC-1 |
| P-02 | X-01 | Trabaja con archivos | Sistema operativo y Office | s05 UC-2 |
| P-02 | S-01 | Usa web y móvil propios | HTTPS | s04 |
| X-01 | S-01 | Lee, escribe y bloquea | WebDAV sobre HTTP/1.1 y HTTP/2 | s01, s02 |
| P-03 | S-01 | Automatiza | API REST | s05 UC-3 |
| P-04 | S-01 | Consulta y exporta auditoría | API de auditoría | s05 UC-5 |
| P-05 | S-01 | Opera | Consola y herramientas de plataforma | s05 UC-4 |
| S-01 | X-02 | Autentica y sincroniza | SAML2, OAuth2/OIDC, LDAP | s07 |
| S-01 | X-03 | Almacena contenido | SDK o HTTP; NFS | s07 |
| S-01 | X-04 | Integra y migra | Pendiente de G2 | s04 |
| S-01 | X-05 | Publica eventos | Mensajería y webhooks | s07 |
| S-01 | X-06 | Exporta telemetría | Métricas y trazas | s07 |
| S-01 | X-07 | Obtiene claves y secretos | Pendiente de G2 | s04 |
| S-01 | X-08 | Envía consumo | REST | s07 |
| S-01 | X-09 | Envía avisos | SMTP o REST | s07 |

# Diagrama

```mermaid
flowchart TB
  P01(["Administrador"])
  P02(["Usuario final"])
  P03(["Integrador"])
  P04(["Cumplimiento"])
  P05(["Operaciones"])
  X01["Clientes nativos y Office"]
  S01["Servicio WebDAV de CloudVault"]
  X02["Proveedores de identidad"]
  X03["Almacenamiento S3, GCS, Azure, MinIO, NFS"]
  X04["Sistemas heredados"]
  X05["Consumidores de eventos"]
  X06["Observabilidad"]
  X07["Claves y secretos"]
  X08["Facturación"]
  X09["Correo"]

  P01 -->|administra| S01
  P02 -->|edita| X01
  P02 -->|web y móvil| S01
  X01 -->|WebDAV| S01
  P03 -->|API REST| S01
  P04 -->|auditoría| S01
  P05 -->|opera| S01
  S01 -->|autentica| X02
  S01 -->|almacena| X03
  S01 -->|integra| X04
  S01 -->|eventos| X05
  S01 -->|telemetría| X06
  S01 -->|claves| X07
  S01 -->|consumo| X08
  S01 -->|avisos| X09
```

# Evidencia y procedencia

Cada elemento y relación cita su fuente en las tablas. La visión de `06` incluye una CDN delante del servicio; se considera parte de la solución y se decide en G2.

# Riesgos, dependencias y preguntas abiertas

- La relación S-01 → X-04 no está definida: integrar, migrar o convivir.
- No está claro si los backends de almacenamiento son de CloudVault o del cliente.
- La viabilidad de X-01 con SSO y MFA está sin verificar (T-01 del contexto).
- FTP no aparece en la vista To-Be: falta el plan de transición.
