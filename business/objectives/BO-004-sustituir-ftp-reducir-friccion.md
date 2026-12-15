---
type: BO
id: "BO-004"
title: "Objetivo de negocio — Sustituir el FTP legacy y reducir la fricción de integración"
description: "Sustituir el acceso FTP y las APIs propietarias por un servicio estándar, reduciendo el coste de soporte y el tiempo de despliegue e integración de clientes."
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, bo]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-context-objectives-analyst
generated:
  by: "biz-context-objectives-analyst/0.4.0"
  at: "2026-12-13T23:30:00-05:00"
sources:
  - id: "SRC-01"
    resource: "raw_content/01-PROBLEM_STATEMENT.md"
    title: "WebDAV Document Management Service — Problem Statement"
  - id: "SRC-03"
    resource: "raw_content/03-STAKEHOLDERS_CONTEXT.md"
    title: "Stakeholders & Business Context"
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios"
related: ["BCP-001"]
---

# Objetivo de negocio — Sustituir el FTP legacy y reducir la fricción de integración

## Objetivo y resultado esperado
Los clientes usan FTP legacy y APIs propietarias. Eso genera fricción de integración y altos costes de soporte (SRC-01, L7-8). El nuevo servicio debe dar acceso estándar desde escritorio y Office, y facilitar la integración por API (SRC-01, L10-25).

## Indicadores (KPI)
| KPI | Definición | Línea base | Meta | Fuente |
|---|---|---|---|---|
| Tiempo de despliegue para administradores empresariales | Tiempo hasta un despliegue auditable | Sin dato (pregunta abierta) | < 2 horas | SRC-03, L41 |
| Tiempo hasta la primera petición API con éxito | Tiempo que tarda un integrador en su primera petición correcta | Sin dato (pregunta abierta) | < 1 hora | SRC-03, L55 |
| Tiempo de montaje de unidad de red en escritorio | Tiempo para montar la unidad de red en Windows o Linux | Sin dato (pregunta abierta) | < 5 minutos | SRC-05, L19 |
| Coste de soporte por cliente | Coste de soporte asociado a acceso e integración | Sin dato (pregunta abierta) | Sin dato (pregunta abierta) (la fuente no cuantifica el coste de soporte actual) | SRC-01, L8 |

## Contexto
Enlace al [BCP](../context-packs/BCP-001-webdav-document-management.md) que lo origina.

## Preguntas abiertas
- BOQ-05 (respondida por human:ilver): el KPI de soporte se expresa en número de tickets de acceso e integración, sin cifra monetaria.
- Los tiempos de despliegue y de integración son métricas de persona (Alice, Carol). Confirmar si son metas del programa o criterios ilustrativos.
