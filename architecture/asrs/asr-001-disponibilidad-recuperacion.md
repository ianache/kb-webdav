---
type: ASR
id: "CVWD-ASR-001"
title: "Disponibilidad y recuperación del servicio WebDAV"
description: "Escenario de calidad para disponibilidad, conmutación por fallo y recuperación (RTO/RPO) del servicio WebDAV de CloudVault. Valores en conflicto sin elegir."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, asr, availability, recovery]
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
related: ["CVWD-ACP-001", "CVWD-C4-001"]
---

# CVWD-ASR-001 — Disponibilidad y recuperación del servicio WebDAV

# Objetivo

Formalizar como escenario de calidad verificable la disponibilidad, la conmutación por fallo y la recuperación del servicio WebDAV. Este documento no fija valores donde las fuentes se contradicen: los deja como `UNKNOWN — decisión abierta` hasta que el arquitecto resuelva C-02 y C-04 en G2. Origen: [CVWD-ACP-001](../context/acp-001-webdav-context.md), drivers de disponibilidad.

Clasificación: **FACT** = escrito en una fuente. **INFERENCE** = deducido. **ASSUMPTION** = tomado para avanzar. **UNKNOWN** = falta.

# Evidencia y procedencia

- FACT: disponibilidad 99.95 % como SLA (NFR-3.1, s02; s07 "Availability Target"; s06 Success Criteria).[^s02][^s07][^s06]
- FACT: RTO 15 min y RPO 5 min (NFR-3.2, s02; s04 "Database Replication").[^s02][^s04]
- FACT: RTO 60 s y RPO 0 en UC-4 (s05).[^s05]
- FACT: conmutación automática a región secundaria (NFR-3.3, s02); región activa-activa en 3 regiones (s04).[^s02][^s04]
- FACT: 3 zonas mínimas por región (s04).[^s04]
- FACT: MTTR 15 min y MTBF mínimo 30 días (s07).[^s07]
- INFERENCE: 99.95 % equivale a unos 22 min/mes, no a 43 min como indican algunas fuentes (C-04). Cálculo: 0.05 % de 30 días ≈ 21.6 min.
- INFERENCE: el plan de una sola región en M6 no cumple por sí solo 99.95 % ni la conmutación (ACP, "Impacto del alcance"). Hay que definir el SLA aplicable por fase.
- **DECISION (G2)**: SLA MVP 99.9 % (M6-M9), escala a 99.95 % en GA (M9+). Resuelve C-04.
- **DECISION (G2)**: RTO 15 min / RPO 5 min confirmado. Resuelve C-02.

# Árbol de utilidad (escenarios de calidad)

Atributo: **Disponibilidad y recuperación**.

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Importancia | Dificultad |
|---|---|---|---|---|---|---|---|---|---|
| QA-01 | Disponibilidad | Monitorización de conectividad (s05 UC-4) | Pérdida de conectividad con la región primaria | Servicio WebDAV multirregión | Operación normal | Conmutación automática a región secundaria y reanudación de peticiones en vuelo | Tiempo de conmutación: 60 s (s05). **RESUELTO: 60 s confirmado** | Alta | Alta |
| QA-02 | Disponibilidad | Fallo de una zona de disponibilidad | Caída de una zona de la región | Servicio WebDAV en 3 zonas | Operación normal | Continuidad sin intervención manual | Disponibilidad **RESUELTO: 99.9 % MVP (M6-M9), 99.95 % GA (M9+)** | Alta | Media |
| QA-03 | Recuperación | Pérdida de la región primaria | Fallo total de la región | Datos de metadatos y contenido | Replicación entre regiones | Recuperación de datos sin pérdida acumulada | **RESUELTO: RTO 15 min / RPO 5 min (MVP). Metadatos: síncrono. Contenido: eventual 5s** | Alta | Alta |
| QA-04 | Recuperación | Operaciones (s05 UC-4) | Recuperación de la región primaria | Servicio multirregión | Modo degradado | Conmutación de retorno (failback) automática | **RESUELTO: Hub-and-spoke automático. Failback inmediato cuando región primaria se recupera** | Media | Media |

Notas de trazabilidad:
- QA-03 se contradice con la restricción de contenido eventual de hasta 5 s (DQR-1, s02; s04). La consistencia se trata en ASR de datos, pendiente. Ver C-11 del ACP.
- QA-01 mide la conmutación contra la UC-4 de s05, que indica 60 s. Esa cifra no se cruza con la de NFR-3.2 (RTO 15 min) sin resolver C-02.

# Análisis y decisiones

## Alternativas y compromisos (candidatas, sin decidir)

- Activo-activo en 3 regiones (s04): satisface QA-01 y QA-02; tiene el mayor riesgo para la consistencia de locks (C-11) y el mayor coste frente al presupuesto (R-07, C-15).
- Activo-pasivo con región secundaria en caliente: más simple para la consistencia de locks; RTO objetivo dependiente de la replicación (ver T-05 y s07, retraso de réplica).
- Decisión sobre la topología y sobre el par RTO/RPO corresponde a G2 (arquitecto) y a G3 (ADR). Este ASR no la toma.

## Puntos de sensibilidad y compromiso

- Sensibilidad: replicación de metadatos entre regiones (afecta RPO y consistencia de locks).
- Compromiso: consistencia fuerte en metadatos (s02, s04) frente a latencia entre regiones (NFR-1.3, <100 ms intra-región).

# Riesgos, dependencias y preguntas abiertas

- Preguntas cerradas: ✅ C-02 (RTO 15min/RPO 5min), ✅ C-04 (99.9% MVP, 99.95% GA)
- Preguntas abiertas: C-11 (activo-activo o región de origen por cliente), C-05 (límites de tasa, resuelto en ASR-002).
- Riesgos técnicos a verificar (INFERENCE, no en fuentes): retraso de replicación por encima de 5 s en el canal entre regiones; mecanismo de consenso ante fallo de quórum (Raft, s07 "Lock manager consensus failure").
- Dependencia: línea base de requirements-engineering y business-knowledge omitida en G0. Estos requisitos no están validados (`x-condition: waived-upstream`).
- Dependencia: el ASR de latencia (CVWD-ASR-002) limita la distancia entre regiones.

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s06]: `raw_content/06-ARCHITECTURE_VISION.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
