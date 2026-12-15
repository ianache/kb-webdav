---
type: BCAP
id: "BCAP-004"
title: "Capacidad de negocio — Operación y despliegue de infraestructura"
description: "Capacidad de desplegar, operar y monitorizar la infraestructura del servicio, con control de coste."
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, bcap]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-stakeholder-capability-mapper
generated:
  by: "biz-stakeholder-capability-mapper/0.4.0"
  at: "2026-12-13T23:52:00-05:00"
sources:
  - id: "SRC-03"
    resource: "raw_content/03-STAKEHOLDERS_CONTEXT.md"
    title: "Stakeholders & Business Context"
  - id: "SRC-04"
    resource: "raw_content/04-ARCHITECTURAL_CONSTRAINTS.md"
    title: "Architectural Constraints & Decisions"
related: ["BO-001", "STK-002", "STK-005", "STK-006", "STK-007"]
---

# Capacidad de negocio — Operación y despliegue de infraestructura

## Descripción
Desplegar, operar y monitorizar el servicio con control de costes (SRC-03, L28-29; SRC-04, L33).

## Estado AS-IS
- El proceso actual de operación de infraestructura no se describe en las fuentes.
- Estado objetivo declarado: despliegue con Kubernetes e infraestructura como código (SRC-03, L29; SRC-07, L139).

## Actores
- STK-007 (DevOps Lead). Vínculo explícito en SRC-03, L28.
- STK-005 (Lead Architect). **Vínculo inferido**.
- STK-006 (Engineering Lead). **Vínculo inferido**.
- STK-002 (CFO, control de costes). **Vínculo inferido** (SRC-03, L10-11).

## Objetivos asociados
- BO-001 (reducción de costes). **Vínculo inferido**: la operación determina el coste de infraestructura.

## Preguntas abiertas
- Medición del coste actual del legado: respondida (BOQ-01). Se mide tras el lanzamiento.
