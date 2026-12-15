---
type: TRM
id: "TRM-008"
title: "Disponibilidad"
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
related: ["TRM-009", "TRM-010"]
description: "Porcentaje del tiempo en que el servicio está operativo. El objetivo vinculante es 99.95 % (BOQ-11)."
sources:
- id: src-1
  resource: raw_content/02-REQUIREMENTS.md
  title: Requirements Specification
- id: src-2
  resource: .iap_kbm/business-knowledge/runs/RUN-001/evidence/T03/decisiones-contradicciones-G3.md
  title: Decisión humana BOQ-11 (§10)
---
# Disponibilidad

- **Tipo:** concepto
- **Forma completa:** Desconocida
- **Sinónimos:** uptime, SLA de disponibilidad
- **Definición:** Porcentaje del tiempo en que el servicio está operativo. El objetivo vinculante es 99.95 % (BOQ-11).
- **Ámbito:** producto
- **Fuentes:**
  - [N2] Requirements Specification — raw_content/02-REQUIREMENTS.md:L63 — consultada 2026-12-13
  - [N2] Decisión humana BOQ-11 (§10) — .iap_kbm/business-knowledge/runs/RUN-001/evidence/T03/decisiones-contradicciones-G3.md — consultada 2026-12-13
- **Clasificación:** decision
- **Confianza:** high
- **Responsable:** human:ilver
- **Relacionados:** [RTO](TRM-009-rto.md) | [RPO](TRM-010-rpo.md)
- **Notas:** 99.95 % equivale a unos 21.6 minutos de caída al mes. La cifra de "43 min/mes" de las fuentes corresponde a 99.9 % (ver C-02 del RCP).
