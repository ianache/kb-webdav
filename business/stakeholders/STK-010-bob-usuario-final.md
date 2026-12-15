---
type: STK
id: "STK-010"
title: "Parte interesada — Bob (usuario final)"
description: "Persona de conocimiento no técnica que accede a documentos desde cualquier dispositivo y colabora con su equipo."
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
related: ["BO-004", "BCAP-001"]
---

# Parte interesada — Bob (usuario final)

## Rol y responsabilidad
Trabajador del conocimiento en una empresa de mediano tamaño. Accede y colabora en documentos (SRC-03, L43-45).

## Interés e influencia
- Objetivo: acceder a documentos desde cualquier dispositivo y colaborar con su equipo (SRC-03, L45).
- Dolores: curva de aprendizaje, acceso sin conexión y sincronización lenta (SRC-03, L46).
- Métrica: sensación de integración nativa con el sistema de archivos (SRC-03, L48).
- Influencia: usuario final sin poder de decisión. Su adopción condiciona el éxito de BO-004.

## Relaciones
- BO-004 (sustitución del FTP). Vínculo explícito en SRC-03, L48.
- BCAP-001 (distribución de documentos). Vínculo explícito en SRC-05, UC-2.

## Preguntas abiertas
- BOQ-08 respondida: el modo offline entra en fase 1. Confirmar el criterio de resolución de conflictos (V-10 del RCP).
