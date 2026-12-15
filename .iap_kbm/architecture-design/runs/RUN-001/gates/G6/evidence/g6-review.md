# G6 — Handoff de desarrollo (RUN-001)

Evidencia operativa. No implica aprobación. La aprobación la registra solo un humano `human:<id>`.

## Artefacto

| Archivo | ID | Estado | Condición |
|---|---|---|---|
| `architecture/handoffs/adh-001-handoff-desarrollo-webdav.md` | CVWD-ADH-001 | draft | `x-condition: waived-upstream` |

Documentos de la cadena (todos `draft`, `waived-upstream`): ACP-001, C4-001, C4-002, ASR-001 a 004, DASP-001, SEQ-001 y SEQ-002, ADR-001 a 005.

## Omisiones justificadas

- **G4 (conformidad)**: omitido. Greenfield, sin código ni baseline verificable. Justificado en G0.
- **G5 (evolución)**: omitido. Greenfield, sin sistema en operación. Justificado en G0.

## Checklist

- [x] Entregables de G1 a G3 aprobados por el humano (G1 y G2 con excepción CA-04.3; G3 con excepción CA-04.3).
- [x] ADH con decisiones de G3 trazables (ADR-001 a 005) y restricciones de s04.
- [x] Verificaciones previas identificadas y marcadas como bloqueantes: T-01, T-03, T-06, consenso entre regiones, latencia.
- [x] `validate.py` de la skill, `validate_okf` y `validate_pathmap` PASS en el ADH.
- [x] Preguntas abiertas visibles (C-04, C-06, C-09, C-10, C-13; D-02/D-03; relación S-01 → X-04).
- [ ] Verificación real de T-01 a T-06: **no realizada**. Sin ella, la implementación de D-C no puede empezar.
- [ ] Línea base aguas arriba (requirements-engineering y business-knowledge): **omitida**. Los documentos siguen en `draft` con `waived-upstream`.
- [ ] Aprobación humana documentada: pendiente.

## Riesgos que el aprobador debe conocer

- La implementación de la autenticación de clientes nativos (ADR-003) depende de T-01 y T-06, no verificados.
- El failback de SEQ-002 tiene una contradicción interna en s05.
- G6 no admite la excepción `waived-upstream` (según la regla del CLI); la marca solo se aceptó en G1, G2 y G3. Si el CLI rechaza la aprobación por esta causa, la decisión sobre cómo proceder es del arquitecto.
