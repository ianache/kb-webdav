---
type: DASP
id: "CVWD-DASP-001"
title: "Solución propuesta del servicio WebDAV de CloudVault"
description: "Descripción de componentes y responsabilidades de la solución WebDAV (To-Be propuesto), con trazabilidad a los ASR. Sin decisiones tomadas: las opciones de G3 quedan como candidatas."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, solution, webdav]
product: "CVWD"
pack: architecture-design
skill: architecture-asr-and-solution-designer
generated:
  by: "architecture-asr-and-solution-designer/0.4.0"
  at: "2026-12-13T22:00:00-05:00"
sources:
  - id: s02
    resource: raw_content/02-REQUIREMENTS.md
  - id: s04
    resource: raw_content/04-ARCHITECTURAL_CONSTRAINTS.md
  - id: s05
    resource: raw_content/05-USE_CASES_SCENARIOS.md
  - id: s06
    resource: raw_content/06-ARCHITECTURE_VISION.md
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
  - id: acp
    resource: architecture/context/acp-001-webdav-context.md
  - id: c4-001
    resource: architecture/views/c4/c4-001-system-context.md
related: ["CVWD-ACP-001", "CVWD-C4-001", "CVWD-ASR-001", "CVWD-ASR-002", "CVWD-ASR-003", "CVWD-ASR-004"]
---

# CVWD-DASP-001 — Solución propuesta del servicio WebDAV de CloudVault

# Objetivo

Describir los componentes y responsabilidades de la solución To-Be del servicio WebDAV, de forma que G2 pueda revisar la cobertura de cada ASR. No repite el detalle de las vistas C4 ([CVWD-C4-001](../views/c4/c4-001-system-context.md)) ni de las secuencias; las enlaza. La estructura parte de la visión de `06`, que es una propuesta y no una decisión.[^s06]

# ASR y decisiones de origen

| Referencia | Tipo | Resumen | Estado |
|---|---|---|---|
| [CVWD-ASR-001](../asrs/asr-001-disponibilidad-recuperacion.md) | ASR | Disponibilidad, conmutación y RTO/RPO | draft; C-02 y C-04 abiertos |
| [CVWD-ASR-002](../asrs/asr-002-rendimiento-latencia.md) | ASR | Latencia de PROPFIND, API y transferencia | draft; C-03 y C-08 abiertos |
| [CVWD-ASR-003](../asrs/asr-003-seguridad-auditoria.md) | ASR | Autenticación, cifrado y auditoría inmutable | draft; C-06, C-09, C-10, C-12, C-13 abiertos |
| [CVWD-ASR-004](../asrs/asr-004-escalabilidad-concurrencia.md) | ASR | Escala, bloqueos y consistencia | draft; C-07 y C-11 abiertos |
| [CVWD-ACP-001](../context/acp-001-webdav-context.md) | Contexto | Candidatos D-01 a D-09 para G2 y G3 | draft; excepción CA-04.3 |
| Decisiones (ADR) | ADR | Pendientes de G3 | UNKNOWN — decisión abierta: no hay ADR en el run |

# Solución propuesta

Un servicio WebDAV (RFC 4918) sin estado en su capa de protocolo, con estado en metadatos, bloqueos y auditoría. El contenido se guarda detrás de una capa de abstracción de almacenamiento. Los componentes de la visión (06) se agrupan en diez responsabilidades (C-01 a C-10).

Las siguientes decisiones no se toman en este documento. Están como candidatas para G3:
- D-01 Adaptadores para almacenamiento multinube (ACP).
- D-03 Kubernetes con malla de servicios Istio/Envoy (s04 lo fija como restricción, R-02 y R-05; la decisión de malla queda en G3).
- D-04 Consistencia fuerte en metadatos, contenido eventual (s02, s04).
- D-05 Auditoría con log de eventos sobre mensajería (s06).
- D-06 Coordinación de bloqueos con consenso Raft (s06, pendiente de verificar).

# Diagrama de arquitectura de la solución

Diagrama: vista de contenedores del mismo nivel que la visión de `06`. Las relaciones corresponden a los flujos de escritura y lectura de la visión.

```mermaid
flowchart LR
    subgraph SOL["Servicio WebDAV de CloudVault (To-Be propuesto)"]
        C01["C-01 Gateway y control de tasas"]
        C02["C-02 Manejador WebDAV"]
        C03["C-03 Autenticación y autorización"]
        C04["C-04 Gestor de bloqueos"]
        C05["C-05 Servicio de metadatos"]
        C06["C-06 Capa de almacenamiento"]
        C07["C-07 Servicio de versiones"]
        C08["C-08 Servicio de auditoría"]
        C09["C-09 Búsqueda e indexación"]
        C10["C-10 Notificaciones y webhooks"]
    end
    C01 --> C02
    C02 --> C03
    C02 --> C04
    C02 --> C05
    C05 --> C07
    C06 --> C07
    C02 --> C06
    C02 --> C08
    C07 --> C09
    C07 --> C10
```

# Componentes y responsabilidades

| ID | Componente | Responsabilidad | Vista C4 | Fuente |
|---|---|---|---|---|
| C-01 | Gateway y control de tasas | TLS, enrutado, límites de tasa, compresión. Malla Istio/Envoy sin gateway propio (s04). CDN delante del servicio: UNKNOWN — decisión abierta: decisión en G2 | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s04, s06 |
| C-02 | Manejador WebDAV | Procesar métodos PROPFIND, MOVE, COPY, DELETE, MKCOL, LOCK, UNLOCK, cabecera Depth | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 FR-1, s06 Componente 2 |
| C-03 | Autenticación y autorización | Autenticación multiprotocolo, ACL finas, tokens de API, sesiones, MFA. Caché de credenciales de 1 h (C-13) | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 FR-2, s06 Componente 3, s07 |
| C-04 | Gestor de bloqueos | Bloqueos exclusivos y compartidos, expiración a 24 h, cola justa, detección de interbloqueos | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 FR-4, s06 Componente 4 |
| C-05 | Servicio de metadatos | Metadatos, listados paginados, propiedades personalizadas, consistencia fuerte | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 FR-1.4, s06 Componente 5, s04 |
| C-06 | Capa de almacenamiento | Adaptadores S3, GCS, Azure Blob, NFS, MinIO; replicación de respaldo; compresión; fragmentación | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 FR-5, s04 R-04, s06 Componente 6 |
| C-07 | Servicio de versiones | Historial, comparación, restauración, políticas de retención. Límite de 100 versiones (FR-3.1) frente a 5 en el MVP (s06) | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 FR-3, s06 Componente 7 |
| C-08 | Servicio de auditoría | Captura de operaciones, registro a prueba de manipulación, archivo a largo plazo, consultas | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 NFR-4.5, s06 Componente 8, s05 UC-5 |
| C-09 | Búsqueda e indexación | Búsqueda de texto completo y por metadatos. Motor por decidir (Elasticsearch en s06) | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 FR-7, s06 Componente 9 |
| C-10 | Notificaciones y webhooks | Notificaciones de cambios, webhooks con reintentos y colas de mensajes fallidos | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | s02 FR-6.4, s06 Componente 10, s07 |

Componentes que la visión menciona y no se incluyen como componente propio: panel de administración (s06, "Admin/Ops Dashboard") y presencia en tiempo real (FR-6.1). Quedan como UNKNOWN — decisión abierta: G2.

# Interacciones clave

- Escritura de archivo: flujo de la visión (06, "Write Path"). Ver [CVWD-SEQ-001](../views/sequences/seq-001-escritura-webdav.md).
- Conmutación por fallo: UC-4 de s05. Ver [CVWD-SEQ-002](../views/sequences/seq-002-conmutacion-por-fallo.md).

# Alternativas descartadas

UNKNOWN — decisión abierta: no hay ADR que justifique descartes. Ninguna alternativa se descarta en G2.

# Trazabilidad

| ASR | Componentes que lo cubren | Medida prevista | Verificación |
|---|---|---|---|
| CVWD-ASR-001 | C-01, C-04, C-05, C-06 | RTO/RPO UNKNOWN — decisión abierta: C-02 | UNKNOWN — decisión abierta: prueba de conmutación |
| CVWD-ASR-002 | C-01, C-02, C-03, C-05 | p95 o p99 UNKNOWN — decisión abierta: C-08 | UNKNOWN — decisión abierta: prueba de carga |
| CVWD-ASR-003 | C-01, C-03, C-06, C-08 | Revocación UNKNOWN — decisión abierta: C-13; retención UNKNOWN — decisión abierta: C-06 | UNKNOWN — decisión abierta: revisión de seguridad |
| CVWD-ASR-004 | C-04, C-05, C-07 | Modelo UNKNOWN — decisión abierta: C-11 | UNKNOWN — decisión abierta: prueba de consistencia |

# Evidencia y procedencia

- Componentes y responsabilidades: visión de `06` (s06) y requisitos de `02` (s02). Tecnologías de `04` (s04).
- Ningún componente tiene tecnología elegida: la elección es decisión de G3.
- Lo no verificado (T-01 a T-06 del ACP) se marca como INFERENCE.

# Riesgos, dependencias y preguntas abiertas

- Dependencia: el diagrama es de la visión de `06`. No está validado con la línea base aguas arriba (`x-condition: waived-upstream`).
- Riesgos: T-03 (cargas reanudables y colas de bloqueo no están en RFC 4918); T-04 (edición en Office web usa WOPI, no WebDAV); T-05 (versiones de Go, Kubernetes, PostgreSQL y Oracle fuera de soporte).
- Preguntas abiertas: C-01 a C-16 del ACP. Las que afectan a esta solución son C-02, C-05, C-07, C-09, C-11 y C-14 (los otros backends).
- Regla: el texto de esta solución no es un ADR. Cada decisión necesita su ADR en G3.

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s06]: `raw_content/06-ARCHITECTURE_VISION.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
