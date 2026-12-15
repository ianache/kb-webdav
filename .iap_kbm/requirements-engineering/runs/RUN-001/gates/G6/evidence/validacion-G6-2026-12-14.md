# G6 — propuesta READY con riesgos aceptados heredados (2026-12-14)

Resultado de T05 (af-requirements-pack-publisher): paquete DSP-001 (`requirements/scope-packs/DSP-001-webdav-mvp.md`, versión 0.1.0, `scope_state: DRAFT`), matriz de trazabilidad y gate-report en `tasks/T05/evidence/`.

## Comprobaciones
- `scripts/us_ids.py check --workspace <raíz>`: 14 US y 4 épicas revisadas, 0 errores, 0 avisos.
- `scripts/us_body.py --workspace <raíz>`: 14 US revisadas, 0 errores, 75 avisos. Los avisos son referencias a documentos que viven fuera de este workspace (business-knowledge, ADR-004, ADR-003/005 en borrador) y términos sin definir en criterios («completo», «completa», «válido»).
- `scripts/validate_okf.py`: RCP-001, 14 US, 4 épicas y DSP-001 OK (perfil documental; sin aprobación humana).
- `scripts/validate_pathmap.py --type DSP` y `--type US`: rutas y tipo conformes.
- Dependencias entre historias: aciclicas.
- Cada historia pertenece a una sola épica en `related`.

Nota: `validate_us_body.py`, citado en el handoff, no existe en esta versión del plugin; se usó `us_body.py`.

## Riesgos aceptados heredados (no reabiertos; aceptados por human:ilver)
- G1: C-05 resuelta en RCP 0.3.0; ADR-003 a ADR-005 en borrador (G3).
- G3: ADR-003, ADR-004 y ADR-005 en borrador; riesgo de T02.
- G4: casos negativos insuficientes en US-004, US-007, US-008, US-010, US-011 y US-013.
- G5: lista de categorías PII del CISO (BR-011) sin definir.
- business-knowledge: BR-007 (cuota 50 GB) y BR-019 (límite de tasa) pendientes de nueva aprobación de su documento; cifra de BR-019 pendiente.

## Abiertos que no bloquean READY (registrados en DSP-001)
- DSP-Q1: prioridad de cada historia no definida en las fuentes.
- DSP-Q2: no hay validación de PO registrada.
- DSP-Q7: accesibilidad e idioma (V-12) sin decidir.
- DSP-Q8: EPC-001, EPC-003 y EPC-004 en `draft` (EPC-002 en `stable`); la handoff G3 los daba por estables.

## Resultado técnico
READY con riesgos heredados ya aceptados. No es una aprobación de G6: la aprobación la registra una persona con `approve-gate --actor human:<id>`.
