---
type: BO
id: "BO-002"
title: "Objetivo de negocio — Crecer en el segmento empresarial"
description: "Ampliar la base de clientes empresariales y los ingresos recurrentes con el servicio WebDAV, incluidos los acuerdos pendientes que requieren soporte WebDAV."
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
related: ["BCP-001"]
---

# Objetivo de negocio — Crecer en el segmento empresarial

## Objetivo y resultado esperado
La organización busca ampliar su base de clientes empresariales. El VP de Producto apunta a crecer en ingresos por expansión del tier empresarial (SRC-03, L6-7). Hay tres acuerdos pendientes que requieren soporte WebDAV (SRC-03, L62). Las fuentes indican 50 clientes el primer año y 500 el segundo (SRC-03, L99).

## Indicadores (KPI)
| KPI | Definición | Línea base | Meta | Fuente |
|---|---|---|---|---|
| Clientes del servicio WebDAV | Número de clientes activos del nuevo servicio | Sin dato (pregunta abierta) (SRC-01 cita 50+ clientes empresariales que hoy usan FTP; no es línea base del servicio nuevo) | 50 (año 1); 500 (año 2) | SRC-03, L99; SRC-01, L8 |
| Ingresos recurrentes anuales (ARR) | ARR del servicio | Sin dato (pregunta abierta) | 5 M USD (año 1); 50 M USD (año 2) | SRC-03, L110 |
| Usuarios activos | Usuarios finales del servicio | Sin dato (pregunta abierta) | 50 000 (año 1); 500 000 (año 2) | SRC-03, L101 |
| Acuerdos pendientes con soporte WebDAV | Número de acuerdos que requieren WebDAV | 3 | Sin dato (pregunta abierta) | SRC-03, L62 |

## Contexto
Enlace al [BCP](../context-packs/BCP-001-webdav-document-management.md) que lo origina.

## Preguntas abiertas
- BOQ-02 (respondida por human:ilver): las metas de clientes y ARR son proyecciones no vinculantes. Se tratan como supuesto BAS-01, no como compromiso.
- Confirmar si los 3 acuerdos pendientes son parte de la línea base de clientes del año 1.
