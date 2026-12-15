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
| BO-001 | Reducir costes de infraestructura frente al sistema legado | Reducción de coste frente al legado: por definir → -30 %. Coste por GB/mes: por definir → < 0.15 USD | [BO-001](../objectives/BO-001-reducir-costes-infraestructura.md) |
| BO-002 | Crecer en el segmento empresarial | Clientes: por definir → 50 (año 1), 500 (año 2). ARR: por definir → 5 M USD (año 1), 50 M USD (año 2) | [BO-002](../objectives/BO-002-crecer-segmento-empresarial.md) |
| BO-003 | Cumplir requisitos regulatorios y de seguridad (SOC2, HIPAA, GDPR) | SOC2 Tipo II: por definir → obtenida en 18 meses (inicio por definir) | [BO-003](../objectives/BO-003-cumplimiento-regulatorio-soc2.md) |
| BO-004 | Sustituir el FTP legacy y reducir la fricción de integración | Despliegue de admin: por definir → < 2 h. Primera petición API: por definir → < 1 h | [BO-004](../objectives/BO-004-sustituir-ftp-reducir-friccion.md) |
| BO-005 | Lanzar el servicio en un plazo competitivo | Tiempo de salida: por definir → 12 meses | [BO-005](../objectives/BO-005-lanzamiento-plazo-competitivo.md) |
| BO-006 | Retener clientes y mantener la satisfacción | Churn anual: por definir → < 2 %. NPS: por definir → > 50 | [BO-006](../objectives/BO-006-retencion-satisfaccion.md) |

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
| BRISK-01 | Presión competitiva de Box y Dropbox, que exige salir al mercado en 12 meses | Por definir / Por definir | Por definir (no hay tratamiento en las fuentes) | SRC-03, L61 |
| BRISK-02 | Caída de un proveedor de almacenamiento | Media / Alta | Replicación multi-región y failover | SRC-07, L185 |
| BRISK-03 | Dependencia de AWS (vendor lock-in) | Media / Media | Estrategia multi-nube y migración documentada | SRC-07, L198 |
| BRISK-04 | Violación de cumplimiento por brechas de auditoría | Baja / Crítica | Verificaciones automatizadas de cumplimiento | SRC-07, L199 |
| BRISK-05 | Capacidad del equipo: 12 personas máximo y formación de 4 semanas por ingeniero | Por definir / Por definir | Contratación de consultor de 3 meses (SRC-04, L60) | SRC-03, L83; SRC-04, L59-60 |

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

## 10. Preguntas abiertas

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

## 11. Preparación

- **Estado:** READY, con riesgo aceptado por `human:ilver` en G1. El evaluador técnico dio `READY_WITH_OPEN_QUESTIONS` (CONDITIONAL). El contexto es sólido en problema, objetivos, restricciones y dependencias. Quedan abiertas las 11 preguntas BOQ-01 a BOQ-11, incluidas tres bloqueantes (BOQ-09, BOQ-10 y BOQ-11) y varias metas sin línea base. Esas preguntas se aceptan como riesgo y deben resolverse antes de que G2 y G4 den por cerradas las reglas dependientes.
- **Decisión humana requerida:** un humano autorizado debe revisar CNF-01 a CNF-08 y responder BOQ-01 a BOQ-11 antes de que G2 (STK y BCAP) y G4 (BR) puedan dar por cerradas las reglas dependientes de fechas, disponibilidad y compatibilidad legada.
