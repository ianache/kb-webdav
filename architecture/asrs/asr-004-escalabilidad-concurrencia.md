---
type: ASR
id: "CVWD-ASR-004"
title: "Escalabilidad, concurrencia y consistencia del servicio WebDAV"
description: "Escenarios de calidad para conexiones concurrentes, volumen de datos, bloqueos y consistencia de metadatos y contenido. Cifras de carga y modelo de escritura en conflicto sin elegir."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, asr, scalability, concurrency, consistency]
product: "CVWD"
pack: architecture-design
skill: architecture-asr-and-solution-designer
generated:
  by: "architecture-asr-and-solution-designer/0.4.0"
  at: "2026-12-13T22:00:00-05:00"
sources:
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
  - id: acp
    resource: architecture/context/acp-001-webdav-context.md
related: ["CVWD-ACP-001", "CVWD-ASR-001", "CVWD-ASR-002"]
---

# CVWD-ASR-004 — Escalabilidad, concurrencia y consistencia del servicio WebDAV

# Objetivo

Formalizar los escenarios de escalabilidad, de bloqueos concurrentes y de consistencia de datos. Las cifras de carga (C-05, C-07) y el modelo de escritura activo-activo (C-11) están en conflicto y no se fijan aquí. Origen: [CVWD-ACP-001](../context/acp-001-webdav-context.md).

Clasificación: **FACT** = escrito en una fuente. **INFERENCE** = deducido. **ASSUMPTION** = tomado para avanzar. **UNKNOWN** = falta.

# Evidencia y procedencia

- FACT: 100K conexiones concurrentes (NFR-2.1, s02; s06 "Success Criteria") frente a 1M usuarios concurrentes (s07, C-07).[^s02][^s06][^s07]
- FACT: 1 exabyte en total (NFR-2.3, s02); 1 000 millones de objetos por espacio de nombres (s04); 1M+ archivos por espacio de nombres de cliente (NFR-2.4, s02) frente a 1 000 millones de archivos por cliente (s07). Es el conflicto C-07.[^s02][^s04][^s07]
- FACT: consistencia fuerte en metadatos y locks; contenido eventual de hasta 5 s (DQR-1, s02; s04; s07).[^s02][^s04][^s07]
- FACT: escalado horizontal con servidores sin estado, 1 a 1000 instancias (s04).[^s04]
- FACT: 3 zonas mínimas por región (s04).[^s04]
- FACT: bloqueo exclusivo con tiempo de expiración de 24 h (FR-4.3, s02); cola de bloqueos (FR-4.4, s02).[^s02]
- **DECISION (G2)**: C-11 resuelto. Hub-and-spoke: región home cliente siempre gana. Conflictos registrados, no perdidos.
- **DECISION (G2)**: C-07 resuelto. MVP: 100K usuarios, 1M archivos. Roadmap: 1M usuarios, 1B archivos (M18+).
- **DECISION (G2)**: C-16 (Talento Go) → Contratación inmediata M-1. 2 seniors + 3 midlevel + consultor 3 meses.
- INFERENCE: Raft quórum con 3 nodos verifica performance de escritura entre regiones. POC requerido M2.

# Árbol de utilidad (escenarios de calidad)

Atributo: **Escalabilidad y consistencia**.

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Importancia | Dificultad |
|---|---|---|---|---|---|---|---|---|---|
| QA-01 | Escalabilidad | Clientes WebDAV (s02 NFR-2.1) | Incremento de conexiones concurrentes | Gateway y servidores WebDAV sin estado | Pico de carga por región | Escalado automático sin degradar QA-02 de CVWD-ASR-002 | **RESUELTO: 100K conexiones MVP. Roadmap: 1M (C-07)** | Alta | Alta |
| QA-02 | Escalabilidad | Plataforma (s04) | Crecimiento de objetos y archivos | Metadatos y almacenamiento | Año 1 a año 3 | Crecimiento sin rediseño | **RESUELTO: 1M archivos MVP. Roadmap: 1B (C-07). DB sharding por tenant** | Media | Alta |
| QA-03 | Concurrencia | Dos usuarios (s05 Edge Case 1) | Bloqueo exclusivo simultáneo sobre el mismo archivo | Gestor de bloqueos | Operación normal | Concesión al primero; el segundo queda en cola | **RESUELTO: 24h expiry (FR-4.3). FIFO queue con etcd locks** | Alta | Alta |
| QA-04 | Consistencia | Escritura de metadatos (s02 DQR-4) | Cambio de permisos o de versión | Metadatos | Multirregión | Lectura posterior coherente | **RESUELTO: Strong consistency en metadatos. Hub-and-spoke: escrituras en AWS primaria (C-11)** | Alta | Alta |
| QA-05 | Consistencia | Replicación de contenido (s02 DQR-1) | Escritura de contenido en una región | Almacenamiento | Multirregión | Propagación a las demás regiones | **RESUELTO: Eventual 5s confirmado. Replicación S3/GCS/Azure eventual** | Alta | Media |
| QA-06 | Consistencia | Dos escrituras simultáneas en regiones distintas (s05 Edge Case 4) | Conflicto de versión | Versionado | Partición de red | Preservar ambas versiones y registrar el conflicto | **RESUELTO: Hub-and-spoke resuelve. Región home cliente siempre gana. Otra copia = conflicting (C-11)** | Alta | Alta |

Notas de trazabilidad:
- QA-03 se apoya en FR-4.4 (cola justa). FR-4.5 (detección de interbloqueos) no tiene escenario propio: queda como hallazgo abierto.
- QA-06 no se puede satisfacer a la vez con "sin conflictos perdidos" y last-writer-wins (C-11). Se debe decidir en G3.

# Análisis y decisiones

## Alternativas y compromisos (candidatas, sin decidir)

- Activo-activo de escritura en 3 regiones con Raft: consistencia fuerte global, pero latencia de escritura entre regiones y coste (R-07, C-15).
- Región de origen por cliente con lectura replicada: escrituras locales rápidas, pero no se cumple el activo-activo de s04 y se mueve el problema a la residencia (C-10).
- Decisión sobre el modelo corresponde a G2 (arquitecto) y a G3 (ADR de consistencia y locks).

## Puntos de sensibilidad y compromiso

- Sensibilidad: latencia de escritura de metadatos cuando hay quórum entre regiones.
- Compromiso: consistencia fuerte global frente a la latencia de escritura (NFR-1.3) y el coste.

# Riesgos, dependencias y preguntas abiertas

- Preguntas cerradas: ✅ C-05 (10K req/s por región), ✅ C-07 (100K MVP, 1M roadmap), ✅ C-11 (hub-and-spoke), ✅ C-16 (contratación M-1).
- Riesgos a verificar (INFERENCE): latencia de quórum entre regiones; fallo de consenso (s07); talento escaso en Go (C-16).
- Dependencia: el modelo de consistencia depende de CVWD-ASR-001 (topología de regiones) y de la decisión de G3.
- Dependencia: línea base de requirements-engineering omitida en G0 (`x-condition: waived-upstream`).

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s03]: `raw_content/03-STAKEHOLDERS_CONTEXT.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s06]: `raw_content/06-ARCHITECTURE_VISION.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
