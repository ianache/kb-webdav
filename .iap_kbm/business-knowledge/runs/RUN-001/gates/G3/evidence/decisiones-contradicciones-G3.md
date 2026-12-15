# Decisiones humanas para G3 — contradicciones del RCP-001

Fecha: 2026-12-13. Decidido por `human:ilver` (confirmación explícita en la conversación).
Los IDs se citan como `RCP-001 C-NN` porque en `architecture-design` (G0) los mismos IDs significan otra cosa.

| Contradicción | Decisión | Fuentes que la sustentan | Pendiente |
|---|---|---|---|
| RCP-001 C-04 — retención de auditoría | 12 años | SRC-04 Security (12 años); CLAUDE.md D-05 | SRC-04 Data Retention dice 10 años; confirmar el plazo legal con Compliance |
| RCP-001 C-05 — cifrado en cliente frente a búsqueda, diff y compresión | MVP con cifrado en servidor (HSM, CMK por cliente). Cifrado de extremo a extremo como opción futura para datos marcados de cliente, sin búsqueda, diff ni compresión en servidor | ADR-004 O-1; CLAUDE.md D-09 | Ninguno para el MVP |
| RCP-001 C-08 — versiones por archivo | 5 en el MVP (M0–6); 100 desde la fase 2 (M6–12) | SRC-02 FR-3.1; SRC-06 Phase 1 y Phase 2 | Ninguno |
| RCP-001 C-09 — número de backends | Adaptadores para 5 tipos (S3, GCS, Azure Blob, NFS, MinIO); los más de 20 existentes son instancias conectadas por configuración | SRC-01 Constraints; SRC-04 Storage; BOQ-09 | Confirmar con Lead Architect que los 20+ son instancias de esos tipos |
| RCP-001 C-12 — escala de objetos | Mínimo comprometido de 1M de archivos por namespace; techo de diseño de 1.000 millones por namespace | SRC-02 NFR-2.4; SRC-04 Storage | SRC-07 dice 1.000 millones por cliente, no por namespace; corregir en el RCP |

## Términos afectados (business/terms)
TRM-004 (versión), TRM-005 (namespace), TRM-006 (backend), TRM-007 (auditoría), TRM-012 (PII/PHI), TRM-013 (cifrado en cliente).

## Estado de los artefactos fuera de este pack
- `requirements/context-packs/RCP-001`: su tabla de decisiones humanas aún no recoge estas cinco decisiones. Lo debe actualizar `requirements-engineering`.
- ADR-004 y ADR-005 declaran `adr_status: Aceptado`, pero su cuerpo dice "pendiente de aprobación humana en G3". Hay que aclarar su estado.
