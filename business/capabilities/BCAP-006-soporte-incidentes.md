---
type: BCAP
id: "BCAP-006"
title: "Capacidad de negocio — Soporte al cliente y gestión de incidentes"
description: "Capacidad de atender incidencias y consultas de clientes, con herramientas de diagnóstico y base de conocimiento."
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
related: ["BO-004", "BO-006", "STK-008"]
---

# Capacidad de negocio — Soporte al cliente y gestión de incidentes

## Descripción
Atender incidencias y consultas de clientes (SRC-03, L31-32; SRC-01, L8).

## Estado AS-IS
- El coste de soporte del FTP legacy es alto (SRC-01, L8). Sin cifra.
- Herramientas de diagnóstico y base de conocimiento: necesidad declarada (SRC-03, L32).
- El proceso de soporte actual no se describe en las fuentes.

## Actores
- STK-008 (Support Manager). Vínculo explícito en SRC-03, L31-32.

## Objetivos asociados
- BO-004 (fricción de integración). Vínculo explícito en SRC-01, L8.
- BO-006 (retención y NPS). **Vínculo inferido**: el soporte influye en la satisfacción.

## Preguntas abiertas
- BOQ-05 respondida: KPI de soporte en número de tickets. Confirmar el sistema de registro de tickets.

## Reglas asociadas
- BR-008 (cuarentena de archivos con checksum incorrecto; owner Support Manager)
