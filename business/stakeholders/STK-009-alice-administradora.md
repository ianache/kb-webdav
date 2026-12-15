---
type: STK
id: "STK-009"
title: "Parte interesada — Alice (administradora empresarial)"
description: "Persona de administración TI en empresas grandes que necesita despliegue seguro, auditoría y SSO."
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
related: ["BO-004", "BCAP-001", "BCAP-003"]
---

# Parte interesada — Alice (administradora empresarial)

## Rol y responsabilidad
Directora de TI en una empresa de 500 usuarios. Despliega y administra el servicio (SRC-03, L36-38; SRC-05, UC-1).

## Interés e influencia
- Objetivo: desplegar gestión documental segura y centralizada para 500 usuarios (SRC-03, L38).
- Dolores: políticas de seguridad complejas, necesidades de auditoría e integración SSO (SRC-03, L39).
- Métrica: despliegue en < 2 horas y auditoría lista en un día (SRC-03, L41).
- Influencia: decide la adopción dentro de su organización. El nivel no se detalla en las fuentes.

## Relaciones
- BO-004 (sustitución del FTP y fricción de integración). Vínculo explícito por la métrica de despliegue (SRC-03, L41).
- BCAP-001 (distribución de documentos) y BCAP-003 (auditoría). Vínculos explícitos en SRC-05, UC-1.

## Preguntas abiertas
- Confirmar si las métricas de persona son metas del programa o criterios ilustrativos (BAS-03).
