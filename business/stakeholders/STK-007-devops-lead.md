---
type: STK
id: "STK-007"
title: "Parte interesada — DevOps Lead"
description: "Responsable del despliegue, la infraestructura, la contenerización y la monitorización."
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
  - id: "SRC-04"
    resource: "raw_content/04-ARCHITECTURAL_CONSTRAINTS.md"
    title: "Architectural Constraints & Decisions"
related: ["BCAP-004", "BO-001"]
---

# Parte interesada — DevOps Lead

## Rol y responsabilidad
Despliegue e infraestructura (SRC-03, L28).

## Interés e influencia
- Interés: contenerización, orquestación con Kubernetes y monitorización (SRC-03, L29).
- Restricciones: Prometheus/Grafana obligatorio (SRC-04, L33); despliegue Docker Compose y Helm para on-premise (SRC-04, L41).
- Influencia: responsable de la operación. No hay más detalle en las fuentes.

## Relaciones
- BCAP-004 (operación de infraestructura). Vínculo explícito en SRC-03, L28.
- BO-001 (costes de infraestructura). **Vínculo inferido**.

## Preguntas abiertas
- BOQ-11 respondida: disponibilidad 99.95 %, RTO 15 min, RPO 5 min. Confirmar que la operación puede cumplirlo.
