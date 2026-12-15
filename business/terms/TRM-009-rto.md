---
type: TRM
id: "TRM-009"
title: "RTO (tiempo objetivo de recuperación)"
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, glossary]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-glossary-curator
generated:
  by: "biz-glossary-curator/0.4.0"
  at: "2026-12-13T23:49:00-05:00"
related: ["TRM-008", "TRM-010"]
description: "Tiempo máximo para restaurar el servicio tras un fallo. Objetivo vinculante: 15 minutos (BOQ-11)."
sources:
- id: src-1
  resource: raw_content/02-REQUIREMENTS.md
  title: Requirements Specification
- id: src-2
  resource: .iap_kbm/business-knowledge/runs/RUN-001/evidence/T03/decisiones-contradicciones-G3.md
  title: Decisión humana BOQ-11 (§10)
---
# RTO (tiempo objetivo de recuperación)

- **Tipo:** sigla
- **Forma completa:** Recovery Time Objective [SRC-02:L64]
- **Sinónimos:** —
- **Definición:** Tiempo máximo para restaurar el servicio tras un fallo. Objetivo vinculante: 15 minutos (BOQ-11).
- **Ámbito:** producto
- **Fuentes:**
  - [N2] Requirements Specification — raw_content/02-REQUIREMENTS.md:L64 — consultada 2026-12-13
  - [N2] Decisión humana BOQ-11 (§10) — .iap_kbm/business-knowledge/runs/RUN-001/evidence/T03/decisiones-contradicciones-G3.md — consultada 2026-12-13
- **Clasificación:** decision
- **Confianza:** high
- **Responsable:** human:ilver
- **Relacionados:** [Disponibilidad](TRM-008-disponibilidad.md) | [RPO](TRM-010-rpo.md)
- **Notas:** UC-4 de SRC-05 pide 60 s. Se descarta por la decisión BOQ-11.
