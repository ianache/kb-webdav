---
type: BSN
id: "BSN-001"
title: "Escenario de negocio — Edición de un documento con bloqueo"
description: "Recorrido de un usuario que edita un documento compartido: bloqueo, guardado con versión y liberación, con sus excepciones."
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, bsn]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-scenario-modeler
generated:
  by: "biz-scenario-modeler/1.0.0"
  at: "2026-12-14T10:30:00-05:00"
sources:
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios — Edge Case 1"
  - id: "SRC-02"
    resource: "raw_content/02-REQUIREMENTS.md"
    title: "Requirements Specification — FR-3 y FR-4"
related: ["BR-001", "BR-002", "BR-004", "BR-005", "BR-006", "TRM-003", "TRM-004", "TRM-007", "BCAP-001", "BO-004"]
---

# Escenario de negocio — Edición de un documento con bloqueo

## 1. Identificación
- **Actor principal:** STK-010 (Bob, usuario final).
- **Capacidad:** BCAP-001 (distribución de documentos).
- **Objetivo:** BO-004 (sustituir FTP y reducir fricción).
- **Producto:** CLOUDVAULT.

## 2. Propósito y alcance
- **Disparador:** el usuario solicita editar un documento.
- **Inicio:** el documento no tiene bloqueo exclusivo activo.
- **Fin:** el documento queda liberado con una versión nueva, o el bloqueo expira.
- **Incluido:** bloqueo exclusivo, guardado con versión, liberación y excepciones de cola, límite de versiones, revocación y auditoría.
- **Excluido:** edición en navegador de documentos Office, que sigue WOPI (BR-014) y tiene su propio escenario.

## 3. Precondiciones
1. El usuario tiene permiso de escritura sobre el documento (BR-005).
2. El documento existe en un espacio documental (TRM-005).

## 4. Pasos del escenario

| Nº | Actor | Acción o evento | Regla (BR) | Resultado o estado siguiente | Excepción |
|---|---|---|---|---|---|
| 1 | Usuario (STK-010) | Solicita bloqueo exclusivo del documento | BR-001 | Bloqueo ACTIVO_EXCLUSIVO | EXC-01 |
| 2 | Usuario (STK-010) | Edita el documento | BR-005 | Cambios pendientes | EXC-04 |
| 3 | Sistema | Guarda una versión nueva | BR-002 | Versión registrada | EXC-02 |
| 4 | Sistema | Registra la operación de guardado | BR-004 | Registro de auditoría escrito | EXC-03 |
| 5 | Usuario (STK-010) | Libera el bloqueo | BR-001 | Bloqueo liberado | EXC-05 |

## 5. Excepciones y alternativas

- **EXC-01 — Documento con bloqueo exclusivo activo.** Condición: otro usuario tiene el bloqueo exclusivo activo, o un usuario pide un bloqueo compartido mientras hay uno exclusivo activo. Regla: BR-001 (criterio IM-Q2 aprobado: no hay lectura compartida durante un exclusivo). Resultado: el solicitante queda en cola hasta la liberación. Owner: Lead Architect (validación técnica).
- **EXC-02 — Límite de versiones superado.** Condición: el documento ya tiene el máximo de versiones de su fase. Regla: BR-002. Resultado: se elimina la versión más antigua. Owner: Product Manager.
- **EXC-03 — Registro de auditoría no escribible.** Condición: el sistema de auditoría no puede registrar la operación. Regla: BR-004. Resultado: la operación se rechaza y el guardado no se completa. Owner: Lead Architect.
- **EXC-04 — Permiso revocado durante la edición.** Condición: el administrador revoca el permiso de escritura. Regla: BR-006. Resultado: el siguiente guardado recibe 403 en un máximo de 5 minutos. Owner: CISO.
- **EXC-05 — Bloqueo no liberado.** Condición: pasan 24 horas sin liberación. Regla: BR-001. Resultado: el bloqueo expira y el siguiente en cola puede obtenerlo. Owner: Lead Architect.

## 6. Resultado y estados finales

- **Documento liberado con versión nueva:** pasos 1 a 5 sin excepción. Reglas BR-001, BR-002, BR-004 y BR-005.
- **Documento liberado por expiración:** EXC-05. Regla BR-001.
- **Guardado rechazado:** EXC-03 o EXC-04. Reglas BR-004 y BR-006.

## 7. Términos TRM
- TRM-003 Bloqueo (lock).
- TRM-004 Versión.
- TRM-007 Auditoría.
- TRM-005 Espacio documental de cliente.
- Permiso: derecho de lectura, escritura, borrado, compartir o administración sobre un espacio o archivo. Definición aprobada (IM-Q6 de IMD-001); alta en el glosario pendiente.

## 8. Trazabilidad

| Paso | BR | TRM | BCAP | BO |
|---|---|---|---|---|
| 1 | BR-001 | TRM-003 | BCAP-001 | BO-004 |
| 2 | BR-005 | TRM-005 | BCAP-001 | BO-004 |
| 3 | BR-002 | TRM-004 | BCAP-001 | BO-004 |
| 4 | BR-004 | TRM-007 | BCAP-001 | BO-004 |
| 5 | BR-001 | TRM-003 | BCAP-001 | BO-004 |

Huecos: BR-003, BR-007, BR-008, BR-009, BR-010, BR-011 y BR-015 no se usan en este escenario, y lo correcto es que cada una tenga su propio escenario.

## 9. Clasificación de afirmaciones

| Afirmación | Clasificación | Fuente | Confianza |
|---|---|---|---|
| El bloqueo exclusivo impide a otros editar y los deja en cola | Hecho | SRC-05 Edge Case 1 | Alta |
| Los bloqueos expiran a las 24 horas | Hecho | SRC-02 FR-4.3; BR-001 | Alta |
| La cola se atiende en orden FIFO | Inferencia | ASR-004 (architecture-design); no está en las fuentes de negocio | Media |
| Un guardado requiere versión y registro de auditoría | Hecho | SRC-02 FR-3.1 y NFR-4.5 | Alta |
| La revocación se aplica en 5 minutos | Decisión | BR-006 (decisión de ASR-003) | Media |

## 10. Preguntas abiertas

| ID | Pregunta | Estado | Resolución |
|---|---|---|---|
| BSN-Q1 | ¿Los bloqueos compartidos de lectura conviven con un exclusivo? | Resuelta | No: mientras hay un bloqueo exclusivo activo no se concede lectura compartida (criterio IM-Q2 aprobado por human:ilver). Validación técnica pendiente del Lead Architect. |
| BSN-Q2 | ¿Qué versión se elimina al superar el límite de la fase? (BR-002) | Resuelta | La más antigua (BR-002; confirmado en G4). Hay que aclarar la discrepancia de límites entre BR-002 (5 en MVP, 100 desde fase 2) y FR-3.1 (100). |

## 11. Readiness y aprobación
- **Readiness:** CONDITIONAL
- **Motivo:** el escenario cubre el recorrido con reglas aprobadas y sus preguntas están resueltas. Sigue pendiente el alta de PERMISO en CTLG-TRM, que reabre G3.
- **Aprobación humana:** pendiente. Este documento no está aprobado.
