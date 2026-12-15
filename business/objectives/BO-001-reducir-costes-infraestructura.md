---
type: BO
id: "BO-001"
title: "Objetivo de negocio — Reducir costes de infraestructura frente al sistema legado"
description: "Reducir el coste de infraestructura del servicio WebDAV frente al sistema legado, con coste por GB/mes por debajo de 0.15 USD."
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, bo]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-context-objectives-analyst
generated:
  by: "biz-context-objectives-analyst/0.4.0"
  at: "2026-12-13T23:30:00-05:00"
sources:
  - id: "SRC-03"
    resource: "raw_content/03-STAKEHOLDERS_CONTEXT.md"
    title: "Stakeholders & Business Context"
related: ["BCP-001"]
---

# Objetivo de negocio — Reducir costes de infraestructura frente al sistema legado

## Objetivo y resultado esperado
El CFO busca reducir el coste de infraestructura un 30 % frente al sistema legado. El modelo cloud-native es la vía declarada para reducir el OpEx (SRC-03, L9-11 y L64). Se añade un objetivo de coste unitario de almacenamiento (SRC-03, L107).

## Indicadores (KPI)
| KPI | Definición | Línea base | Meta | Fuente |
|---|---|---|---|---|
| Reducción del coste de infraestructura frente al legado | Variación porcentual del coste de infraestructura respecto al sistema legado | Sin dato (pregunta abierta) (las fuentes no dan el coste del legado) | -30 % | SRC-03, L11 |
| Coste de almacenamiento por GB/mes | Coste medio de almacenamiento por GB y mes | Sin dato (pregunta abierta) | < 0.15 USD | SRC-03, L107 |
| Presupuesto de nube anual | Gasto anual en infraestructura cloud | Sin dato (pregunta abierta) | 500 000 USD/año (presupuesto, no meta de reducción) | SRC-03, L84 |

## Contexto
Enlace al [BCP](../context-packs/BCP-001-webdav-document-management.md) que lo origina.

## Preguntas abiertas
- BOQ-01 (respondida por human:ilver): el coste del legado se mide tras el lanzamiento. La reducción del 30 % queda sin línea base hasta entonces (riesgo aceptado).
- Las fuentes mezclan presupuesto de capital (2.5 M USD en 24 meses) y presupuesto cloud (500 000 USD/año). Confirmar cuál aplica a la meta.
