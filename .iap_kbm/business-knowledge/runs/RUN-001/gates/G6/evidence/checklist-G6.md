# Checklist G6 — RUN-001 (2026-12-14)

Fuente: references/gate-checklist.md de biz-pack-validator-publisher.

| Criterio | Estado | Evidencia |
|---|---|---|
| Fuentes y provenance verificables | Cumple, con reservas | BCP §9 (CNF-01 a CNF-08) conserva fuentes contradictorias; las fuentes se citan por archivo y línea |
| Alcance y exclusiones explícitos | Cumple | BCP §3 (dentro, fuera y por confirmar) |
| Contenido sin invenciones; hechos separados de supuestos | Cumple | BCP §8 (supuestos BAS-01 a BAS-04); IMD-001 y BSN-001 con clasificación FACT/INFERENCE/DECISION |
| IDs y trazabilidad cruzada consistentes | Cumple con huecos | check_pack 0 errores; matriz BCP §12.3; huecos BO-005, BCAP-002, BCAP-006 |
| Contradicciones, preguntas y owners registrados | Cumple | BCP §9 y §12.5; BR con preguntas abiertas y owner |
| OKF v0.2 y STD-OKF-001 aplicados | Cumple con advertencia | validate_okf --publication OK en BCP, IMD, BSN, TRM y CTLG. Las 17 BR siguen marcadas "stable sin evidencia de revisión" por el validador, pendiente de revisión |
| Evidencia del gate registrada | Cumple | evidence/T06/check-pack.json; gates/G3, G4, G5 con sus validaciones |
| Aprobación humana identificada (no autoaprobación) | Pendiente | La aprobación de G6 es de human:ilver; el agente no aprueba |

## Riesgos abiertos que impiden READY
- Objetivo sin capacidad: BO-005 (lanzamiento).
- Capacidades sin reglas: BCAP-002 y BCAP-006.
- BR sin escenario: BR-008, BR-009, BR-010, BR-012, BR-013, BR-014, BR-015.
- IMD-001 §4 desactualizado respecto a TRM-016 a TRM-018 (corregirlo reabre G5).
- Preguntas de BR abiertas: BR-002/FR-3.1 (versiones), BR-007 (cuota por defecto), BR-009, BR-010 y BR-011.
- CNF-01 a CNF-08 sin decisión humana.

Readiness propuesta: CONDITIONAL.
