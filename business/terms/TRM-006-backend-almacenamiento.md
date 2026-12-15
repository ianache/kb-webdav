---
type: TRM
id: "TRM-006"
title: "Backend de almacenamiento"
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
description: "Sistema externo que guarda los archivos. Debe soportar S3, GCS, Azure Blob, NFS y MinIO. Los stores legados se tratan como backend (BOQ-09)."
sources:
- id: src-1
  resource: raw_content/02-REQUIREMENTS.md
  title: Requirements Specification
- id: src-2
  resource: raw_content/04-ARCHITECTURAL_CONSTRAINTS.md
  title: Architectural Constraints
---
# Backend de almacenamiento

- **Tipo:** concepto
- **Forma completa:** Desconocida
- **Sinónimos:** almacenamiento subyacente, store
- **Definición:** Sistema externo que guarda los archivos. Debe soportar S3, GCS, Azure Blob, NFS y MinIO. Los stores legados se tratan como backend (BOQ-09).
- **Ámbito:** producto
- **Fuentes:**
  - [N2] Requirements Specification — raw_content/02-REQUIREMENTS.md:L31-35 — consultada 2026-12-13
  - [N2] Architectural Constraints — raw_content/04-ARCHITECTURAL_CONSTRAINTS.md:L14 — consultada 2026-12-13
- **Clasificación:** fact
- **Confianza:** high
- **Responsable:** human:ilver
- **Relacionados:** [Espacio documental de cliente](TRM-005-namespace-cliente.md) | —
- **Notas:** Decidido (RCP-001 C-09, human:ilver): se implementan adaptadores para 5 tipos (S3, GCS, Azure Blob, NFS, MinIO). Los más de 20 backends existentes son instancias conectadas por configuración, no tipos nuevos.
