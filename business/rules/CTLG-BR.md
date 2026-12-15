---
type: CTLG
id: CTLG-BR
title: Catálogo de reglas de negocio — CLOUDVAULT
description: Índice ordenado de las 19 reglas de negocio del producto; cada regla se define en su propio documento BR.
version: 1.0.0
status: draft
owner: human:ilver
classification: internal
tags:
- business
- br
- catalogo
product: CLOUDVAULT
pack: business-knowledge
skill: biz-rules-modeler
generated:
  by: biz-rules-modeler/0.5.0
  at: '2026-12-14T00:49:24-05:00'
sources:
- id: src-1
  resource: BR-001.md
  title: Bloqueo exclusivo para escritura, compartido para lectura
- id: src-2
  resource: BR-002.md
  title: Número máximo de versiones por documento según fase
- id: src-3
  resource: BR-003.md
  title: Conservación permanente de registros de auditoría (archivo a 12 años)
- id: src-4
  resource: BR-004.md
  title: Toda operación sobre documentos genera registro de auditoría
- id: src-5
  resource: BR-005.md
  title: Operaciones sobre archivos requieren permiso en la ACL
- id: src-6
  resource: BR-006.md
  title: Revocación de permiso aplicada a sesiones activas
- id: src-7
  resource: BR-007.md
  title: Rechazo de subidas que superan la cuota de almacenamiento
- id: src-8
  resource: BR-008.md
  title: Cuarentena de archivos con checksum incorrecto
- id: src-9
  resource: BR-009.md
  title: Borrado definitivo tras 30 días en papelera
- id: src-10
  resource: BR-010.md
  title: Datos de clientes sujetos al RGPD permanecen en la UE
- id: src-11
  resource: BR-011.md
  title: Claves de datos PII y PHI gestionadas en HSM
- id: src-12
  resource: BR-012.md
  title: Cifrado en servidor en el MVP, sin cifrado de extremo a extremo
- id: src-13
  resource: BR-013.md
  title: Objetivos de disponibilidad, RTO y RPO
- id: src-14
  resource: BR-014.md
  title: Edición Office en línea mediante WOPI; acceso de escritorio mediante WebDAV
- id: src-15
  resource: BR-015.md
  title: 'Alcance de fase 1: modo offline y correo transaccional dentro, facturación fuera'
- id: src-16
  resource: BR-016.md
  title: Adaptadores para cinco tipos de backend de almacenamiento
- id: src-17
  resource: BR-017.md
  title: Escala mínima comprometida y techo de archivos por namespace
- id: src-18
  resource: BR-018.md
  title: Acceso programático por token con la misma ACL
- id: src-19
  resource: BR-019.md
  title: Límite de tasa de la API
related:
- BR-001
- BR-002
- BR-003
- BR-004
- BR-005
- BR-006
- BR-007
- BR-008
- BR-009
- BR-010
- BR-011
- BR-012
- BR-013
- BR-014
- BR-015
- BR-016
- BR-017
- BR-018
- BR-019
---

# Catálogo de reglas de negocio

> **Definición:** índice de las reglas de negocio (BR) del producto, ordenado por ID. Una regla se define únicamente en su documento `BR-NNN`.
> **Regla:** este documento no repite el enunciado de ninguna regla. Generado con `rules.py build`; no editar a mano.

| ID | Regla | Tipo | Estado | Versión |
|---|---|---|---|---|
| BR-001 | [Bloqueo exclusivo para escritura, compartido para lectura](BR-001.md) | restriccion | draft | 0.1.0 |
| BR-002 | [Número máximo de versiones por documento según fase](BR-002.md) | alcance | draft | 0.1.0 |
| BR-003 | [Conservación permanente de registros de auditoría (archivo a 12 años)](BR-003.md) | restriccion | draft | 0.1.0 |
| BR-004 | [Toda operación sobre documentos genera registro de auditoría](BR-004.md) | restriccion | draft | 0.1.0 |
| BR-005 | [Operaciones sobre archivos requieren permiso en la ACL](BR-005.md) | autorizacion | draft | 0.1.0 |
| BR-006 | [Revocación de permiso aplicada a sesiones activas](BR-006.md) | autorizacion | draft | 0.1.0 |
| BR-007 | [Rechazo de subidas que superan la cuota de almacenamiento](BR-007.md) | validacion | draft | 0.1.0 |
| BR-008 | [Cuarentena de archivos con checksum incorrecto](BR-008.md) | validacion | draft | 0.1.0 |
| BR-009 | [Borrado definitivo tras 30 días en papelera](BR-009.md) | restriccion | draft | 0.1.0 |
| BR-010 | [Datos de clientes sujetos al RGPD permanecen en la UE](BR-010.md) | restriccion | draft | 0.1.0 |
| BR-011 | [Claves de datos PII y PHI gestionadas en HSM](BR-011.md) | restriccion | draft | 0.1.0 |
| BR-012 | [Cifrado en servidor en el MVP, sin cifrado de extremo a extremo](BR-012.md) | alcance | draft | 0.1.0 |
| BR-013 | [Objetivos de disponibilidad, RTO y RPO](BR-013.md) | restriccion | draft | 0.1.0 |
| BR-014 | [Edición Office en línea mediante WOPI; acceso de escritorio mediante WebDAV](BR-014.md) | alcance | draft | 0.1.0 |
| BR-015 | [Alcance de fase 1: modo offline y correo transaccional dentro, facturación fuera](BR-015.md) | alcance | draft | 0.1.0 |
| BR-016 | [Adaptadores para cinco tipos de backend de almacenamiento](BR-016.md) | alcance | draft | 0.1.0 |
| BR-017 | [Escala mínima comprometida y techo de archivos por namespace](BR-017.md) | restriccion | draft | 0.1.0 |
| BR-018 | [Acceso programático por token con la misma ACL](BR-018.md) | autorizacion | draft | 0.1.0 |
| BR-019 | [Límite de tasa de la API](BR-019.md) | restriccion | draft | 0.1.0 |
