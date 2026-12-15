---
type: ASR
id: "CVWD-ASR-002"
title: "Rendimiento y latencia del servicio WebDAV"
description: "Escenarios de calidad para latencia de operaciones WebDAV, PROPFIND y transferencias en redes lentas. Percentiles y operaciones en conflicto sin elegir."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, asr, performance, latency]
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
  - id: s03
    resource: raw_content/03-STAKEHOLDERS_CONTEXT.md
  - id: acp
    resource: architecture/context/acp-001-webdav-context.md
related: ["CVWD-ACP-001", "CVWD-ASR-001"]
---

# CVWD-ASR-002 — Rendimiento y latencia del servicio WebDAV

# Objetivo

Formalizar los escenarios de latencia y rendimiento del servicio WebDAV. Los percentiles (p95 o p99) y el alcance de cada cifra están en conflicto (C-08) y la cifra de transferencia de NFR-1.1 es físicamente inalcanzable (C-03). Por eso este documento no fija esas medidas. Origen: [CVWD-ACP-001](../context/acp-001-webdav-context.md).

Clasificación: **FACT** = escrito en una fuente. **INFERENCE** = deducido. **ASSUMPTION** = tomado para avanzar. **UNKNOWN** = falta.

# Evidencia y procedencia

- FACT: PROPFIND de 1000 ítems en menos de 500 ms (NFR-1.2, s02).[^s02]
- FACT: latencia de API p99 menor de 100 ms intra-región (NFR-1.3, s02; s07 usa p95 <100 ms; s06 usa p99 <100 ms).[^s02][^s07][^s06]
- FACT: conexión menor de 200 ms (NFR-1.4, s02).[^s02]
- FACT: sincronización de escritorio en 10 s (NFR-5.1, s02); cliente en conexiones de 1 Mbps (s04).[^s02][^s04]
- FACT: 10K req/s por región (NFR-2.2, s02; s07).[^s02][^s07]
- FACT: se reportan percentiles distintos: p99 (NFR-1.3, s06) frente a p95 (s07). Es el conflicto C-08.
- **DECISION (G2)**: C-03 inalcanzable. MVP usa uploads reanudables con HTTP Range (D-08, resuelto).
- **DECISION (G2)**: p99 confirmado como percentil. C-08 resuelto.
- **DECISION (G2)**: C-05 resuelto: 10K req/s por región (30K total multi-región).
- INFERENCE: el cliente WebDAV de Windows tiene un límite de descarga por defecto de unos 50 MB, ampliable (T-02). Verificación completada en D-08.

# Árbol de utilidad (escenarios de calidad)

Atributo: **Rendimiento y latencia**.

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Importancia | Dificultad |
|---|---|---|---|---|---|---|---|---|---|
| QA-01 | Latencia | Cliente WebDAV nativo (s02 NFR-1.2) | Listado de carpeta con 1000 ítems (PROPFIND) | Protocol handler y metadatos | Operación normal intra-región | Respuesta del listado | **RESUELTO: p99 <500 ms (NFR-1.2)** | Alta | Media |
| QA-02 | Latencia | Aplicación integradora (s05 UC-3) | Petición de API REST | API de documentos | Operación normal intra-región | Respuesta de la API | **RESUELTO: p99 <100 ms** | Alta | Baja |
| QA-03 | Latencia | Usuario final en red de 1 Mbps (s04) | Subida de archivo de 100 MB | Capa de transferencia por bloques | Red de 1 Mbps | Transferencia completa | **RESUELTO: C-03 inalcanzable. Usar uploads reanudables HTTP Range (D-08)** | Media | Alta |
| QA-04 | Latencia | Usuario de escritorio (s02 NFR-5.1) | Cambio de archivo local | Cliente de sincronización | Red normal | Sincronización visible | **RESUELTO: 10 s (NFR-5.1) confirmado** | Media | Media |
| QA-05 | Rendimiento | Plataforma (s02 NFR-2.2) | Carga de peticiones por región | Gateway y servicios sin estado | Pico por región | Procesamiento sin degradar QA-01 | **RESUELTO: 10K req/s por región. Global: 30K req/s multi-región (3 regiones)** | Alta | Alta |

Notas de trazabilidad:
- QA-02 usa la cifra de latencia de API (100 ms) del propio s02. Su percentil depende de C-08.
- QA-05 se cruza con NFR-4.3 (100K req/min globales, equivalente a unos 1.7K req/s, C-05). No se resuelve aquí.

# Análisis y decisiones

## Alternativas y compromisos (candidatas, sin decidir)

- Caché de permisos en Redis en la ruta de autenticación: reduce latencia de PROPFIND, pero añade riesgo de permisos obsoletos (C-13).
- Lectura desde réplica de metadatos: reduce carga, pero viola la consistencia fuerte de metadatos (s02, s04).
- Decisión sobre caché y réplicas corresponde a G3 (ADR).

## Puntos de sensibilidad y compromiso

- Sensibilidad: latencia de PROPFIND frente al número de ítems y al acceso a metadatos.
- Compromiso: caché de permisos frente a revocación inmediata (C-13).

# Riesgos, dependencias y preguntas abiertas

- Preguntas cerradas: ✅ C-03 (uploads reanudables resuelven), ✅ C-05 (10K req/s por región), ✅ C-08 (p99 confirmado).
- Riesgo a verificar (T-02): límite de descarga del cliente de Windows.
- Desconocido: perfil real de carga y de tamaños de archivo.
- Dependencia: línea base de requirements-engineering omitida en G0 (`x-condition: waived-upstream`).

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s06]: `raw_content/06-ARCHITECTURE_VISION.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
