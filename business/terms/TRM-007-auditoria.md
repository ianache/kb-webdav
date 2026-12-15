---
type: TRM
id: "TRM-007"
title: "Auditoría"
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
related: []
description: "Registro inmutable de las operaciones sobre documentos. Se conserva 12 años y se consulta por usuario, archivo y fecha."
sources:
- id: src-1
  resource: raw_content/02-REQUIREMENTS.md
  title: Requirements Specification
- id: src-2
  resource: raw_content/05-USE_CASES_SCENARIOS.md
  title: Use Cases & User Scenarios (UC-5)
---
# Auditoría

- **Tipo:** concepto
- **Forma completa:** Desconocida
- **Sinónimos:** registro de auditoría, audit log
- **Definición:** Registro inmutable de las operaciones sobre documentos. Se conserva 12 años y se consulta por usuario, archivo y fecha.
- **Ámbito:** producto
- **Fuentes:**
  - [N2] Requirements Specification — raw_content/02-REQUIREMENTS.md:L73 — consultada 2026-12-13
  - [N2] Use Cases & User Scenarios (UC-5) — raw_content/05-USE_CASES_SCENARIOS.md — consultada 2026-12-13
- **Clasificación:** fact
- **Confianza:** high
- **Responsable:** human:ilver
- **Relacionados:** [Disponibilidad](TRM-008-disponibilidad.md) | —
- **Notas:** Decidido (RCP-001 C-04, human:ilver): 12 años. Fuentes contradictorias: SRC-04 Security (12 años) y SRC-04 Data Retention (10 años). Pendiente confirmar el plazo legal con Compliance.
