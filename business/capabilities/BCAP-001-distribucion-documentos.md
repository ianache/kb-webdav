---
type: BCAP
id: "BCAP-001"
title: "Capacidad de negocio — Distribución y acceso a documentos de clientes"
description: "Capacidad de entregar y compartir documentos de clientes empresariales, hoy realizada por FTP legacy."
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
related: ["BO-004", "STK-009", "STK-010"]
---

# Capacidad de negocio — Distribución y acceso a documentos de clientes

## Descripción
Los clientes acceden a sus repositorios documentales y los comparten. Hoy se hace mediante FTP legacy (SRC-01, L7-8).

## Estado AS-IS
- Sin control de versiones ni gestión de accesos concurrentes (SRC-01, L11).
- Sin protocolo estándar multiplataforma (SRC-01, L13).
- Integración deficiente con Microsoft Office, Finder y herramientas Linux (SRC-01, L16).
- Los pasos concretos del proceso no se describen en las fuentes.

## Actores
- STK-009 (administradora empresarial, despliegue y ACL). Vínculo explícito en SRC-05, UC-1.
- STK-010 (usuario final, acceso y colaboración). Vínculo explícito en SRC-05, UC-2.

## Objetivos asociados
- BO-004 (sustitución del FTP). Vínculo explícito en SRC-01, L7-16.

## Preguntas abiertas
- Los pasos de distribución actuales no están documentados en las fuentes. Solicitar al Support Manager un procedimiento AS-IS.
