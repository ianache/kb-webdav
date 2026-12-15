---
type: BO
id: "BO-003"
title: "Objetivo de negocio — Cumplir requisitos regulatorios y de seguridad (SOC2, HIPAA, GDPR)"
description: "Obtener la certificación SOC2 Tipo II y habilitar la expansión de mercado en sectores regulados (HIPAA, GDPR) con el servicio WebDAV."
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
  - id: "SRC-03"
    resource: "raw_content/03-STAKEHOLDERS_CONTEXT.md"
    title: "Stakeholders & Business Context"
  - id: "SRC-04"
    resource: "raw_content/04-ARCHITECTURAL_CONSTRAINTS.md"
    title: "Architectural Constraints & Decisions"
related: ["BCP-001"]
---

# Objetivo de negocio — Cumplir requisitos regulatorios y de seguridad

## Objetivo y resultado esperado
El CISO tiene el mandato de alcanzar SOC2 en un plazo de 18 meses (SRC-03, L15). El cumplimiento de HIPAA y GDPR es una oportunidad de expansión de mercado (SRC-03, L63). La fuente no indica la fecha de inicio del plazo de 18 meses.

## Indicadores (KPI)
| KPI | Definición | Línea base | Meta | Fuente |
|---|---|---|---|---|
| Certificación SOC2 Tipo II | Estado de la certificación | Sin dato (pregunta abierta) | Obtenida en un plazo de 18 meses desde el mandato (fecha de inicio sin dato (pregunta abierta)) | SRC-03, L15 |
| Expansión a sectores regulados | Habilitación de mercado HIPAA/GDPR | Sin dato (pregunta abierta) | Sin dato (pregunta abierta) (la fuente sitúa la oportunidad en Q3 2024, ver conflicto de fechas en el BCP) | SRC-03, L63 |

## Contexto
Enlace al [BCP](../context-packs/BCP-001-webdav-document-management.md) que lo origina.

## Preguntas abiertas
- BOQ-03 (respondida por human:ilver): el plazo de 18 meses cuenta desde la aprobación de G1.
- BOQ-04 (respondida por human:ilver): en la primera fase entra GDPR. HIPAA queda para la fase 2.
- Los plazos de retención de auditoría difieren (10 o 12 años; SRC-04). Ver BCP, sección de conflictos.
