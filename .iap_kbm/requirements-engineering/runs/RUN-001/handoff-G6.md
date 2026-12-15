# Handoff para G6 — requirements-engineering RUN-001 (2026-12-14)

## Estado
- requirements-engineering: G0 a G5 APROBADOS. T01 a T04 DONE. T05 (publicación de paquete, base de G6) PENDING. G6 PENDING.
- business-knowledge: G0 a G6 APROBADOS, sin riesgos `at_risk`.

## Qué hacer para G6
1. Ejecutar T05 (skill af-requirements-pack-publisher): validación E2E, traceability-matrix, gate-report y handoff.
2. Revisar `us_ids.py check` y `validate_us_body.py` antes de proponer G6 (deben dar 0 errores).
3. Proponer G6 con `propose-gate` y evidencia en `gates/G6/evidence/`.
4. Aprobar solo si el usuario lo decide: `approve-gate --actor human:ilver`. Si la propuesta es CONDITIONAL, registrar el riesgo y proponer READY, como en G4 y G5.

## Riesgos aceptados vigentes (no reabrir sin motivo)
- Requirements G1: riesgo heredado en G2 (human:ilver).
- Requirements T01: riesgo heredado en T02 (human:ilver).
- Requirements G3: ADR-003, ADR-004 y ADR-005 en borrador (human:ilver).
- Requirements G4: casos negativos pendientes en US-004, US-007, US-008, US-010, US-011 y US-013 (human:ilver). Completar antes de implementar.
- Requirements G5: lista PII del CISO (BR-011) y casos negativos (human:ilver).
- Business-knowledge G4: BR-011 sin lista PII del CISO (human:ilver).
- Business-knowledge T07 y G6: riesgo heredado de G5 (human:ilver).

## Documentos clave
- RCP-001 0.7.0 (requirements/context-packs/RCP-001-webdav-document-management.md), aprobado en G1.
- Historias RCP-001-US-001 a US-014 y épicas RCP-001-EPC-001 a EPC-004 (stable tras G3).
- Evidencia de impacto: .iap_kbm/requirements-engineering/runs/RUN-001/tasks/T04/evidence/impacto-funcional-2026-12-14.md.
- Evidencia de criterios: .iap_kbm/requirements-engineering/runs/RUN-001/tasks/T03/evidence/revision-criterios-aceptacion-2026-12-14.md.

## Limitaciones conocidas
- workflow.py de architecture-design no arranca en este equipo (falla instalación de iap-kbm-core 0.3.0). ADR-003 a ADR-005 quedan como riesgo aceptado.
- Si `approve-gate` da `PermissionError` por bloqueo de archivo, reintentar: el estado puede haberse guardado igualmente.
- Solo se aprueban propuestas READY. Un CONDITIONAL se convierte en READY con riesgo aceptado explícito y registrado.
- CLAUDE.md del proyecto mantiene el keepalive contradictorio (sin cambios por decisión humana).
