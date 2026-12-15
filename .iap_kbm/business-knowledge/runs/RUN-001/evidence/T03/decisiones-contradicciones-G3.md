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

## Decisiones de negocio previas usadas como fuente (BCP-001 §10)

BCP-001 está en `draft` y no se promovió en G1, así que no puede citarse como fuente `stable`. Las respuestas de `human:ilver` a BOQ-10 y BOQ-11 se registran aquí, con su texto tomado de BCP-001 §10.

| Pregunta | Decisión registrada | Afecta a |
|---|---|---|
| BOQ-10 — mecanismo de edición Office en línea | WebDAV para acceso de escritorio y WOPI para edición en línea de Office | TRM-014 |
| BOQ-11 — disponibilidad y RTO/RPO | 99.95 % de disponibilidad, RTO 15 min y RPO 5 min. Se descarta RTO 60 s y RPO 0. La cifra de 43 min/mes se corrige a unos 21.6 min/mes | TRM-008, TRM-009, TRM-010 |

## Referencia externa N1 (TRM-014, WOPI)

- Microsoft Learn — MS-WOPI 1.3 Overview: https://learn.microsoft.com/en-us/openspecs/office_protocols/ms-wopi/0f0bf842-6353-49ed-91c0-c9d672f21200 — consultada 2026-12-13. Solo se leyó el snippet de búsqueda, no la página completa.

## SLA del MVP (human:ilver, 2026-12-14)

- Disponibilidad MVP: 99.9 %. GA: 99.95 %, según ASR-001 (architecture-design). Esto ajusta BOQ-11 para la fase MVP. RTO 15 min y RPO 5 min se mantienen.
