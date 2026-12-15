---
type: STK
id: "STK-012"
title: "Parte interesada — Oficial de cumplimiento"
description: "Responsable de demostrar controles de acceso y auditoría ante reguladores y auditorías externas."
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
  - id: "SRC-01"
    resource: "raw_content/01-PROBLEM_STATEMENT.md"
    title: "WebDAV Document Management Service — Problem Statement"
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios"
related: ["BO-003", "BCAP-003"]
---

# Parte interesada — Oficial de cumplimiento

## Rol y responsabilidad
Demuestra controles de acceso y auditoría. Es un tipo de usuario objetivo (SRC-01, L32; SRC-05, UC-5).

## Interés e influencia
- Interés: registros de auditoría detallados y controles de seguridad (SRC-01, L32).
- Necesidad: exportar registros de 90 días y reportes firmados para auditorías HIPAA (SRC-05, UC-5, L94-101).
- Influencia: puede bloquear la aprobación del cumplimiento. El nivel no está detallado en las fuentes.

## Relaciones
- BO-003 (cumplimiento). Vínculo explícito en SRC-05, UC-5.
- BCAP-003 (auditoría y cumplimiento). Vínculo explícito en SRC-01, L32.

## Preguntas abiertas
- BOQ-04 respondida: GDPR en fase 1, HIPAA en fase 2. Confirmar qué auditorías de fase 1 requieren este rol.
- Retención de auditoría (CNF-04): 12 o 10 años sin resolver. Confirmar con el oficial.
