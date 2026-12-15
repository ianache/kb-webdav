# Handoff para retomar en sesión nueva — T04 y G5 (2026-12-14)

## Dónde estamos
- requirements-engineering RUN-001: G0 a G4 APROBADOS. T01, T02 y T03 DONE. T04 PENDING. G5 y G6 PENDING.
- business-knowledge RUN-001: G0 a G6 APROBADOS. Sin riesgos `at_risk`.

## Qué hacer
1. Ejecutar T04 (impacto funcional, skill af-functional-impact-mapper): `start`, `review --evidence`, `complete --evidence` con `workflow.py` de requirements-engineering 0.11.0.
2. Proponer G5 con `propose-gate` (READY o CONDITIONAL, con evidencia en `gates/G5/evidence/`).
3. Solo tras propuesta: `approve-gate --actor human:ilver` si lo decides.

## Riesgos aceptados que siguen vigentes (no reabrir sin motivo)
- G2 requirements: riesgo heredado de G1 (human:ilver).
- T02 requirements: riesgo heredado de T01 (human:ilver).
- G3 requirements: ADR-003, ADR-004 y ADR-005 en borrador (human:ilver).
- G4 requirements: casos negativos insuficientes en US-007, US-013, US-004, US-008, US-010 y US-011 (human:ilver). Completar antes de implementar.
- business-knowledge G4: BR-011 sin lista PII del CISO (human:ilver).

## Documentos clave
- RCP-001 versión 0.7.0 (requirements/context-packs/RCP-001-webdav-document-management.md), aprobado en G1.
- Historias RCP-001-US-001 a US-014 y épicas RCP-001-EPC-001 a EPC-004 (estado stable tras G3).
- Evidencia de T03: .iap_kbm/requirements-engineering/runs/RUN-001/tasks/T03/evidence/revision-criterios-aceptacion-2026-12-14.md

## Limitaciones conocidas
- workflow.py de architecture-design no arranca en este equipo (falla instalación de iap-kbm-core 0.3.0). ADR-003 a ADR-005 quedan como riesgo aceptado.
- Si `approve-gate` falla por `PermissionError` de bloqueo de archivo, reintentar: el estado puede haberse guardado igualmente.
- Solo se aprueban propuestas READY; CONDITIONAL se convierte en READY con riesgo aceptado explícito.
