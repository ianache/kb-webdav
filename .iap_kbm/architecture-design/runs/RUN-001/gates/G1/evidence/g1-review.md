# G1 — Contexto y evidencia (RUN-001)

Evidencia operativa. No implica aprobación.

## Artefactos

| Archivo | Tipo | Estado si se aprueba G1 |
|---|---|---|
| `architecture/context/acp-001-webdav-context.md` | ACP | pasa a `stable` y `x-condition: null` |
| `architecture/views/c4/c4-001-system-context.md` | C4 | sigue en `draft` (los C4 se promueven en G6) |

## Checklist

- Entradas y fuentes identificadas, con hashes en la evidencia de G0: cumple.
- Afirmaciones clasificadas y con procedencia: cumple.
- `validate_okf.py` y `validate_pathmap.py`: PASS en ambos.
- Contradicciones (C-01..C-16), riesgos (T-01..T-06) y desconocidos visibles: cumple.
- Verificación de T-01..T-06: **no realizada**.
- Vista C4 revisada visualmente (render Mermaid): no realizada.

## Decisión requerida

La línea base aguas arriba está omitida (decisión de G0). `approve-gate` promovería el ACP a `stable`, contra CA-04.3 del orchestrator. Aprobar G1 exige autorizar esa excepción. Sin aprobación de G1, T02 no puede iniciar.
