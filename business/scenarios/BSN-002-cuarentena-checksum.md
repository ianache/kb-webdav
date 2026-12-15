---
type: BSN
id: "BSN-002"
title: "Escenario de negocio — Cuarentena de archivo con checksum incorrecto"
description: "Un usuario recibe un archivo cuyo checksum no coincide tras la transferencia."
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
related: ["BR-008", "BCAP-006", "BO-004"]
---

# Escenario de negocio — Cuarentena de archivo con checksum incorrecto

## 1. Identificación
- **Actor principal:** STK-010 (Bob, usuario final).
- **Capacidad:** BCAP-006.
- **Objetivo:** BO-004.
- **Producto:** CLOUDVAULT.

## 2. Propósito y alcance
- **Disparador:** Un usuario recibe un archivo cuyo checksum no coincide tras la transferencia.
- **Inicio y fin:** según los pasos de la sección 4.
- **Excluido:** lo que corresponda a otras reglas o escenarios.

## 3. Precondiciones
1. Existe el objeto afectado (documento o espacio) en un espacio documental (TRM-005).

## 4. Pasos del escenario

| Nº | Actor | Acción o evento | Regla (BR) | Resultado o estado siguiente | Excepción |
|---|---|---|---|---|---|
| 1 | Sistema | Verifica el checksum al terminar la transferencia | BR-008 | Archivo válido o en cuarentena | EXC-01 |
| 2 | Sistema | Pone el archivo en cuarentena y reintenta la transferencia hasta 3 veces | BR-008 | Reintento | EXC-01 |
| 3 | Usuario (STK-010) | Recibe notificación de corrupción | BR-008 | Usuario informado | — |
| 4 | Soporte (STK-008) | Gestiona el archivo en cuarentena | BR-008 | Archivo resuelto | EXC-02 |

## 5. Excepciones y alternativas
EXC-01 — Reintentos agotados. Condición: tres reintentos sin checksum válido. Regla: BR-008. Resultado: el archivo queda en cuarentena y el usuario puede usar la versión anterior. Owner: Support Manager.
EXC-02 — Cuarentena sin resolver. Condición: el soporte no resuelve el caso. Regla: BR-008. Resultado: el archivo sigue en cuarentena y no se publica como versión válida. Owner: Support Manager.

## 6. Resultado y estados finales
- Resultado satisfactorio: pasos 1 a 4 sin excepción. Reglas: BR-008, BR-004.

## 7. Términos TRM
- TRM-005 Espacio documental de cliente.

## 8. Trazabilidad
Reglas: BR-008, BR-004. Capacidad: BCAP-006. Objetivo: BO-004.

## 9. Clasificación de afirmaciones
| Afirmación | Clasificación | Fuente | Confianza |
|---|---|---|---|
| El comportamiento descrito es el de la regla BR-008 | Hecho | Regla aprobada o fuente indicada en la regla | Alta |

## 10. Preguntas abiertas
- **Pregunta:** no hay abiertas en BR-008.

## 11. Readiness y aprobación
- **Readiness:** CONDITIONAL
- **Motivo:** escenario nuevo, sin revisión de negocio todavía.
- **Aprobación humana:** pendiente. Este documento no está aprobado.
