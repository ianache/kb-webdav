# Validación G1 — RCP-001 v0.6.0 (2026-12-14)

Propuesta de G1 tras reabrir T01 por las decisiones de las historias US-002 a US-014.

## Comprobaciones
- `validate_okf.py` sobre `requirements/context-packs/RCP-001-webdav-document-management.md`: OK (perfil documental; sin aprobación humana).
- Versión del RCP: 0.6.0; `rcp_version` del registro de evidencia: 0.6.0.
- Decisiones incorporadas: las de autenticación (US-001, v0.5.0) y las de US-002 a US-014 (permisos por operación, PUT y GET, cuota sin versiones, keepalive, bloqueos compartidos, papelera, auditoría de lecturas, rechazo si no se audita, rotación de claves, 429).
- Contradicciones críticas: resueltas (C-01, C-02, C-04, C-05, C-06, C-13, C-14).
- Historias: 14 US y 4 épicas con 0 errores en `validate_us_body.py` y `us_ids.py check`.

## Pendientes no bloqueantes
- US-012 PR-02 (tiempo de recuperación de Glacier): decisión de producto.
- US-013 PR-01 (lista de datos PII y PHI): decisión del CISO.
- BR-007 (cuota 50 GB), BR-019 (límites y código 429) e IMD-001 sección 6 requieren nueva aprobación porque están en `stable`.
- ADR-005 O-4 contradice la auditoría de lecturas; ADR-003 sigue en borrador hasta G3.
- CLAUDE.md del proyecto contradice el keepalive de 24 h.
- C-03, C-10, C-12 (alta); C-09, C-11 (media); V-06, V-08, V-12 sin decisión en la KB.
- G2 aprobado citando el handoff G6 de business-knowledge.

## Resultado técnico
READY. Requiere aprobación humana (`approve-gate`, actor `human:`). No es una aprobación.
