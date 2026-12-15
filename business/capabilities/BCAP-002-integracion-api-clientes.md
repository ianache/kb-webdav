---
type: BCAP
id: "BCAP-002"
title: "Capacidad de negocio — Integración de clientes por API"
description: "Capacidad de que clientes y terceros integren sus sistemas con los documentos mediante API."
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
  - id: "SRC-01"
    resource: "raw_content/01-PROBLEM_STATEMENT.md"
    title: "WebDAV Document Management Service — Problem Statement"
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios"
related: ["BO-004", "STK-011"]
---

# Capacidad de negocio — Integración de clientes por API

## Descripción
Los clientes integran sus sistemas con los documentos mediante API (SRC-01, L12; SRC-05, UC-3).

## Estado AS-IS
- Las APIs propietarias obligan a implementar clientes a medida para cada cliente (SRC-01, L12).
- El proceso concreto de integración actual no se describe en las fuentes.

## Actores
- STK-011 (integradora API). Vínculo explícito en SRC-05, UC-3.
- STK-008 (soporte de integración). **Vínculo inferido**: la fricción de integración genera coste de soporte (SRC-01, L8).

## Objetivos asociados
- BO-004 (sustitución de APIs propietarias). Vínculo explícito en SRC-01, L12.

## Preguntas abiertas
- Límites de tasa del API: sin cifra vinculante (C-03 del RCP).

## Reglas asociadas
- BR-018 (acceso por token con la misma ACL)
- BR-019 (límite de tasa; cifra pendiente de confirmar)
