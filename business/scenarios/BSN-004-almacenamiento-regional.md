---
type: BSN
id: "BSN-004"
title: "Escenario de negocio — Almacenamiento de datos en la región del cliente"
description: "Un cliente de la UE, de California o de Brasil quiere que sus datos queden en su región."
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
related: ["BR-010", "BCAP-004", "BO-003"]
---

# Escenario de negocio — Almacenamiento de datos en la región del cliente

## 1. Identificación
- **Actor principal:** STK-010 (Bob, usuario final).
- **Capacidad:** BCAP-004.
- **Objetivo:** BO-003.
- **Producto:** CLOUDVAULT.

## 2. Propósito y alcance
- **Disparador:** Un cliente de la UE, de California o de Brasil quiere que sus datos queden en su región.
- **Inicio y fin:** según los pasos de la sección 4.
- **Excluido:** lo que corresponda a otras reglas o escenarios.

## 3. Precondiciones
1. Existe el objeto afectado (documento o espacio) en un espacio documental (TRM-005).

## 4. Pasos del escenario

| Nº | Actor | Acción o evento | Regla (BR) | Resultado o estado siguiente | Excepción |
|---|---|---|---|---|---|
| 1 | Cliente (administrador) | Elige la región de almacenamiento de su espacio | BR-010 | Región asignada | EXC-01 |
| 2 | Sistema | Almacena los datos del cliente en esa región | BR-010 | Datos en región | — |
| 3 | Sistema | Replica los backups con la misma residencia que los datos | BR-010 | Backups en región | EXC-02 |

## 5. Excepciones y alternativas
EXC-01 — Región no disponible. Condición: la región elegida no tiene almacenamiento aprobado. Regla: BR-010. Resultado: el cliente no puede asignarla. Owner: CISO.
EXC-02 — Backups fuera de región. Condición: el backup se guarda en otra región. Regla: BR-010. Resultado: incumplimiento; se rechaza la configuración. Owner: DevOps Lead.

## 6. Resultado y estados finales
- Resultado satisfactorio: pasos 1 a 3 sin excepción. Reglas: BR-010.

## 7. Términos TRM
- TRM-005 Espacio documental de cliente.

## 8. Trazabilidad
Reglas: BR-010. Capacidad: BCAP-004. Objetivo: BO-003.

## 9. Clasificación de afirmaciones
| Afirmación | Clasificación | Fuente | Confianza |
|---|---|---|---|
| El comportamiento descrito es el de la regla BR-010 | Hecho | Regla aprobada o fuente indicada en la regla | Alta |

## 10. Preguntas abiertas
- **BSN-Q1 (BR-010):** lista de regiones concretas para CCPA y LGPD antes de GA. Owner: CISO.

## 11. Readiness y aprobación
- **Readiness:** CONDITIONAL
- **Motivo:** escenario nuevo, sin revisión de negocio todavía.
- **Aprobación humana:** pendiente. Este documento no está aprobado.
