---
type: C4
id: "CVWD-C4-002"
title: "C4 nivel 2 — Contenedores del servicio WebDAV"
description: "Contenedores lógicos del servicio WebDAV To-Be propuesto, con sus relaciones y trazabilidad a los componentes C-01 a C-10 del DASP. Sin decisiones de tecnología."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, c4, containers]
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
  - id: s06
    resource: raw_content/06-ARCHITECTURE_VISION.md
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
  - id: c4-001
    resource: architecture/views/c4/c4-001-system-context.md
  - id: dasp
    resource: architecture/solutions/dasp-001-solucion-webdav.md
related: ["CVWD-C4-001", "CVWD-DASP-001"]
---

# CVWD-C4-002 — Contenedores del servicio WebDAV

# Objetivo

Mostrar los contenedores lógicos dentro del sistema S-01 de [CVWD-C4-001](./c4-001-system-context.md), con sus relaciones, para que G2 pueda revisar la cobertura de cada ASR en [CVWD-DASP-001](../../solutions/dasp-001-solucion-webdav.md). Audiencia: arquitectura y líderes de ingeniería.

# Nivel y alcance

Nivel: contenedores
Alcance: interior de S-01 (Servicio WebDAV). Los sistemas externos X-01 a X-09 se citan solo por su ID de C4-001.

# Elementos

| ID | Nombre | Tipo (persona, sistema, contenedor, componente, sistema externo) | Responsabilidad | Tecnología | Fuente |
|---|---|---|---|---|---|
| E-01 | Gateway y control de tasas (C-01) | contenedor | TLS, enrutado, límites de tasa | Istio/Envoy (s04); CDN UNKNOWN — decisión abierta: G2 | s04, s06 |
| E-02 | Manejador WebDAV (C-02) | contenedor | Métodos WebDAV, cabecera Depth | Go (s04, R-01) | s02, s06 |
| E-03 | Autenticación y autorización (C-03) | contenedor | Autenticación, ACL, tokens, MFA | UNKNOWN — decisión abierta: G3 | s02, s06 |
| E-04 | Gestor de bloqueos (C-04) | contenedor | Bloqueos y cola justa | UNKNOWN — decisión abierta: G3, consenso Raft propuesto en s06 | s02, s06 |
| E-05 | Servicio de metadatos (C-05) | contenedor | Metadatos y listados | UNKNOWN — decisión abierta: G3, PostgreSQL y Redis propuestos en s06 | s02, s06 |
| E-06 | Capa de almacenamiento (C-06) | contenedor | Adaptadores de almacenamiento | Go (s06) | s02, s04, s06 |
| E-07 | Servicio de versiones (C-07) | contenedor | Versiones, diff, retención | UNKNOWN — decisión abierta: G3 | s02, s06 |
| E-08 | Servicio de auditoría (C-08) | contenedor | Captura y archivo inmutable | UNKNOWN — decisión abierta: G3, mensajería propuesta en s06 | s02, s05, s06 |
| E-09 | Búsqueda e indexación (C-09) | contenedor | Índice de texto y metadatos | UNKNOWN — decisión abierta: G3, motor propuesto en s06 | s02, s06 |
| E-10 | Notificaciones y webhooks (C-10) | contenedor | Notificaciones y reintentos | UNKNOWN — decisión abierta: G3 | s02, s06, s07 |

Los sistemas externos X-01 a X-09 de [CVWD-C4-001](./c4-001-system-context.md) se mantienen sin cambio.

# Relaciones

| Desde | Hacia | Descripción | Protocolo o mecanismo | Fuente |
|---|---|---|---|---|
| E-01 | E-02 | Reenvía peticiones WebDAV | HTTP/1.1, HTTP/2 | s02 FR-1.1, s06 |
| E-02 | E-03 | Valida identidad y permisos | UNKNOWN — decisión abierta: G3 | s06 |
| E-02 | E-04 | Adquiere y libera bloqueos | UNKNOWN — decisión abierta: G3 | s02 FR-4, s06 |
| E-02 | E-05 | Lee y escribe metadatos | UNKNOWN — decisión abierta: G3 | s06 |
| E-02 | E-06 | Lee y escribe contenido | SDK o HTTP | s07 |
| E-05 | E-07 | Registra versiones | UNKNOWN — decisión abierta: G3 | s06 |
| E-06 | E-07 | Confirma escritura de bloques | UNKNOWN — decisión abierta: G3 | s06 |
| E-02 | E-08 | Emite eventos de auditoría | Mensajería | s06, s07 |
| E-07 | E-09 | Actualiza índice | UNKNOWN — decisión abierta: G3 | s06 |
| E-07 | E-10 | Publica cambios | Mensajería | s06, s07 |

# Diagrama

```mermaid
flowchart LR
  E01["E-01 Gateway"] --> E02["E-02 Manejador WebDAV"]
  E02 --> E03["E-03 Autenticación"]
  E02 --> E04["E-04 Bloqueos"]
  E02 --> E05["E-05 Metadatos"]
  E02 --> E06["E-06 Almacenamiento"]
  E02 --> E08["E-08 Auditoría"]
  E05 --> E07["E-07 Versiones"]
  E06 --> E07
  E07 --> E09["E-09 Búsqueda"]
  E07 --> E10["E-10 Notificaciones"]
```

# Evidencia y procedencia

- Contenedores y relaciones: visión de `06` (Componentes 1 a 10 y flujos de escritura y lectura) y requisitos de `02`. Los nombres de tecnología vienen de `06` y de `04`; cada uno está marcado como propuesta.
- Ningún contenedor tiene decisión tomada. Las tecnologías entre corchetes UNKNOWN — decisión abierta requieren ADR en G3.
- La relación E-02 → E-06 usa SDK o HTTP según s07. La ruta de NFS no está especificada en las fuentes.

# Riesgos, dependencias y preguntas abiertas

- Dependencia: la vista no está validada con la línea base aguas arriba (`x-condition: waived-upstream`).
- Pregunta abierta: qué sistema es responsable de los backends de almacenamiento, si CloudVault o el cliente (ver CVWD-C4-001).
- Pregunta abierta: relación S-01 → X-04 (sistemas heredados) sigue sin definir (C4-001, C-14 del ACP).
- Pregunta abierta: C-09 (cifrado en cliente) afecta a la relación E-06.
- Riesgo a verificar: no se ha comprobado si los contenedores pueden desplegarse de forma independiente.
