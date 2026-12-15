# Validación G3 v2 — historias y épicas (2026-12-14)

Propuesta de G3 tras las decisiones de US-001 a US-014 y la revalidación de business-knowledge (G0 a G6 aprobados).

## Comprobaciones
- `validate_us_body.py`: 14 US, 0 errores (75 avisos, revisados en la sesión).
- `us_ids.py check`: 14 US y 4 épicas, 0 errores, 0 avisos.
- Preguntas abiertas de US-001 a US-014: todas resueltas, salvo las que pasan a decisión de producto (ver pendientes).
- RCP-001 0.7.0 aprobado en G1; business-knowledge aprobado en G0 a G6.

## Pendientes
- ADR-003, ADR-004 y ADR-005 en borrador: las historias los citan como referencia. Sin aprobación de los ADR, la promoción de historias que los citan puede bloquearse.
- Riesgo heredado de T01 sobre T02 (`at_risk`): no aceptado todavía. La aceptación fue denegada por el clasificador de la sesión; queda pendiente de tu confirmación explícita.
- Lista de categorías PII del CISO (BR-011): riesgo aceptado en business-knowledge G4.

## Resultado técnico
CONDITIONAL. Requiere decisión humana sobre los ADR en borrador y el riesgo de T02. No es una aprobación.
