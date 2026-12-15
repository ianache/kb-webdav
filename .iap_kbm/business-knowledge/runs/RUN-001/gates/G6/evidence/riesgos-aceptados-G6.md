# Riesgos aceptados para G6 — RUN-001 (2026-12-14)

Decisión de human:ilver: aceptar como riesgo los huecos del checklist G6 (checklist-G6.md) y proponer G6 como READY con estos riesgos registrados.

## Riesgos aceptados
1. BO-005 (lanzamiento en 12 meses) sin capacidad ni BR asociadas.
2. BCAP-002 (integración API) y BCAP-006 (soporte) sin BR asociadas.
3. BR-008, BR-009, BR-010, BR-012, BR-013, BR-014 y BR-015 sin escenario en IMD-001 ni BSN-001.
4. IMD-001 §4 desactualizado: indica "Sin TRM aún" para CLIENTE, DOCUMENTO y PERMISO, aunque TRM-016 a TRM-018 existen. Se corrige en una revisión posterior de G5.
5. Preguntas de BR abiertas: BR-002 frente a FR-3.1 (límite de versiones), BR-007 (cuota por defecto), BR-009, BR-010 y BR-011.
6. Conflictos CNF-01 a CNF-08 del BCP sin decisión humana.
7. Las 17 BR figuran como "stable" y el validador OKF lo marca como sin evidencia de revisión; la aprobación de G4 es la evidencia de revisión.

## Evidencia de soporte
- check_pack.py: 0 errores, 0 avisos, 64 documentos (evidence/T06/check-pack.json).
- Matriz de trazabilidad y huecos: BCP-001 §12.
- Checklist G6: gates/G6/evidence/checklist-G6.md.
