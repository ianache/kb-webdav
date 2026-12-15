---
type: STK
id: "STK-005"
title: "Parte interesada — Lead Architect"
description: "Responsable de la dirección técnica, la elección de tecnologías, la escalabilidad y el mantenimiento."
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, stk]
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
related: ["BCAP-004"]
---

# Parte interesada — Lead Architect

## Rol y responsabilidad
Dirección técnica y diseño del sistema (SRC-03, L21).

## Interés e influencia
- Interés: elección de tecnologías, escalabilidad y carga de mantenimiento (SRC-03, L22).
- Influencia: responsable del diseño. Las decisiones técnicas corresponden a `architecture-design`.

## Relaciones
- BCAP-004 (operación de infraestructura). **Vínculo inferido**: la elección técnica afecta a la operación.

## Preguntas abiertas
- BOQ-09 respondida: escenario greenfield con integración legada. Confirmar el diseño con el Lead Architect.
- BOQ-10 respondida: WebDAV para escritorio y WOPI para edición en línea. Confirmar el componente WOPI.
