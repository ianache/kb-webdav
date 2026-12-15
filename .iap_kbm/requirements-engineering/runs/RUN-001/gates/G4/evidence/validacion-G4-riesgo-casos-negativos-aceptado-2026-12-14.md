# G4 — propuesta READY con riesgo aceptado (2026-12-14)

Revisión de criterios (ver `tasks/T03/evidence/revision-criterios-aceptacion-2026-12-14.md`) con la siguiente excepción.

## Riesgo aceptado
- **Casos negativos insuficientes:** US-007 y US-013 no tienen caso negativo; US-004, US-008, US-010 y US-011 tienen solo uno. human:ilver acepta el riesgo (2026-12-14) y asume que se completarán antes de la implementación.

## Comprobaciones
- Los 14 historias usan Given/When/Then correctamente, con 3 o 4 criterios cada una.
- Criterios verificables y sin términos ambiguos sin definir (validate_us_body.py: 0 errores).
- Riesgos heredados aceptados por human:ilver: ADR-003, ADR-004 y ADR-005 en borrador (G3); T02 (G1); BR-011 (business-knowledge G4).

## Resultado técnico
READY con riesgo aceptado por human:ilver. No es una aprobación de G4.
