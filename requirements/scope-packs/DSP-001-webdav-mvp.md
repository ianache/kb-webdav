---
type: DSP
id: "DSP-001"
title: "DSP-001 — Servicio WebDAV de gestión documental (MVP, fase 1)"
description: "Paquete de alcance candidato que delimita las 14 historias de RCP-001 0.7.0 (MVP fase 1) para selección de Sprint, con exclusiones, dependencias, trazabilidad y riesgos aceptados."
version: "0.1.0"
status: draft
owner: "human:ilver"
classification: internal
tags: [requirements, dsp, webdav, mvp]
product: "CLOUDVAULT"
pack: requirements-engineering
skill: af-requirements-pack-publisher
scope_state: DRAFT
generated:
  by: "af-requirements-pack-publisher/0.11.0"
  at: "2026-12-14T23:10:00-05:00"
sources:
  - id: "rcp-001"
    resource: "requirements/context-packs/RCP-001-webdav-document-management.md"
    title: "Requirements Context Pack — Servicio WebDAV de gestión documental (CloudVault)"
  - id: "us-001"
    resource: "requirements/context-packs/user-stories/RCP-001-US-001.md"
    title: "User Story — Autenticación SSO del cliente de escritorio"
  - id: "us-002"
    resource: "requirements/context-packs/user-stories/RCP-001-US-002.md"
    title: "User Story — Autorización por ACL en cada operación"
  - id: "us-003"
    resource: "requirements/context-packs/user-stories/RCP-001-US-003.md"
    title: "User Story — Revocación de permiso aplicada a sesiones activas"
  - id: "us-004"
    resource: "requirements/context-packs/user-stories/RCP-001-US-004.md"
    title: "User Story — Subida y descarga de documentos por WebDAV"
  - id: "us-005"
    resource: "requirements/context-packs/user-stories/RCP-001-US-005.md"
    title: "User Story — Rechazo de subidas que superan la cuota"
  - id: "us-006"
    resource: "requirements/context-packs/user-stories/RCP-001-US-006.md"
    title: "User Story — Cuarentena de archivos con checksum incorrecto"
  - id: "us-007"
    resource: "requirements/context-packs/user-stories/RCP-001-US-007.md"
    title: "User Story — Versionado y restauración con límite por fase"
  - id: "us-008"
    resource: "requirements/context-packs/user-stories/RCP-001-US-008.md"
    title: "User Story — Bloqueo exclusivo con expiración a 24 horas y cola"
  - id: "us-009"
    resource: "requirements/context-packs/user-stories/RCP-001-US-009.md"
    title: "User Story — Bloqueo compartido de lectura"
  - id: "us-010"
    resource: "requirements/context-packs/user-stories/RCP-001-US-010.md"
    title: "User Story — Papelera de 30 días y recuperación"
  - id: "us-011"
    resource: "requirements/context-packs/user-stories/RCP-001-US-011.md"
    title: "User Story — Registro de auditoría de cada operación"
  - id: "us-012"
    resource: "requirements/context-packs/user-stories/RCP-001-US-012.md"
    title: "User Story — Conservación permanente de registros de auditoría"
  - id: "us-013"
    resource: "requirements/context-packs/user-stories/RCP-001-US-013.md"
    title: "User Story — Cifrado en servidor con HSM para datos PII y PHI"
  - id: "us-014"
    resource: "requirements/context-packs/user-stories/RCP-001-US-014.md"
    title: "User Story — Acceso programático por token con la misma ACL y límite de tasa"
  - id: "epc-001"
    resource: "requirements/context-packs/epics/RCP-001-EPC-001.md"
    title: "Épica — Acceso seguro y control de permisos"
  - id: "epc-002"
    resource: "requirements/context-packs/epics/RCP-001-EPC-002.md"
    title: "Épica — Gestión de documentos, versiones y recuperación"
  - id: "epc-003"
    resource: "requirements/context-packs/epics/RCP-001-EPC-003.md"
    title: "Épica — Edición concurrente con bloqueos"
  - id: "epc-004"
    resource: "requirements/context-packs/epics/RCP-001-EPC-004.md"
    title: "Épica — Auditoría, retención y protección de datos"
  - id: "t04-impacto"
    resource: ".iap_kbm/requirements-engineering/runs/RUN-001/tasks/T04/evidence/impacto-funcional-2026-12-14.md"
    title: "Análisis de impacto funcional (T04, RUN-001)"
related: ["RCP-001", "RCP-001-US-001", "RCP-001-US-002", "RCP-001-US-003", "RCP-001-US-004", "RCP-001-US-005", "RCP-001-US-006", "RCP-001-US-007", "RCP-001-US-008", "RCP-001-US-009", "RCP-001-US-010", "RCP-001-US-011", "RCP-001-US-012", "RCP-001-US-013", "RCP-001-US-014", "RCP-001-EPC-001", "RCP-001-EPC-002", "RCP-001-EPC-003", "RCP-001-EPC-004"]
---

# DSP-001 — Servicio WebDAV de gestión documental (MVP, fase 1)

> Paquete de alcance **candidato** (Development Scope Pack). No es una fuente de verdad de negocio: el contexto está en el RCP y el comportamiento en cada User Story. No asigna Sprint; eso lo hace el SSP.

## Alcance e identidad
- **ID:** `DSP-001`
- **Producto:** CLOUDVAULT
- **Estado del alcance:** `DRAFT`. Pasa a `READY_FOR_SPRINT_SELECTION` solo con aprobación humana del gate G6 (`approve-gate`).
- **Sprint:** sin SSP todavía.
- **Responsable de negocio:** `human:ilver` (owner del RCP, Q-15/V-02)

## Objetivo
Entregar el MVP de fase 1 del servicio WebDAV: acceso de escritorio autenticado por SSO, permisos por operación, gestión de documentos con versiones y papelera, edición concurrente con bloqueos, auditoría y protección de datos, y API programática con límite de tasa. Referencia de alcance: RCP-001 0.7.0 con decisiones registradas hasta 0.4.0 (cierre de preguntas) y 2026-12-14 (C-05).

## RCP de origen
| ID | Documento | Estado | Ruta |
|---|---|---|---|
| RCP-001 | Requirements Context Pack — Servicio WebDAV de gestión documental (CloudVault) | stable (G1, aprobado) | requirements/context-packs/RCP-001-webdav-document-management.md |

## Historias incluidas
Prioridad: no está definida en las fuentes del pack; queda como decisión pendiente del PO (ver preguntas abiertas). Actor según la línea «Como» de cada historia. DoR = condición del gate G3–G5. Validación PO: no hay registro de validación de PO en el pack.

| ID | Historia | Actor | Plataforma | Prioridad | Preparación (DoR) | Validación PO | Criterios |
|---|---|---|---|---|---|---|---|
| RCP-001-US-001 | Autenticación SSO del cliente de escritorio | Usuario final | Cliente WebDAV de escritorio | No definida | Cumple (G3–G5); sesión 1 h por defecto | Pendiente | 4 |
| RCP-001-US-002 | Autorización por ACL en cada operación | Administrador de cliente | Servicio | No definida | Cumple (G3–G5); caché de 60 min si cae el IdP | Pendiente | 3 |
| RCP-001-US-003 | Revocación de permiso aplicada a sesiones activas | Administrador de cliente | Servicio | No definida | Cumple (G3–G5) | Pendiente | 3 |
| RCP-001-US-004 | Subida y descarga de documentos por WebDAV | Usuario final | Cliente WebDAV de escritorio | No definida | Riesgo aceptado: casos negativos pendientes; PR-01/PR-02 de US-004 | Pendiente | 3 |
| RCP-001-US-005 | Rechazo de subidas que superan la cuota | Administrador de cliente | Servicio | No definida | Cumple (G3–G5); cuota 50 GB por defecto | Pendiente | 3 |
| RCP-001-US-006 | Cuarentena de archivos con checksum incorrecto | Usuario final | Servicio | No definida | Cumple (G3–G5) | Pendiente | 3 |
| RCP-001-US-007 | Versionado y restauración con límite por fase | Usuario final | Cliente WebDAV de escritorio | No definida | Riesgo aceptado: casos negativos pendientes; retención 1 año | Pendiente | 3 |
| RCP-001-US-008 | Bloqueo exclusivo con expiración a 24 horas y cola | Usuario final | Cliente WebDAV de escritorio | No definida | Riesgo aceptado: casos negativos pendientes; keepalive no extiende 24 h | Pendiente | 3 |
| RCP-001-US-009 | Bloqueo compartido de lectura | Usuario final | Cliente WebDAV de escritorio | No definida | Cumple (G3–G5) | Pendiente | 3 |
| RCP-001-US-010 | Papelera de 30 días y recuperación | Usuario final | Cliente WebDAV de escritorio | No definida | Riesgo aceptado: casos negativos pendientes | Pendiente | 3 |
| RCP-001-US-011 | Registro de auditoría de cada operación | Oficial de cumplimiento | Servicio | No definida | Riesgo aceptado: casos negativos pendientes; se auditan lecturas | Pendiente | 3 |
| RCP-001-US-012 | Conservación permanente de registros de auditoría | Oficial de cumplimiento | Servicio | No definida | Cumple (G3–G5); archivo a 12 años, recuperación en 24 h | Pendiente | 3 |
| RCP-001-US-013 | Cifrado en servidor con HSM para datos PII y PHI | Oficial de cumplimiento | Servicio | No definida | Riesgo aceptado: casos negativos pendientes; lista PII del CISO pendiente (BR-011); PHI en fase 2 | Pendiente | 3 |
| RCP-001-US-014 | Acceso programático por token con la misma ACL y límite de tasa | Integradora de API | API | No definida | Cumple (G3–G5); 1.000/min por usuario, 100.000/min global | Pendiente | 3 |

Total: 14 historias, 43 criterios de aceptación (4 + 13 × 3, conteo de ítems CA en cada historia).

Épicas: EPC-001 Acceso seguro y control de permisos (US-001, 002, 003, 014); EPC-002 Gestión de documentos, versiones y recuperación (US-004, 005, 006, 007, 010); EPC-003 Edición concurrente con bloqueos (US-008, 009); EPC-004 Auditoría, retención y protección de datos (US-011, 012, 013). Cada historia pertenece a una única épica en `related`.

## Trabajo excluido
| Trabajo | Historia | Motivo |
|---|---|---|
| Cifrado de extremo a extremo en cliente | US-013 | Opción futura M12+ para datos marcados; el MVP cifra en servidor con HSM (C-05, decisión 2026-12-14) |
| Datos PHI | US-013 | Fase 2 (RCP 0.7.0) |
| Búsqueda de texto completo, diff y compresión sobre contenido cifrado en cliente | US-013 / FR-3.3, FR-5.3, FR-7.1 | No aplican a contenido cifrado en cliente en el MVP |
| Facturación | — | Fuera de fase 1 (BOQ-08) |
| Edición en línea de Office (WOPI) | — | Componente no descrito en las fuentes; no hay historia en el pack |
| Accesibilidad e idioma (V-12) | — | Sin fuente; pendiente de decidir si queda fuera de alcance |
| Sincronización con el proveedor de identidad cada 6 h (V-06) | — | Sin decisión en la KB |
| Coste de 0,15 $/GB/mes (V-08) | — | KPI de negocio, no requisito verificable |

## Dependencias y restricciones
- **Orden interno sugerido:** US-001 → US-002 → US-003 y US-014 (autenticación y ACL); US-004 → US-005, US-006, US-007, US-010 (documento); US-002 y US-004 → US-010; US-002 → US-008 → US-009 (bloqueos); US-011 → US-012; US-004 y US-006 → US-013 (cifrado). Derivado de «Depende de» en cada historia; sin ciclos (us_body.py: 0 errores).
- **Dependencias externas:**
  - Línea base de negocio (`business-knowledge` RUN-001, G0–G6 aprobados): BR, IMD, TRM y BSN citados por ID. BR-007 y BR-019 requieren nueva aprobación de su documento para reflejar cuota de 50 GB y límite de tasa (pendiente registrado en la línea base).
  - ADR-003, ADR-004 y ADR-005 en borrador (riesgo aceptado en G3); VP-01 de ADR-004 sin confirmar formalmente.
  - Lista de categorías PII del CISO (BR-011): sin definir.
  - PR-01 y PR-02 de US-004 (confirmación de PUT/GET y objetivo de tiempo de transferencia): dependencia de la historia de subida; bloquean CA-1 y CA-3.
- **Restricciones:** MVP de fase 1 con MinIO en desarrollo y S3/GCS/Azure/NFS como backends (BR-016, Q-09); escalado de 1M de archivos por namespace y 100K conexiones concurrentes (BR-017, CNF-06); disponibilidad 99,9 % MVP y 99,95 % GA (BR-013); RTO 15 min y RPO 5 min (C-02).

## Evidencia de QA y aceptación
- Validación de criterios de T03 (`tasks/T03/evidence/revision-criterios-aceptacion-2026-12-14.md`): 14 historias con Given/When/Then correcto; casos negativos insuficientes en US-004, US-007, US-008, US-010, US-011 y US-013 (riesgo aceptado en G4).
- Análisis de impacto de T04 (`tasks/T04/evidence/impacto-funcional-2026-12-14.md`): superficies de cambio confirmadas en US-001 a US-014; lista PII sin confirmar (riesgo aceptado en G5).
- Trazabilidad criterio → regla BR → caso de prueba → evidencia: **no existe en el pack**. Los casos de prueba no están definidos en las fuentes; se generarán en la fase de implementación. Ver `tasks/T05/evidence/traceability-matrix-2026-12-14.json`.
- Criterios que necesitan datos o historias fuera del paquete: PR-01 y PR-02 de US-004 (objetivo de tiempo, depende de C-10 ya resuelto como rendimiento frente al ancho de banda); la validación de PII de US-013 depende de BR-011.

## Entrega al equipo o proveedor
- **Implementar:** las 14 historias con sus criterios de aceptación tal como figuran en cada User Story (`requirements/context-packs/user-stories/`).
- **Evidencia a entregar:** resultado de cada criterio de aceptación con referencia a la historia; casos negativos de las seis historias con riesgo aceptado antes de implementarlas (requisito de G4 y G5: «completar antes de implementar»).
- **Cambios fuera de alcance:** se elevan al PO (`human:ilver`) y se registran en «Cambios posteriores a la aprobación». No se amplía el paquete en silencio.

## Preguntas abiertas y bloqueos
| ID | Pregunta | Responsable | Prioridad |
|---|---|---|---|
| DSP-Q1 | ¿Qué prioridad tiene cada historia (ausente en las fuentes)? | human:ilver (PO) | Alta |
| DSP-Q2 | ¿Quién valida el paquete como PO? No hay validación PO registrada. | human:ilver | Alta |
| DSP-Q3 | Lista de categorías PII (BR-011). | CISO | Alta (riesgo aceptado en G4 y G5) |
| DSP-Q4 | Casos negativos de US-004, US-007, US-008, US-010, US-011 y US-013. | Equipo de requisitos | Media (riesgo aceptado en G4) |
| DSP-Q5 | Confirmación de VP-01 de ADR-004 y aceptación de ADR-003 a ADR-005. | Arquitecto líder | Media (riesgo aceptado en G3) |
| DSP-Q6 | Nueva aprobación de BR-007 (cuota 50 GB) y BR-019 (límite de tasa) en business-knowledge. | Responsable de business-knowledge | Media |
| DSP-Q7 | Accesibilidad e idioma (V-12): ¿dentro o fuera de alcance? | Product Manager | Baja |
| DSP-Q8 | Épicas EPC-001, EPC-003 y EPC-004 están en `draft` (EPC-002 en `stable`); confirmar su estado antes de pasar a selección. | human:ilver | Media |

## Preparación del paquete
- **G1** aprobado (RCP-001 0.7.0; contradicciones críticas C-01, C-02, C-05, C-06, C-13 resueltas; C-14 y C-04 resueltas; C-03, C-10, C-11 y C-12 resueltas en 0.4.0).
- **G2** aprobado: línea base de negocio BCP-001, BO-001 a BO-006, STK-001 a STK-012, BCAP-001 a BCAP-006, BR-001 a BR-019, IMD-001, BSN-001 a BSN-005, TRM-001 a TRM-018 (riesgos heredados: BO-005 sin BR propia; cifra de BR-019 pendiente; CNF-04 compliance; advertencia OKF de BR).
- **G3** aprobado: US-001 a US-014 y EPC-001 a EPC-004 validados (0 errores según la propuesta G3; ver DSP-Q8 sobre el estado de las épicas); riesgo aceptado por `human:ilver` para ADR-003 a ADR-005 en borrador y para T02.
- **G4** aprobado: riesgo aceptado por `human:ilver` sobre casos negativos insuficientes.
- **G5** aprobado: riesgo aceptado por `human:ilver` sobre lista PII y casos negativos.
- **Validación estructural:** `us_ids.py check` 14 US y 4 épicas, 0 errores; `us_body.py` 0 errores, 75 avisos (referencias a documentos que viven en business-knowledge o ADR fuera de este workspace, y términos sin definir en criterios); `validate_okf.py` OK en RCP, 14 US y 4 épicas.

## Definition of Ready
- Gate G6 aprobado por una persona (`approve-gate --actor human:<id>`).
- Prioridad y validación PO registradas (DSP-Q1, DSP-Q2).
- Riesgos aceptados vigentes sin cambios no registrados.

## Definition of Done
- Las 14 historias implementadas y verificadas con sus 43 criterios de aceptación.
- Casos negativos de las seis historias pendientes completados y revisados.
- Lista PII de BR-011 incorporada o riesgo explícitamente renovado.
- Trazabilidad criterio → caso de prueba → evidencia completa.

## Cambios posteriores a la aprobación
Ninguno.

## Historial
| Fecha | Cambio |
|---|---|
| 2026-12-14 | Versión 0.1.0 (draft): paquete generado en T05 de RUN-001 y propuesta G6 READY. Pendiente aprobación humana. |
