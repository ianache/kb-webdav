---
type: TRM
id: "TRM-014"
title: "Edición en línea (WOPI)"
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
related: ["TRM-001"]
description: "Edición de documentos de Office en el navegador. Es el mecanismo elegido para este fin (BOQ-10), junto a WebDAV para el escritorio."
sources:
- id: src-1
  resource: raw_content/01-PROBLEM_STATEMENT.md
  title: Problem Statement
- id: src-2
  resource: .iap_kbm/business-knowledge/runs/RUN-001/evidence/T03/decisiones-contradicciones-G3.md
  title: Microsoft Learn — MS-WOPI 1.3 Overview (snippet)
---
# Edición en línea (WOPI)

- **Tipo:** sigla
- **Forma completa:** Web Application Open Platform Interface [definición de referencia; no está en las fuentes]
- **Sinónimos:** edición Office en línea
- **Definición:** Edición de documentos de Office en el navegador. Es el mecanismo elegido para este fin (BOQ-10), junto a WebDAV para el escritorio.
- **Definición de referencia:** WOPI es un protocolo REST de Microsoft que permite a aplicaciones trabajar con archivos alojados en un servidor remoto; el cliente (Microsoft 365 para la web) edita los archivos a través del host (no incluido en las fuentes).
- **Ámbito:** producto
- **Fuentes:**
  - [N2] Problem Statement — raw_content/01-PROBLEM_STATEMENT.md:L41 — consultada 2026-12-13
  - [N1] Microsoft Learn — MS-WOPI 1.3 Overview (snippet) — .iap_kbm/business-knowledge/runs/RUN-001/evidence/T03/decisiones-contradicciones-G3.md — consultada 2026-12-13
  - [N2] Decisión humana BOQ-10 (§10) — .iap_kbm/business-knowledge/runs/RUN-001/evidence/T03/decisiones-contradicciones-G3.md — consultada 2026-12-13
- **Clasificación:** decision
- **Confianza:** medium
- **Responsable:** human:ilver
- **Relacionados:** [WebDAV](TRM-001-webdav.md) | —
- **Notas:** WOPI es un componente adicional a WebDAV no descrito en las fuentes. Su alcance técnico corresponde a architecture-design.
