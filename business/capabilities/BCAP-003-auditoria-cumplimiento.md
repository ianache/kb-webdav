---
type: BCAP
id: "BCAP-003"
title: "Capacidad de negocio — Auditoría y cumplimiento normativo"
description: "Capacidad de registrar, demostrar y certificar el control de accesos y las operaciones ante auditorías (SOC2, HIPAA, GDPR)."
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
  - id: "SRC-03"
    resource: "raw_content/03-STAKEHOLDERS_CONTEXT.md"
    title: "Stakeholders & Business Context"
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios"
related: ["BO-003", "STK-003", "STK-012"]
---

# Capacidad de negocio — Auditoría y cumplimiento normativo

## Descripción
Demostrar controles de acceso y registrar operaciones para auditorías (SRC-01, L14; SRC-05, UC-5).

## Estado AS-IS
- Crecen los requisitos de SOC2 e ISO 27001 (SRC-01, L14).
- El proceso de auditoría actual no se describe en las fuentes.
- Mandato del CISO: SOC2 en 18 meses (SRC-03, L15).

## Actores
- STK-003 (CISO). Vínculo explícito en SRC-03, L13-15.
- STK-012 (oficial de cumplimiento). Vínculo explícito en SRC-05, UC-5.

## Objetivos asociados
- BO-003 (cumplimiento). Vínculo explícito en SRC-03, L15.

## Preguntas abiertas
- Retención de auditoría 10 o 12 años (CNF-04). Sin resolver: confirmar con el oficial de cumplimiento.
