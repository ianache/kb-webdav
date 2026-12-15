---
type: BO
id: "BO-005"
title: "Objetivo de negocio — Lanzar el servicio en un plazo competitivo"
description: "Publicar el servicio WebDAV dentro de la presión competitiva de Box y Dropbox, con disponibilidad general en el plazo que fijen las fuentes."
version: "0.1.0"
status: draft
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
  - id: "SRC-03"
    resource: "raw_content/03-STAKEHOLDERS_CONTEXT.md"
    title: "Stakeholders & Business Context"
  - id: "SRC-04"
    resource: "raw_content/04-ARCHITECTURAL_CONSTRAINTS.md"
    title: "Architectural Constraints & Decisions"
related: ["BCP-001"]
---

# Objetivo de negocio — Lanzar el servicio en un plazo competitivo

## Objetivo y resultado esperado
El VP de Producto fija un tiempo de salida al mercado de 12 meses (SRC-03, L7). La presión competitiva de Box y Dropbox exige publicar en 12 meses (SRC-03, L61). La disponibilidad general está fechada en la fuente de arquitectura, con un conflicto de fechas (SRC-04, L71).

## Indicadores (KPI)
| KPI | Definición | Línea base | Meta | Fuente |
|---|---|---|---|---|
| Tiempo de salida al mercado | Meses desde el inicio hasta la disponibilidad general | Por definir (fecha de inicio no indicada) | 12 meses | SRC-03, L7 y L61 |
| Fecha de disponibilidad general (GA) | Fecha de GA | Por definir | Septiembre de 2024 según SRC-04 (fecha vencida; ver conflicto de fechas en el BCP) | SRC-04, L71 |

## Contexto
Enlace al [BCP](../context-packs/BCP-001-webdav-document-management.md) que lo origina.

## Preguntas abiertas
- BOQ-06: ¿Cuál es la fecha de inicio del plazo de 12 meses y cuál es la fecha de GA vigente? Las fuentes dan fechas de 2024 que ya no son alcanzables.
