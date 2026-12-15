# Revalidación G4 — BR (2026-12-14)

Propuesta de G4 tras reabrir T04 con G3 ya aprobado. Los cambios en business/ fueron confirmados como intencionados por human:ilver (2026-12-14).

## Alcance
- BR-001 a BR-019 en `business/rules/`.

## Cambios revisados
- BR-007: cuota por defecto de 50 GB por cliente (decisión V-03 de RCP-001).
- BR-019: rechazo con 429 Too Many Requests y cabecera Retry-After (decisión PR-03 de US-014).
- BR-003: conservación permanente sin borrado (CNF-04), ya aplicado en IMD-001.

## Comprobaciones
- BR-005 y BR-019 coherentes con los permisos de TRM-018 (fuente de BR-005 movida a `related`).
- BR-011 sin la lista de categorías PII definida por el CISO.

## Pendientes
- BLOQUEANTE para READY: lista de categorías PII del CISO (BR-011). Sin ella, G4 queda CONDITIONAL.
- PHI en fase 2 (BOQ-04) registrado en BR-011.

## Resultado técnico
CONDITIONAL. Requiere decisión humana explícita sobre BR-011. No es una aprobación.
