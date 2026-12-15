---
type: BSN
id: "BSN-005"
title: "Escenario de negocio — Edición de un documento Office en el navegador"
description: "Un usuario edita en el navegador un documento Office."
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, bsn]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-scenario-modeler
generated:
  by: "human:ilver"
  at: "2026-12-14T12:00:00-05:00"
sources:
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios"
  - id: "SRC-04"
    resource: "raw_content/04-ARCHITECTURAL_CONSTRAINTS.md"
    title: "Architectural Constraints & Decisions"
related: ["BR-014", "BCAP-001", "BO-004"]
---

# Escenario de negocio — Edición de un documento Office en el navegador

## 1. Identificación
- **Actor principal:** STK-010 (Bob, usuario final).
- **Capacidad:** BCAP-001.
- **Objetivo:** BO-004.
- **Producto:** CLOUDVAULT.

## 2. Propósito y alcance
- **Disparador:** Un usuario edita en el navegador un documento Office.
- **Inicio y fin:** según los pasos de la sección 4.
- **Excluido:** lo que corresponda a otras reglas o escenarios.

## 3. Precondiciones
1. Existe el objeto afectado (documento o espacio) en un espacio documental (TRM-005).

## 4. Pasos del escenario

| Nº | Actor | Acción o evento | Regla (BR) | Resultado o estado siguiente | Excepción |
|---|---|---|---|---|---|
| 1 | Usuario (STK-010) | Abre un .docx para editarlo en el navegador | BR-014 | Sesión WOPI iniciada | EXC-01 |
| 2 | Sistema | Edita el documento mediante WOPI | BR-014 | Cambios guardados | — |
| 3 | Usuario (STK-010) | Accede desde escritorio mediante WebDAV | BR-014 | Acceso de escritorio | — |

## 5. Excepciones y alternativas
EXC-01 — Edición no soportada. Condición: el formato no es compatible con WOPI. Regla: BR-014. Resultado: el usuario descarga el archivo por WebDAV. Owner: Lead Architect.

## 6. Resultado y estados finales
- Resultado satisfactorio: pasos 1 a 3 sin excepción. Reglas: BR-014.

## 7. Términos TRM
- TRM-005 Espacio documental de cliente.

## 8. Trazabilidad
Reglas: BR-014. Capacidad: BCAP-001. Objetivo: BO-004.

## 9. Clasificación de afirmaciones
| Afirmación | Clasificación | Fuente | Confianza |
|---|---|---|---|
| El comportamiento descrito es el de la regla BR-014 | Hecho | Regla aprobada o fuente indicada en la regla | Alta |

## 10. Preguntas abiertas
- **Pregunta:** OneDrive queda fuera salvo decisión contraria (G4, VP de Producto).

## 11. Readiness y aprobación
- **Readiness:** CONDITIONAL
- **Motivo:** escenario nuevo, sin revisión de negocio todavía.
- **Aprobación humana:** pendiente. Este documento no está aprobado.
