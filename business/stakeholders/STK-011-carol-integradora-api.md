---
type: STK
id: "STK-011"
title: "Parte interesada — Carol (integradora API)"
description: "Persona de desarrollo externo que integra el servicio por API para automatizar operaciones documentales."
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, stk, persona]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-stakeholder-capability-mapper
generated:
  by: "biz-stakeholder-capability-mapper/0.4.0"
  at: "2026-12-13T23:50:00-05:00"
sources:
  - id: "SRC-03"
    resource: "raw_content/03-STAKEHOLDERS_CONTEXT.md"
    title: "Stakeholders & Business Context"
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios"
related: ["BO-004", "BCAP-002"]
---

# Parte interesada — Carol (integradora API)

## Rol y responsabilidad
Desarrolladora externa que integra el servicio por API (SRC-03, L50-52; SRC-05, UC-3).

## Interés e influencia
- Objetivo: acceso programático a documentos para automatización (SRC-03, L52).
- Dolores: documentación de la API, límites de tasa y depuración (SRC-03, L53).
- Métrica: primera petición correcta en < 1 hora (SRC-03, L55).
- Influencia: prescriptora de la integración. No decide la compra.

## Relaciones
- BO-004 (sustitución de APIs propietarias y fricción de integración). Vínculo explícito en SRC-01, L12 y SRC-03, L55.
- BCAP-002 (integración por API). Vínculo explícito en SRC-05, UC-3.

## Preguntas abiertas
- Límites de tasa: sin cifra vinculante (C-03 del RCP de requirements-engineering). Confirmar con el Lead Architect.
