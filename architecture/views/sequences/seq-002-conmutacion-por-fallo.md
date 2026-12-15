---
type: SEQ
id: "CVWD-SEQ-002"
title: "Secuencia de conmutación por fallo de la región primaria"
description: "Flujo de detección de la caída de la región primaria, conmutación a la secundaria y retorno (failback), según UC-4. Tiempos y pares RTO/RPO sin fijar."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, sequence, failover]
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
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
  - id: dasp
    resource: architecture/solutions/dasp-001-solucion-webdav.md
related: ["CVWD-DASP-001", "CVWD-ASR-001"]
---

# CVWD-SEQ-002 — Secuencia de conmutación por fallo de la región primaria

# Objetivo

Describir la conmutación automática cuando la región primaria pierde conectividad, según UC-4 (s05), y el retorno posterior. Lo origina [CVWD-ASR-001](../../asrs/asr-001-disponibilidad-recuperacion.md) (QA-01, QA-03 y QA-04). No fija RTO ni RPO: C-02 y C-04 están abiertos.

# Escenario

- Disparador: monitorización pierde conectividad con la región primaria (s05 UC-4, paso 1).
- Precondiciones: existe una región secundaria con datos replicados. Hay sistema de monitorización (s04, Prometheus/Grafana).
- Resultado esperado: el tráfico pasa a la región secundaria, las peticiones en vuelo se reintentan y los usuarios siguen trabajando. Tras la recuperación, se hace un failback planificado (s05, pasos 7 a 9).

# Participantes

| ID | Participante | Tipo | Fuente |
|---|---|---|---|
| P-01 | Monitorización (X-06) | sistema externo | [CVWD-C4-001](../c4/c4-001-system-context.md) |
| P-02 | DNS / enrutado geográfico (E-01 / C-01) | contenedor | [CVWD-DASP-001](../../solutions/dasp-001-solucion-webdav.md) |
| P-03 | Región primaria (E-02 a E-08) | contenedor | [CVWD-C4-002](../c4/c4-002-contenedores-webdav.md) |
| P-04 | Región secundaria (E-02 a E-08) | contenedor | CVWD-C4-002 |
| P-05 | Cliente WebDAV (X-01) | sistema externo | CVWD-C4-001 |
| P-06 | Operaciones (P-05 de C4-001) | persona | CVWD-C4-001 |

# Secuencia

```mermaid
sequenceDiagram
  participant P01 as Monitorización
  participant P02 as DNS
  participant P03 as Región primaria
  participant P04 as Región secundaria
  participant P05 as Cliente WebDAV
  participant P06 as Operaciones
  P01->>P03: Comprobación de salud (sin respuesta)
  P01->>P02: Notificar fallo de región primaria
  P02->>P04: Redirigir tráfico
  P05->>P04: Reintento de peticiones en vuelo
  P04-->>P05: Respuesta
  P01->>P06: Alerta "Primaria caída, secundaria activa"
  Note over P03,P04: Recuperación de la primaria tras ~2 h (s05)
  P06->>P02: Failback planificado
  P02->>P03: Redirigir tráfico de vuelta
```

| Paso | Origen | Destino | Mensaje | Sincrónico o asíncrono |
|---|---|---|---|---|
| 1 | P-01 Monitorización | P-03 Primaria | Comprobación de salud | Sincrónico |
| 2 | P-01 Monitorización | P-02 DNS | Notificar fallo | UNKNOWN — decisión abierta: C-02, tiempo de detección |
| 3 | P-02 DNS | P-04 Secundaria | Redirigir tráfico | Asíncrono (propagación DNS) |
| 4 | P-05 Cliente | P-04 Secundaria | Reintento de peticiones en vuelo | Sincrónico |
| 5 | P-01 Monitorización | P-06 Operaciones | Alerta de conmutación | Asíncrono |
| 6 | P-06 Operaciones | P-02 DNS | Failback planificado | Sincrónico, acción humana |
| 7 | P-02 DNS | P-03 Primaria | Redirigir tráfico de vuelta | Asíncrono |

# Casos de error y compensación

- Fallo de la propia secundaria: UNKNOWN — decisión abierta: no definido en las fuentes.
- Retraso de replicación al conmutar: pérdida de datos dentro del RPO. C-02 y riesgo s07 ("retraso de réplica"). UNKNOWN — decisión abierta: cifra de RPO.
- Peticiones en vuelo al conmutar: "se reproducen automáticamente" (s05, paso 4). No hay criterio de idempotencia en las fuentes. Riesgo abierto.
- Consistencia de locks al conmutar: bloqueos activos en la primaria no se conocen en la secundaria. UNKNOWN — decisión abierta: C-11, topología.
- Conflicto de DNS con clientes en caché: UNKNOWN — decisión abierta: decisión de G2.

# Evidencia y procedencia

- Disparador, pasos de conmutación y alerta: s05 UC-4 (FACT).
- Conmutación automática y región secundaria: NFR-3.3 (s02) y región activa-activa (s04) (FACT).
- Failback planificado sin intervención manual: s05 UC-4, pasos 8 y 9 ("sin intervención manual" frente a "acción del administrador", contradicción interna en s05; marcado como INFERENCE).
- Tiempos de conmutación de 60 s: s05 (FACT); no se cruza con RTO de 15 min de s02 (C-02).

# Riesgos, dependencias y preguntas abiertas

- C-02: RTO/RPO. C-04: 99.95 % frente a 99.9 %.
- C-11: topología activo-activo o región de origen.
- Riesgo s07: "fallo de consenso", "retraso de réplica", "fallo de clúster".
- Dependencia: el failback sin intervención manual depende de la decisión de G3 sobre el modelo de bloqueos.
- Dependencia: línea base de requisitos aguas arriba omitida (`x-condition: waived-upstream`).
