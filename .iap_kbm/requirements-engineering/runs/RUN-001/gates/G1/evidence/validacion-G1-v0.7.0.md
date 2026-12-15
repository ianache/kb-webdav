# Validación G1 — RCP-001 v0.7.0 (2026-12-14)

Propuesta de G1 tras reabrir T01 por PHI en fase 2 y las resoluciones de US-011 a US-013.

## Comprobaciones
- `validate_okf.py` sobre el RCP: OK (perfil documental; sin aprobación humana).
- Versión del RCP: 0.7.0; `rcp_version` del registro de evidencia: 0.7.0.
- Decisiones incorporadas: PII según GDPR en el MVP y PHI en fase 2; auditoría de lecturas; Glacier en 24 horas; conservación sin configuración por cliente.
- Contradicciones críticas: resueltas.

## Pendientes no bloqueantes
- ASR-003 trata HIPAA como valor por defecto del MVP, mientras BOQ-04 lo aplaza a la fase 2. Debe resolverse antes de G3.
- CISO debe confirmar la lista de categorías PII.
- IMD-001 y BR-007, BR-019: requieren reapertura y nueva aprobación en business-knowledge (documentos `stable`).
- ADR-003 y ADR-005 siguen en borrador hasta G3.
- CLAUDE.md del proyecto contradice el keepalive de 24 h (no aplicado por decisión humana).
- C-03, C-10, C-12 (alta); C-09, C-11 (media); V-06, V-08, V-12 sin decisión en la KB.

## Resultado técnico
READY. Requiere aprobación humana (`approve-gate`, actor `human:`). No es una aprobación.
