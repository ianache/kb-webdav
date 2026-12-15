# G3 — propuesta READY con riesgo de ADR aceptado (2026-12-14)

Revalidación de US-001 a US-014 y EPC-001 a EPC-004 (ver `validacion-G3-v3-2026-12-14.md`) con la siguiente excepción.

## Riesgo aceptado
- **ADR-003, ADR-004 y ADR-005 en borrador.** human:ilver acepta el riesgo de que las historias citen decisiones todavía no aprobadas en architecture-design (2026-12-14).
- **Motivo:** el workflow de architecture-design no arranca en este equipo (falla la instalación de iap-kbm-core 0.3.0). La aprobación formal de los ADR queda para cuando ese workflow esté disponible.
- **Efecto:** las historias que citan los ADR se mantienen como referencia. No hay decisiones de arquitectura nuevas en estas historias.

## Comprobaciones
- `validate_us_body.py`: 14 US, 0 errores.
- `us_ids.py check`: 14 US y 4 épicas, 0 errores.
- Preguntas abiertas de US-001 a US-014 resueltas o registradas como decisión.
- RCP-001 0.7.0 aprobado en G1; business-knowledge aprobado en G0 a G6.
- Riesgo de T02 aceptado por human:ilver.
- BR-011 (lista PII del CISO): riesgo aceptado en business-knowledge G4.

## Resultado técnico
READY con riesgo aceptado por human:ilver. No es una aprobación de G3.
