---
type: BSN
id: "BSN-003"
title: "Escenario de negocio — Eliminación y recuperación desde la papelera"
description: "Un usuario elimina un documento por error y quiere recuperarlo."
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
related: ["BR-009", "BCAP-001", "BO-004"]
---

# Escenario de negocio — Eliminación y recuperación desde la papelera

## 1. Identificación
- **Actor principal:** STK-010 (Bob, usuario final).
- **Capacidad:** BCAP-001.
- **Objetivo:** BO-004.
- **Producto:** CLOUDVAULT.

## 2. Propósito y alcance
- **Disparador:** Un usuario elimina un documento por error y quiere recuperarlo.
- **Inicio y fin:** según los pasos de la sección 4.
- **Excluido:** lo que corresponda a otras reglas o escenarios.

## 3. Precondiciones
1. Existe el objeto afectado (documento o espacio) en un espacio documental (TRM-005).

## 4. Pasos del escenario

| Nº | Actor | Acción o evento | Regla (BR) | Resultado o estado siguiente | Excepción |
|---|---|---|---|---|---|
| 1 | Usuario (STK-010) | Elimina el documento (requiere permiso de borrado) | BR-005 | Documento en papelera | EXC-01 |
| 2 | Sistema | Conserva el documento en la papelera durante 30 días | BR-009 | Documento recuperable | — |
| 3 | Usuario (STK-010) | Restaura el documento dentro de 30 días | BR-009 | Documento restaurado | EXC-02 |
| 4 | Sistema | Elimina el documento de la papelera tras 30 días | BR-009 | Documento eliminado | — |

## 5. Excepciones y alternativas
EXC-01 — Sin permiso de borrado. Condición: el usuario no tiene permiso de borrado. Regla: BR-005. Resultado: la operación se rechaza. Owner: CISO.
EXC-02 — Restauración fuera de plazo. Condición: han pasado 30 días. Regla: BR-009. Resultado: el documento no se puede restaurar. Owner: Product Manager.

## 6. Resultado y estados finales
- Resultado satisfactorio: pasos 1 a 4 sin excepción. Reglas: BR-005, BR-009.

## 7. Términos TRM
- TRM-005 Espacio documental de cliente.

## 8. Trazabilidad
Reglas: BR-005, BR-009. Capacidad: BCAP-001. Objetivo: BO-004.

## 9. Clasificación de afirmaciones
| Afirmación | Clasificación | Fuente | Confianza |
|---|---|---|---|
| El comportamiento descrito es el de la regla BR-009 | Hecho | Regla aprobada o fuente indicada en la regla | Alta |

## 10. Preguntas abiertas
- **BSN-Q1 (BR-009):** ¿las versiones de un documento van a la papelera o se rigen por el límite de BR-002? Owner: Product Manager.

## 11. Readiness y aprobación
- **Readiness:** CONDITIONAL
- **Motivo:** escenario nuevo, sin revisión de negocio todavía.
- **Aprobación humana:** pendiente. Este documento no está aprobado.
