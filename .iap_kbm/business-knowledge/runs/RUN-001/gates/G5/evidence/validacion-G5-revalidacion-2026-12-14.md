# Revalidación G5 — IMD y BSN (2026-12-14)

Propuesta de G5 tras reabrir T05 y T07 con G4 ya aprobado. Los cambios en business/ fueron confirmados como intencionados por human:ilver (2026-12-14).

## Alcance
- IMD-001 en `business/information-model/`.
- BSN-001 a BSN-005 en `business/scenarios/`.

## Cambios revisados
- IMD-001 sección 6, BR-003: "conservación permanente, sin borrado (BR-003, CNF-04)".
- BSN-003 y BR-007: cuota por defecto de 50 GB, coherente con el escenario de cuota.
- BR-019: rechazo con 429 y Retry-After, coherente con los escenarios de límite de tasa.

## Comprobaciones
- IMD-001 valida como OKF.
- Escenarios BSN coherentes con las BR aprobadas en G4.

## Pendientes no bloqueantes
- BR-011: lista de categorías PII del CISO. Riesgo aceptado por human:ilver en G4.
- PHI en fase 2 (BOQ-04) reflejado en la nota de BR-011.

## Resultado técnico
READY. Requiere aprobación humana (`approve-gate`, actor `human:`). No es una aprobación.
