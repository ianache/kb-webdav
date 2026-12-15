---
type: TRM
id: "TRM-012"
title: "Datos PII y PHI"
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
description: "Datos personales (PII) y de salud (PHI) que exigen manejo estricto. Requieren gestión de claves en HSM y cifrado en reposo."
sources:
- id: src-1
  resource: raw_content/01-PROBLEM_STATEMENT.md
  title: Problem Statement
- id: src-2
  resource: raw_content/04-ARCHITECTURAL_CONSTRAINTS.md
  title: Architectural Constraints
---
# Datos PII y PHI

- **Tipo:** sigla
- **Forma completa:** Personally Identifiable Information / Protected Health Information [SRC-01:L47]
- **Sinónimos:** datos personales, datos de salud
- **Definición:** Datos personales (PII) y de salud (PHI) que exigen manejo estricto. Requieren gestión de claves en HSM y cifrado en reposo.
- **Ámbito:** general
- **Fuentes:**
  - [N2] Problem Statement — raw_content/01-PROBLEM_STATEMENT.md:L47 — consultada 2026-12-13
  - [N2] Architectural Constraints — raw_content/04-ARCHITECTURAL_CONSTRAINTS.md:L25 — consultada 2026-12-13
- **Clasificación:** fact
- **Confianza:** high
- **Responsable:** human:ilver
- **Relacionados:** [Residencia de datos](TRM-011-residencia-datos.md) | —
- **Notas:** Decidido (RCP-001 C-05, human:ilver): en el MVP, cifrado en servidor con claves en HSM (ADR-004 O-1; CLAUDE.md D-09).
