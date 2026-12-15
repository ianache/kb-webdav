# G4 — propuesta READY con riesgo aceptado (2026-12-14)

Revalidación de BR-001 a BR-019 (ver `validacion-G4-revalidacion-2026-12-14.md`) con la siguiente excepción.

## Riesgo aceptado
- **BR-011 sin lista de categorías PII definida por el CISO.** human:ilver acepta el riesgo de forma explícita (2026-12-14) y asume que la lista la fija el CISO antes del MVP.
- **Efecto:** BR-011 queda con la regla genérica de TRM-012 y la nota de PHI en fase 2 (BOQ-04). No bloquea G4 por decisión humana, no por cumplimiento.

## Cambios revisados
- BR-007: cuota por defecto de 50 GB por cliente (V-03).
- BR-019: rechazo con 429 Too Many Requests y Retry-After (PR-03).
- BR-003: conservación permanente sin borrado (CNF-04).
- BR-005: fuente movida a `related` en TRM-018 (resuelve la circularidad G3/G4).

## Comprobaciones
- BR-001 a BR-019 con estado coherente con los documentos de TRM e IMD.
- Ninguna BR depende de una fuente `draft`.

## Resultado técnico
READY con riesgo aceptado por human:ilver. No es una aprobación de G4.
