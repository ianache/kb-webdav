---
type: BCP
id: "BCP-001"
title: "Business Context Pack — Servicio WebDAV de gestión documental (CloudVault)"
description: "Contexto de negocio gobernado del servicio WebDAV de CloudVault: problema, objetivos y KPI, alcance, restricciones, riesgos, supuestos, conflictos entre fuentes y preguntas abiertas para el gate G1."
version: "0.1.0"
status: draft
owner: "human:ilver"
classification: internal
tags: [business, bcp]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-context-objectives-analyst
generated:
  by: "biz-context-objectives-analyst/0.4.0"
  at: "2026-12-13T23:30:00-05:00"
sources:
  - id: "SRC-01"
    resource: "raw_content/01-PROBLEM_STATEMENT.md"
    title: "WebDAV Document Management Service — Problem Statement"
  - id: "SRC-02"
    resource: "raw_content/02-REQUIREMENTS.md"
    title: "Requirements Specification — WebDAV HTTP Service"
  - id: "SRC-03"
    resource: "raw_content/03-STAKEHOLDERS_CONTEXT.md"
    title: "Stakeholders & Business Context"
  - id: "SRC-04"
    resource: "raw_content/04-ARCHITECTURAL_CONSTRAINTS.md"
    title: "Architectural Constraints & Decisions"
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios"
  - id: "SRC-06"
    resource: "raw_content/06-ARCHITECTURE_VISION.md"
    title: "High-Level Architecture Vision"
  - id: "SRC-07"
    resource: "raw_content/07-INTEGRATION_CONSIDERATIONS.md"
    title: "Integration Considerations & Quality Attributes"
  - id: "SRC-08"
    resource: "raw_content/README.md"
    title: "WebDAV HTTP Service — Case Study (README)"
related: ["BO-001", "BO-002", "BO-003", "BO-004", "BO-005", "BO-006"]
---

# Business Context Pack — Servicio WebDAV de gestión documental (CloudVault)

> Contexto de negocio gobernado. No contiene requisitos, historias de usuario, ASR ni diseño. Ningún contenido está verificado hasta que lo valide su responsable.

**Convención de citas:** `SRC-NN, Lnn` indica el archivo de la tabla de fuentes y la línea del archivo en `raw_content/`.

## 1. Problema u oportunidad

**Hechos de las fuentes (SRC-01):**
- CloudVault Inc. gestiona más de 50 clientes empresariales que necesitan acceso seguro y estándar a repositorios documentales. Hoy usan FTP legacy y protocolos propietarios, con alta fricción de integración y altos costes de soporte (SRC-01, L7-8).
- El FTP legacy no tiene control de versiones ni gestión de accesos concurrentes. Las APIs propietarias obligan a implementaciones cliente a medida (SRC-01, L11-12).
- Los requisitos de cumplimiento (SOC2, ISO 27001) crecen. Móvil y web sufren con la infraestructura actual, y la integración con Microsoft Office, Finder y herramientas Linux es deficiente (SRC-01, L14-16).
- La oportunidad es un servicio WebDAV estándar, con seguridad empresarial, auditoría, integración de escritorio y Office, y escalado a 100K+ usuarios en regiones geodistribuidas (SRC-01, L20-25).

**Inferencia (no confirmada por el cliente):** la oportunidad comercial depende de cerrar acuerdos pendientes que exigen soporte WebDAV (SRC-03, L62).

## 2. Objetivos de negocio

| ID | Objetivo | KPI (línea base → meta) | Archivo |
|---|---|---|---|
| BO-001 | Reducir costes de infraestructura frente al sistema legado | Reducción de coste frente al legado: sin dato (pregunta abierta) → -30 %. Coste por GB/mes: sin dato (pregunta abierta) → < 0.15 USD | [BO-001](../objectives/BO-001-reducir-costes-infraestructura.md) |
| BO-002 | Crecer en el segmento empresarial | Clientes: sin dato (pregunta abierta) → 50 (año 1), 500 (año 2). ARR: sin dato (pregunta abierta) → 5 M USD (año 1), 50 M USD (año 2) | [BO-002](../objectives/BO-002-crecer-segmento-empresarial.md) |
| BO-003 | Cumplir requisitos regulatorios y de seguridad (SOC2, HIPAA, GDPR) | SOC2 Tipo II: sin dato (pregunta abierta) → obtenida en 18 meses (inicio sin dato (pregunta abierta)) | [BO-003](../objectives/BO-003-cumplimiento-regulatorio-soc2.md) |
| BO-004 | Sustituir el FTP legacy y reducir la fricción de integración | Despliegue de admin: sin dato (pregunta abierta) → < 2 h. Primera petición API: sin dato (pregunta abierta) → < 1 h | [BO-004](../objectives/BO-004-sustituir-ftp-reducir-friccion.md) |
| BO-005 | Lanzar el servicio en un plazo competitivo | Tiempo de salida: sin dato (pregunta abierta) → 12 meses | [BO-005](../objectives/BO-005-lanzamiento-plazo-competitivo.md) |
| BO-006 | Retener clientes y mantener la satisfacción | Churn anual: sin dato (pregunta abierta) → < 2 %. NPS: sin dato (pregunta abierta) → > 50 | [BO-006](../objectives/BO-006-retencion-satisfaccion.md) |

## 3. Alcance y exclusiones

**Dentro del alcance (declarado en las fuentes):**
- Servicio WebDAV HTTP con acceso desde escritorio (Windows, Mac, Linux) y Microsoft Office (SRC-01, L20-22; SRC-02 FR-1).
- Autenticación empresarial, control de accesos, versionado, bloqueos, integración con almacenamiento multi-nube y búsqueda (SRC-02 FR-2 a FR-7; SRC-06 §Core Components).
- Auditoría completa de operaciones (SRC-02 NFR-4.5; SRC-06 Componente 8).
- Clientes móviles iOS y Android, en fase 2 o 3 según la fuente (SRC-04 §Phase 2; SRC-06 §Phase 3). **Ambigüedad de fase; ver conflictos.**

**Fuera del alcance (declarado en las fuentes):**
- Marketplace de extensiones, extensiones personalizadas y despliegue federado (SRC-06 §Phase 4; SRC-07 §Year 3+).
- Funciones impulsadas por IA y detección de anomalías por ML (SRC-06 §Phase 3 y §Phase 4).

**Por confirmar (mencionado en fuentes pero sin decisión de alcance):**
- Facturación y medición de uso (Stripe, Zuora) (SRC-07 §Payment/Billing Integration).
- Correo transaccional y boletines (SendGrid, SES, Gmail API) (SRC-07 §Email/Notification Integration).

## 4. Partes interesadas y capacidades impactadas

Pendiente de G2 (`biz-stakeholder-capability-mapper`: STK y BCAP).

Roles identificados en las fuentes, sin mapear todavía a capacidades:
- Patrocinadores: VP de Producto, CFO, CISO (SRC-03, L5-15).
- Producto e ingeniería: Product Manager, Lead Architect, Engineering Lead (SRC-03, L17-25).
- Operaciones y soporte: DevOps Lead, Support Manager (SRC-03, L27-32).
- Personas de uso: Alice (administradora empresarial), Bob (usuario final), Carol (integradora API) (SRC-03, L36-55).

## 5. Restricciones

| ID | Restricción | Fuente |
|---|---|---|
| BCON-01 | Presupuesto de capital de 2.5 M USD en 24 meses | SRC-01, L50; SRC-03, L82 |
| BCON-02 | Presupuesto cloud de 500 000 USD/año | SRC-03, L84 |
| BCON-03 | Máximo 12 personas más contratistas; formación de 4 semanas por ingeniero | SRC-03, L83; SRC-04, L59 |
| BCON-04 | Cumplimiento SOC2 Tipo II en un plazo de 18 meses (mandato del CISO) | SRC-03, L15 |
| BCON-05 | Residencia de datos: los datos de la UE deben permanecer en la UE (GDPR) | SRC-04, L15; SRC-07, L106 |
| BCON-06 | Cumplimiento HIPAA (BAA disponible) y de datos PII/PHI con gestión de claves en HSM | SRC-02 CMP-3; SRC-04, L25 |
| BCON-07 | Plazo de MVP fijado en la fuente de arquitectura (junio de 2024). **Fecha vencida; ver conflictos** | SRC-04, L69 |

## 6. Dependencias

- **Microsoft Office y OneDrive/Office 365:** la edición en línea y la resolución de conflictos dependen de estos productos (SRC-01, L16; SRC-05, UC-2). **Mecanismo no definido en las fuentes; ver conflictos.**
- **Proveedores de nube:** AWS como primario, con GCP y Azure como secundarios y terciarios (SRC-04, L37-40).
- **Proveedores de almacenamiento:** S3, GCS, Azure Blob, NFS, MinIO (SRC-04, L14).
- **Proveedores de identidad:** AD, LDAP, Okta, Azure AD, Auth0, con sincronización de directorio cada 6 horas (SRC-07, L5-9).
- **Clientes pendientes:** 3 acuerdos que requieren soporte WebDAV (SRC-03, L62).

## 7. Riesgos de negocio

| ID | Riesgo | Probabilidad / impacto | Tratamiento | Fuente |
|---|---|---|---|---|
| BRISK-01 | Presión competitiva de Box y Dropbox, que exige salir al mercado en 12 meses | Sin dato (pregunta abierta) / Sin dato (pregunta abierta) | Sin dato (pregunta abierta) (no hay tratamiento en las fuentes) | SRC-03, L61 |
| BRISK-02 | Caída de un proveedor de almacenamiento | Media / Alta | Replicación multi-región y failover | SRC-07, L185 |
| BRISK-03 | Dependencia de AWS (vendor lock-in) | Media / Media | Estrategia multi-nube y migración documentada | SRC-07, L198 |
| BRISK-04 | Violación de cumplimiento por brechas de auditoría | Baja / Crítica | Verificaciones automatizadas de cumplimiento | SRC-07, L199 |
| BRISK-05 | Capacidad del equipo: 12 personas máximo y formación de 4 semanas por ingeniero | Sin dato (pregunta abierta) / Sin dato (pregunta abierta) | Contratación de consultor de 3 meses (SRC-04, L60) | SRC-03, L83; SRC-04, L59-60 |

## 8. Supuestos

| ID | Supuesto | Cómo validarlo |
|---|---|---|
| BAS-01 | Las metas de clientes (50, 500) y de ARR (5 M, 50 M USD) son objetivos de plan y no proyecciones validadas | Confirmar con el VP de Producto y con el plan financiero |
| BAS-02 | Los presupuestos de capital (2.5 M USD) y cloud (500 000 USD/año) son los vigentes | Confirmar con el CFO |
| BAS-03 | Las personas Alice, Bob y Carol son ilustrativas y no segmentos medidos | Confirmar con Product Manager |
| BAS-04 | El coste de infraestructura del sistema legado existe y es medible (base del -30 %) | Solicitar al CFO el coste actual |

## 9. Conflictos entre fuentes

No se reconcilian en silencio. Cada conflicto queda abierto hasta que lo resuelva una decisión humana o una evidencia.

| ID | Conflicto | Fuente A | Fuente B |
|---|---|---|---|
| CNF-01 | **Fechas:** hitos de 2024 (plazo de 24 meses desde 2024 Q1, GA en septiembre de 2024) frente a hitos relativos (M6, M12, M18) y a la fecha actual de este run (2026-12-13) | SRC-08, L9; SRC-03, L61-64; SRC-04, L69-71 | SRC-06, L239-260; SRC-07, L221-243 |
| CNF-02 | **Greenfield frente a legado:** el escenario declarado es greenfield, pero las fuentes exigen compatibilidad con stores existentes, backend de 10+ años y legado Oracle 11g y PostgreSQL 9.6 | SRC-01, L18-25; SRC-03, L78; SRC-04, L30 | G0 del run (greenfield) |
| CNF-03 | **Disponibilidad:** 99.95 % frente a una cifra de 43 min/mes, que corresponde a 99.9 % | SRC-01, L38; SRC-02 NFR-3.1; SRC-03, L105 | SRC-03, L105; SRC-07, L117 |
| CNF-04 | **Retención de auditoría:** 12 años frente a 10 años | SRC-04, L27 | SRC-04, L98; SRC-06, L120 |
| CNF-05 | **Número de backends:** más de 20 frente a 5 tipos enumerados | SRC-01, L46 | SRC-04, L14; SRC-02 FR-5.1 |
| CNF-06 | **Usuarios concurrentes:** 100K+ frente a 1M | SRC-01, L24 | SRC-07, L133 |
| CNF-07 | **Edición Office en línea:** el criterio de éxito exige edición Office en línea, pero el protocolo declarado es WebDAV. Las fuentes no indican el mecanismo | SRC-01, L41; SRC-05, UC-2 | SRC-02 FR-1 |
| CNF-08 | **Fase de móvil:** fase 2 (diciembre de 2024) frente a fase 3 (M12-18) y año 2 | SRC-04, L73; SRC-06, L253-257 | SRC-07, L233 |

## 10. Preguntas (respondidas por human:ilver)

| ID | Pregunta | Responsable | Prioridad |
|---|---|---|---|
| BOQ-01 | ¿Cuál es el coste actual de infraestructura del sistema legado? Sin él, el -30 % no tiene línea base | CFO | Alta |
| BOQ-02 | ¿Son vinculantes las metas de clientes y de ARR, o son proyecciones? | VP de Producto | Alta |
| BOQ-03 | ¿Cuándo empieza el plazo de 18 meses para SOC2? | CISO | Alta |
| BOQ-04 | ¿Qué sectores regulados (HIPAA, GDPR) entran en el primer lanzamiento? | VP de Producto | Media |
| BOQ-05 | ¿Cuál es el coste actual de soporte del FTP legacy? | Support Manager | Media |
| BOQ-06 | ¿Cuál es la fecha de inicio del plazo de 12 meses y la fecha de GA vigente? | VP de Producto | Alta |
| BOQ-07 | ¿Quién mide el NPS y con qué periodicidad? | Support Manager | Baja |
| BOQ-08 | ¿Entran en alcance la facturación, el correo transaccional y el modo offline de cliente? | Product Manager | Alta |
| BOQ-09 | ¿Es el escenario greenfield o brownfield, dado el requisito de compatibilidad con legado? (CNF-02) | Patrocinador del run | Alta (bloqueante) |
| BOQ-10 | ¿Qué mecanismo de edición Office en línea se adopta, WebDAV, WOPI u otro? (CNF-07) | Lead Architect | Alta (bloqueante) |
| BOQ-11 | ¿Qué disponibilidad y RTO/RPO son vinculantes? (CNF-03) | CISO y DevOps Lead | Alta (bloqueante) |

### Decisiones registradas

| ID | Decisión | Efecto en el contexto |
|---|---|---|
| BOQ-01 | El coste del legado se mide tras el lanzamiento | BO-001 queda sin línea base hasta entonces (riesgo aceptado) |
| BOQ-02 | Las metas de clientes y ARR son proyecciones no vinculantes | Se tratan como supuesto BAS-01, no como compromiso |
| BOQ-03 | El plazo SOC2 de 18 meses cuenta desde la aprobación de G1 | BCON-04 y BO-003 usan esa fecha de inicio |
| BOQ-04 | En la primera fase entra GDPR; HIPAA va a la fase 2 | Alcance regulatorio de BO-003 limitado a GDPR en fase 1 |
| BOQ-05 | El KPI de soporte es número de tickets de acceso e integración, sin cifra monetaria | BO-004 mide tickets, no coste |
| BOQ-06 | El plazo de 12 meses empieza con la aprobación de G1; la GA se recalcula a 12 meses | Descarta la GA de septiembre de 2024 (CNF-01) |
| BOQ-07 | El NPS lo mide Support Manager cada trimestre | BO-006 con responsable y frecuencia |
| BOQ-08 | En fase 1 entran modo offline y correo transaccional; la facturación queda fuera | Alcance de la sección 3 actualizado por decisión |
| BOQ-09 | Escenario greenfield, con los stores legados como integración (no migración) | Confirma G0; resuelve CNF-02 |
| BOQ-10 | WebDAV para acceso de escritorio y WOPI para edición en línea de Office | Resuelve CNF-07; WOPI es un componente adicional no descrito en las fuentes |
| BOQ-11 | 99.95 % de disponibilidad, RTO 15 min y RPO 5 min | Resuelve CNF-03; la cifra de 43 min/mes se corrige a unos 21.6 min/mes; se descarta RTO 60 s / RPO 0 |

## 11. Preparación

- **Estado:** READY, con riesgo aceptado por `human:ilver` en G1. El evaluador técnico dio `READY_WITH_OPEN_QUESTIONS` (CONDITIONAL). El contexto es sólido en problema, objetivos, restricciones y dependencias. Quedan abiertas las 11 preguntas BOQ-01 a BOQ-11, incluidas tres bloqueantes (BOQ-09, BOQ-10 y BOQ-11) y varias metas sin línea base. Esas preguntas se aceptan como riesgo y deben resolverse antes de que G2 y G4 den por cerradas las reglas dependientes.
- **Decisión humana requerida:** un humano autorizado debe revisar CNF-01 a CNF-08 y responder BOQ-01 a BOQ-11 antes de que G2 (STK y BCAP) y G4 (BR) puedan dar por cerradas las reglas dependientes de fechas, disponibilidad y compatibilidad legada.

## 12. Handoff y readiness (T06, RUN-001)

> Sección de handoff añadida por `biz-pack-validator-publisher` (T06). Readiness de gate G6; no es aprobación.

### 12.1 Alcance y versión
- **Run:** RUN-001 · **Producto:** CLOUDVAULT · **Pathmap:** 2.0.0 · **Estándar:** STD-OKF-001 v0.4.0-stable
- **Gates previos aprobados:** G0 a G5 (G3 reaprobado el 2026-12-14 tras alta de TRM-016 a TRM-018; G4 y G5 con riesgo reconfirmado por human:ilver).

### 12.2 Inventario de entregables
| Tipo | ID | Ruta | Versión | Estado |
|---|---|---|---|---|
| BCP | BCP-001 | business/context-packs/BCP-001-webdav-document-management.md | 0.1.0 | draft |
| BO | BO-001 a BO-006 | business/objectives/ | 0.1.0 | draft (G1 aprobado) |
| BCAP | BCAP-001 a BCAP-006 | business/capabilities/ | 0.1.0 | draft (G2 aprobado) |
| STK | STK-001 a STK-012 | business/stakeholders/ | 0.1.0 | draft (G2 aprobado) |
| TRM | TRM-001 a TRM-018 y CTLG-TRM | business/terms/ | 0.1.0 | draft / stable según gate (G3) |
| BR | BR-001 a BR-017 y CTLG-BR | business/rules/ | 0.1.0 | stable (G4 aprobado) |
| IMD | IMD-001 | business/information-model/IMD-001-servicio-webdav.md | 0.1.0 | stable (G5 aprobado) |
| BSN | BSN-001 | business/scenarios/BSN-001-edicion-con-bloqueo.md | 0.1.0 | stable (G5 aprobado) |

`check_pack.py --workspace <raíz>`: 0 errores, 0 avisos, 64 documentos.

### 12.3 Matriz de trazabilidad BO → BCAP → BR → TRM → IMD/BSN
| BO | BCAP | BR | TRM | Uso en IMD-001 / BSN-001 |
|---|---|---|---|---|
| BO-001 (costes) | BCAP-004 | BR-008, BR-010, BR-013, BR-016, BR-017 | TRM-006, TRM-008 a TRM-010, TRM-011 | BR-016 (R-08, backend) |
| BO-002 (segmento empresarial) | BCAP-005 | BR-007, BR-013, BR-015, BR-017 | TRM-005, TRM-015 | BR-007 (R-07, cuota) |
| BO-003 (cumplimiento) | BCAP-003 | BR-003, BR-004, BR-010, BR-011, BR-012 | TRM-007, TRM-011, TRM-012, TRM-013 | BR-003, BR-004, BR-011 |
| BO-004 (sustituir FTP) | BCAP-001 | BR-001, BR-002, BR-005, BR-006, BR-009, BR-014 | TRM-001, TRM-003, TRM-004, TRM-005, TRM-014 | BR-001, BR-002, BR-005, BR-006 (IMD y BSN-001) |
| BO-005 (plazo de lanzamiento) | BCAP-001 (objetivo de programa) | sin BR propia | — | — |
| BO-006 (retención) | BCAP-006 | BR-008 (cuarentena) | — | — |

Conceptos nuevos del glosario: CLIENTE (TRM-016), DOCUMENTO (TRM-017) y PERMISO (TRM-018), aprobados en G3 y usados en IMD-001 y BSN-001.

### 12.4 Huecos detectados
- **Objetivo de programa:** BO-005 se asocia a BCAP-001 como capacidad de GA, sin BR propia (pendiente de confirmar por VP de Producto).
- **Capacidades con reglas:** BCAP-002 (BR-018, BR-019) y BCAP-006 (BR-008) ya tienen reglas asociadas.
- **Reglas sin escenario:** BR-012, BR-013 y BR-015 quedan excluidas explícitamente (§13). BR-008, BR-009, BR-010 y BR-014 tienen escenario en BSN-002 a BSN-005.
- **Reglas sin término en el glosario:** BR-008 (cuarentena), BR-009 (papelera) y BR-015 (facturación). La papelera está en V-07 del RCP sin término.
- **IMD-001 §4:** actualizado a TRM-016, TRM-017 y TRM-018 (lote 2026-12-14).
- **Enlaces:** `check_pack.py` no reporta enlaces rotos.

### 12.5 Preguntas abiertas y owners
| ID | Pregunta | Responsable | Prioridad | Origen |
|---|---|---|---|---|
| BOQ-01 a BOQ-11 | Ver §10. Tres bloqueantes: BOQ-09 (ya resuelta en Decisiones), BOQ-10 (resuelta), BOQ-11 (resuelta) | CFO, VP de Producto, CISO, Lead Architect, Support Manager | Alta/Media/Baja | BCP §10 |
| CNF-01 a CNF-08 | Conflictos entre fuentes (fechas, cifras de backend, retención de auditoría 10 o 12 años, usuarios concurrentes, fase de móvil) | Patrocinador del run | Alta | BCP §9 |
| BR-001 | Coexistencia de bloqueos: resuelta en IM-Q2 (no hay lectura compartida durante un exclusivo); validación técnica pendiente | Lead Architect | Alta | BR-001; IMD-001 IM-Q2 |
| BR-005 | Herencia de ACL: resuelta en IM-Q3 (opción a); validación técnica pendiente | Lead Architect | Alta | BR-005; IMD-001 IM-Q3 |
| BR-007 | Valor por defecto de la cuota (la asignación ya es por cliente) | VP de Producto | Media | BR-007; IMD-001 IM-Q4 |
| BR-002 / FR-3.1 | Límite de versiones: BR-002 dice 5 en MVP y 100 desde fase 2; FR-3.1 dice 100 | Product Manager | Alta | BSN-001 BSN-Q2 |
| BR-009 | Papelera y versiones | Product Manager | Media | G4 cierres |
| BR-010 | Regiones fuera de la UE para CCPA y LGPD, antes de GA | CISO | Media | G4 cierres |
| BR-011 | Lista de categorías PII y PHI, y proveedor de HSM | CISO; Lead Architect | Media | G4 cierres |
| TRM | Alta en CTLG-TRM de CLIENTE, DOCUMENTO y PERMISO: hecha en G3; falta actualizar IMD-001 §4 | Lead Architect | Baja | Hueco §12.4 |

### 12.6 Consumidores
`requirements-engineering`, `ux-ui-design`, `architecture-design`, `ddd-domain-design` y `data-modeling-database-design`.

### 12.7 Preparación
- **Resultado de `check_pack.py`:** 0 errores, 0 avisos.
- **Estado (readiness):** READY con riesgos aceptados: BO-005 sin BR propia; cifra del límite de tasa de BR-019 pendiente de Product Manager; pregunta de compliance en CNF-04 pendiente de confirmar; advertencia OKF de las BR.
- **Aprobación humana G6:** pendiente. No aprobada por el agente.

## 13. Decisiones de conflictos CNF y exclusiones (lote 2026-12-14)

| ID | Decisión | Efecto |
|---|---|---|
| CNF-04 | 12 años de retención de auditoría, de forma permanente. No se borra nunca; archivo en S3 Glacier a los 12 años | BR-003 reescrita en este lote |
| CNF-06 | 100K conexiones concurrentes es el requisito; 1M es horizonte de crecimiento | Confirma NFR-2.1 |
| CNF-08 | Fase móvil en enero de 2027 | Ver SRC-06 (fase 3, M12–18) |

Fuera de fase 1 o del MVP, documentado como exclusión: BR-012 (cifrado de extremo a extremo, TRM-013), BR-013 (atributo de calidad, ASR-001) y BR-015 (facturación, fase 2).
