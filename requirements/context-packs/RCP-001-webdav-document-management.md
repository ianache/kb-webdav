---
type: RCP
id: "RCP-001"
title: "Requirements Context Pack — Servicio WebDAV de gestión documental (CloudVault)"
description: "Contexto de requisitos consolidado desde las 8 fuentes de raw_content (escenario greenfield, RUN-001 T01): alcance, registro de evidencia EVD, contradicciones, vacíos y preguntas abiertas para la aprobación humana de G1."
version: "0.7.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [requirements, webdav, document-management, context-pack]
product: "CLOUDVAULT"
pack: requirements-engineering
skill: af-evidence-context-designer
generated:
  by: "af-evidence-context-designer/0.11.0"
  at: "2026-12-13T23:12:30-05:00"
x-condition: null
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
  - id: "G0-EVD"
    resource: ".iap_kbm/requirements-engineering/runs/RUN-001/gates/G0/evidence/g0-scope-and-sources.md"
    title: "G0 — Alcance y fuentes (RUN-001), sha256 49c0c09b…"
related: []
---

# Requirements Context Pack

Este RCP es un **borrador publicable**: no está aprobado. Su aprobación corresponde a una persona autorizada en G1 (`approve-gate`). Las afirmaciones se clasifican como **Hecho** (declarado en una fuente), **Inferencia** (cálculo o deducción a partir de fuentes, indicada como tal), **Supuesto**, **Vacío** (no cubierto por ninguna fuente) o **Decisión humana** (pendiente de una persona).

## Alcance y fuentes

**Producto:** servicio WebDAV HTTP de gestión documental de CloudVault Inc. (To-Be), que sustituye el acceso FTP legacy y APIs propietarias (SRC-01).

**Escenario:** greenfield, según G0 de RUN-001. Este escenario choca con varios requisitos de compatibilidad con sistemas existentes; ver C-13.

**Consumidor:** `af-user-story-designer` (T02, G3) para historias y épicas, y el handoff hacia `architecture-design` RUN-001 (G6).

**Dentro del alcance de este RCP:** requisitos funcionales y no funcionales, criterios de éxito, restricciones, personas, casos de uso, integraciones declaradas y fases de crecimiento, conforme a las fuentes.

**Fuera del alcance de este RCP:**
- Línea base de negocio (BR, IMD, TRM, BCP, BO). La produce `business-knowledge`. No existe todavía para este proyecto (V-01).
- Decisiones de arquitectura (lenguajes, componentes, consenso Raft, etc.). Se registran como restricciones y referencias, no como requisitos (EVD-022, EVD-024).

**Dependencia y protocolo epistémico:** la línea base de negocio de `business-knowledge` (RUN-001) tiene G0–G6 aprobados por `human:ilver` el 2026-12-14: BCP-001, BO-001..BO-006, STK-001..012, BCAP-001..006, BR-001..019, IMD-001, BSN-001..005 y TRM-001..018 (CTLG-TRM). La versión 0.1.0 se construyó sin esa línea base y heredaba `x-condition: waived-upstream`; en la 0.2.0 esa dependencia queda cubierta y la marca se retira (`x-condition: null`). La aprobación de G2 en este run la hace una persona citando el handoff G6 de ese pack; este RCP no redefine esos documentos y los cita por ID.

**Inventario de fuentes (sha256 verificados contra G0 el 2026-12-13):**

| ID | Recurso | sha256 |
|---|---|---|
| SRC-01 | raw_content/01-PROBLEM_STATEMENT.md | ecaab397…ebdb36 |
| SRC-02 | raw_content/02-REQUIREMENTS.md | dbee5bf4…f034c79 |
| SRC-03 | raw_content/03-STAKEHOLDERS_CONTEXT.md | 89fa9c3d…101542e |
| SRC-04 | raw_content/04-ARCHITECTURAL_CONSTRAINTS.md | 4d426fd8…21399 |
| SRC-05 | raw_content/05-USE_CASES_SCENARIOS.md | ec29d54b…bf78e |
| SRC-06 | raw_content/06-ARCHITECTURE_VISION.md | 307fb5a0…248b |
| SRC-07 | raw_content/07-INTEGRATION_CONSIDERATIONS.md | fa080feb…83e7 |
| SRC-08 | raw_content/README.md | 14790a70…4a31 |

Los sha256 completos están en `.iap_kbm/requirements-engineering/runs/RUN-001/evidence/T01/source-inventory.json`.

## Registro de evidencia

Ubicación en la fuente: `§` indica sección del documento; `FR-x`, `NFR-x`, `DQR-x`, `CMP-x` son los identificadores propios de SRC-02.

| ID | Afirmación | Fuente y ubicación | Clasificación |
|---|---|---|---|
| EVD-001 | Clientes con FTP legacy: sin control de versiones ni acceso concurrente gestionado; APIs propietarias. | SRC-01 §Problem | Hecho |
| EVD-002 | Servicio WebDAV (RFC 4918) con seguridad empresarial, auditoría, integración de escritorio y Office, y compatibilidad con stores existentes. | SRC-01 §Opportunity | Hecho |
| EVD-003 | Usuarios objetivo: administradores empresariales, usuarios finales, operaciones TI y oficiales de cumplimiento. | SRC-01 §Target Users | Hecho |
| EVD-004 | Criterios de éxito declarados: 100K conexiones concurrentes, <100 ms de latencia, 99.95 % de disponibilidad, SOC2 Tipo II, edición Office en línea, auditoría completa. | SRC-01 §Success Criteria | Hecho (ver C-02, C-06, C-11) |
| EVD-005 | Restricciones: >20 backends de almacenamiento existentes, manejo estricto de PII/PHI, sincronización en tiempo real para equipos de 1000+ usuarios, latencia de borde <100 ms, presupuesto de 2.5 M$ en 24 meses. | SRC-01 §Constraints | Hecho (ver C-09) |
| EVD-006 | Protocolo: RFC 4918 sobre HTTP/1.1 y HTTP/2; operaciones MOVE, COPY, DELETE, MKCOL, PROPFIND, LOCK, UNLOCK; manejo de cabecera Depth; propiedades personalizadas. | SRC-02 FR-1.1–1.4 | Hecho |
| EVD-007 | Autenticación: Basic, Digest, OIDC, SAML2, OAuth2; MFA (TOTP, U2F); ACL de lectura, escritura, borrado, compartir y administración; tokens para API; timeout de sesión configurable. | SRC-02 FR-2.1–2.5 | Hecho |
| EVD-008 | Versionado: hasta 100 versiones por documento; rollback; comparación y diff; políticas de retención de 30 días y 1 año. | SRC-02 FR-3.1–3.4 | Hecho (ver C-08) |
| EVD-009 | Bloqueos: exclusivos (tokens W3C) y compartidos; auto-expiración a 24 h; cola justa; detección y prevención de deadlocks. | SRC-02 FR-4.1–4.5; SRC-05 Edge Case 1 | Hecho |
| EVD-010 | Almacenamiento: capa abstracta para S3, GCS, Azure Blob y NFS; failover entre 2 backends; compresión transparente para archivos >1 MB; retención configurable por nivel. | SRC-02 FR-5.1–5.4 | Hecho (ver C-09) |
| EVD-011 | Colaboración: indicadores de presencia, resolución de conflictos en ediciones simultáneas, comentarios y anotaciones, notificaciones por webhook. | SRC-02 FR-6.1–6.4 | Hecho |
| EVD-012 | Búsqueda: texto completo indexado, filtros por metadatos, fecha y propietario; colecciones guardadas. | SRC-02 FR-7.1–7.3 | Hecho |
| EVD-013 | Rendimiento: subida/descarga <2 s para 100 MB sobre 1 Mbps; PROPFIND <500 ms para 1000 ítems; latencia API p99 <100 ms intra-región; establecimiento de conexión <200 ms. | SRC-02 NFR-1.1–1.4 | Hecho (ver C-10, C-11) |
| EVD-014 | Escala: 100K conexiones concurrentes; 10K req/s por región; 1 exabyte total; 1M+ archivos por namespace de cliente. | SRC-02 NFR-2.1–2.4 | Hecho (ver C-12, C-14) |
| EVD-015 | Fiabilidad: 99.95 % de disponibilidad; RTO 15 min y RPO 5 min; failover automático a región secundaria; replicación 3 vías. | SRC-02 NFR-3.1–3.4 | Hecho (ver C-01, C-02) |
| EVD-016 | Seguridad: TLS 1.3 en tránsito; AES-256 en reposo; límites de tasa de 1000 req/min por usuario y 100K req/min global; protección DDoS; auditoría completa de operaciones; cumplimiento GDPR/HIPAA/SOC2. | SRC-02 NFR-4.1–4.6 | Hecho (ver C-03) |
| EVD-017 | Cumplimiento: SOC2 Tipo II; opciones de residencia de datos GDPR; disponibilidad de BAA para HIPAA; ISO 27001. | SRC-02 CMP-1–4 | Hecho |
| EVD-018 | Usabilidad: auto-sincronización de cliente de escritorio en ≤10 s; montaje sin configuración en Windows, Mac y Linux; apps móviles iOS y Android. | SRC-02 NFR-5.1–5.3 | Hecho |
| EVD-019 | Calidad de datos: consistencia eventual en ≤5 s; checksums en el almacenamiento completo; sin pérdida de datos ante fallo; metadatos de versión siempre consistentes. | SRC-02 DQR-1–4 | Hecho |
| EVD-020 | Personas y escenarios: Alice (administradora), Bob (usuario final), Carol (integradora API); UC-1 a UC-5; escenarios A–C; edge cases 1–4. | SRC-03 §Personas; SRC-05 | Hecho |
| EVD-021 | Métricas de negocio declaradas: 50 clientes año 1 y 500 año 2; ARR; churn <2 %; coste <0.15 $/GB/mes; NPS >50. | SRC-03 §KPIs | Hecho (no son requisitos funcionales; ver V-08) |
| EVD-022 | Restricciones técnicas declaradas: Go 1.21+ (backend); TypeScript/React (web); Swift y Kotlin (móvil); Python con pywebdav (escritorio); Kubernetes 1.27+; tamaño máximo por archivo 1 TB; datos UE en UE. | SRC-04 §Technical; §Storage | Hecho (decisiones de arquitectura; trasladar a architecture-design) |
| EVD-023 | Cronograma declarado: MVP junio 2024; beta jun–ago 2024; GA septiembre 2024; fase 2 diciembre 2024. | SRC-04 §Schedule; SRC-03 §Business Drivers | Hecho (fechas anteriores a la fecha del run; ver C-07) |
| EVD-024 | Arquitectura de referencia: 10 componentes (gateway, handler WebDAV, auth, lock manager con Raft, metadatos, abstracción de almacenamiento, versionado, auditoría, búsqueda, notificaciones) y flujos de escritura, lectura y búsqueda. | SRC-06 §Components; §Data Flow | Hecho (diseño de la fuente; no es requisito) |
| EVD-025 | Fases de crecimiento: F1 M0–6 (5 versiones por archivo); F2 M6–12 (multi-región, 100 versiones); F3 M12–18 (multi-cloud, app móvil, GraphQL); F4 M18+ (marketplace). | SRC-06 §Growth & Evolution | Hecho (ver C-07, C-08) |
| EVD-026 | Integraciones declaradas: IdP (AD, LDAP, Okta, Azure AD, Auth0) con sincronización cada 6 h; colas Kafka, RabbitMQ, Pub/Sub, SQS; observabilidad Prometheus/OpenTelemetry; facturación (Stripe, Zuora); correo (SendGrid, SES, Gmail API). | SRC-07 §Integration Points; SRC-04 §Monitoring | Hecho (alcance de facturación y correo no confirmado; V-04, V-05) |
| EVD-027 | Latencia de sincronización: en los escenarios de cliente móvil se espera sincronización en ≤30 s tras reconexión. | SRC-05 Scenario A | Hecho |
| EVD-028 | Un 99.95 % mensual (30 días) permite ≈21.6 min de caída; 43 min/mes corresponde a 99.9 %. | SRC-02 NFR-3.1; SRC-03 §Technical Metrics; SRC-07 §Reliability | Inferencia (cálculo de aritmética; ver C-02) |
| EVD-029 | 100 MB sobre 1 Mbps requiere ≈800 s en teoría, sin contar sobrecarga; el objetivo es <2 s. | SRC-02 NFR-1.1 | Inferencia (ver C-10) |
| EVD-030 | 100K req/min equivalen a ≈1 667 req/s globales, frente a 10K req/s por región declarados. | SRC-02 NFR-2.2, NFR-4.3 | Inferencia (ver C-03) |
| EVD-031 | Contradicciones heredadas de architecture-design (ACP-001) y registradas en G0: RTO/RPO, disponibilidad, límites de tasa, retención de auditoría, cifrado cliente frente a búsqueda, WOPI frente a WebDAV, fechas de hitos. | G0-EVD (sha256 49c0c09b…) | Hecho heredado (G0 aprobado por human:ilver) |

## Vacíos, contradicciones y preguntas

Esta sección recoge las contradicciones detectadas en las fuentes, los vacíos de cobertura y las preguntas abiertas. El estado actual de cada una está en las subsecciones de decisiones humanas.

### Contradicciones

Las contradicciones críticas (C-01, C-02, C-05, C-06, C-13) son bloqueos para G3: sin decisión humana, las historias y criterios de aceptación de esos temas no pueden considerarse verificables. Estado tras la revisión de 2026-12-14 en la sección "Decisiones humanas registradas" (2026-12-14). Solo **C-05** sigue crítica y abierta.

| ID | Descripción | Fuentes | Severidad |
|---|---|---|---|
| C-01 | RTO/RPO: 15 min / 5 min (RTO/RPO de NFR-3.2 y 04) frente a 60 s / 0 s (UC-4) y RPO 0 s (07). Hay además un MTTR de 15 min (07). | SRC-02 NFR-3.2; SRC-04 §HA; SRC-05 UC-4; SRC-07 §Reliability | Crítica |
| C-02 | Disponibilidad: 99.95 % en 01, 02, 03 y 07, pero el texto asocia 99.95 % con "43 min/mes" (esa cifra corresponde a 99.9 %; EVD-028). | SRC-01; SRC-02 NFR-3.1; SRC-03; SRC-07 | Crítica |
| C-03 | Límites de tasa: 1000 req/min por usuario y 100K req/min global (NFR-4.3) frente a 10K req/s por región (NFR-2.2) y 1M req/s global con token bucket (04). 100K req/min ≈ 1 667 req/s (EVD-030). | SRC-02 NFR-2.2, NFR-4.3; SRC-04 §Scaling | Alta |
| C-04 | Retención de auditoría: 12 años (04 §Security) frente a 10 años (04 §Data Retention; 06 Componente 8; 07). | SRC-04; SRC-06; SRC-07 | Alta |
| C-05 | Cifrado en cliente (cada fragmento cifrado antes de transmitir, SRC-05 Scenario B) frente a búsqueda de texto completo (FR-7.1), diff de versiones (FR-3.3) y compresión en servidor (FR-5.3). Estas operaciones requieren acceder al contenido en claro. | SRC-05 Scenario B; SRC-02 FR-3.3, FR-5.3, FR-7.1; SRC-06 Search Service | Crítica |
| C-06 | Edición Office en línea: el criterio de éxito exige "Microsoft Office online editing" (SRC-01) y UC-2 lo atribuye a OneDrive/Office 365. El protocolo declarado es WebDAV (FR-1). G0 registra este punto como WOPI frente a WebDAV. Las fuentes no especifican el mecanismo. | SRC-01 §Success Criteria; SRC-05 UC-2; SRC-02 FR-1; G0-EVD | Crítica |
| C-07 | Horizonte temporal: fechas absolutas de 2024 (SRC-01 "2024 Q1 + 24 meses", 03 "Q1–Q4 2024", 04 "junio/septiembre/diciembre 2024") frente a hitos relativos M6/M12/M18 (06) y trimestres (07). La fecha de este run es 2026-12-13, así que las fechas absolutas ya han vencido. | SRC-01; SRC-03; SRC-04 §Schedule; SRC-06; SRC-07 | Alta |
| C-08 | Alcance por fase: versionado de 100 versiones (FR-3.1) frente a 5 versiones en la fase 1 (06). Móvil en fase 2 (04, dic 2024), fase 3 (06) y año 2 (07). | SRC-02 FR-3.1; SRC-04 §Phase 2; SRC-06 §Growth; SRC-07 §Roadmap | Media |
| C-09 | Número de backends: "más de 20" (SRC-01) frente a 5 tipos enumerados (S3, GCS, Azure Blob, NFS, MinIO; SRC-02 FR-5.1, SRC-04). | SRC-01 §Constraints; SRC-02 FR-5.1; SRC-04 §Storage | Media |
| C-10 | Objetivo de rendimiento físicamente inalcanzable: 100 MB en <2 s sobre 1 Mbps (NFR-1.1). Requiere ≈800 s en teoría (EVD-029). Usuarios móviles con 1–5 Mbps (SRC-05 Scenario A) tampoco lo cumplirían. | SRC-02 NFR-1.1; SRC-05 Scenario A | Alta |
| C-11 | Latencia p99: <100 ms intra-región (NFR-1.3, 03) frente a p95 <100 ms y p99 <200 ms (07). | SRC-02 NFR-1.3; SRC-03 §Technical Metrics; SRC-07 §Performance | Media |
| C-12 | Escala de objetos: 1M+ archivos por namespace (NFR-2.4) frente a 1 000 millones por namespace (04 §Storage) y 1 000 millones de archivos por cliente (07). | SRC-02 NFR-2.4; SRC-04 §Storage; SRC-07 §Scalability | Alta |
| C-13 | Escenario: G0 declara greenfield ("sin sistema en operación"), pero las fuentes exigen compatibilidad con stores existentes (SRC-01 "backward compatibility"), backend de 10+ años (SRC-03) y legado Oracle 11g y PostgreSQL 9.6 (SRC-04). | G0-EVD; SRC-01 §Opportunity; SRC-03 §Technology Constraints; SRC-04 §Integration | Crítica (decisión humana D-01) |
| C-14 | Usuarios concurrentes: 100K+ (SRC-01), 100K conexiones (NFR-2.1), 1M concurrentes (SRC-07 §Scalability). | SRC-01; SRC-02 NFR-2.1; SRC-07 §Scalability | Alta |

### Vacíos (no cubiertos por ninguna fuente de requisitos)

- **V-01** Línea base de negocio: **cerrado en 0.2.0.** `business-knowledge` RUN-001 tiene BR, IMD y TRM aprobados (ver Alcance). Queda pendiente la aprobación de G2 en este run.
- **V-02** Owner del RCP: se usa `human:ilver` de forma provisional, porque las fuentes no identifican un responsable. Confirmar.
- **V-03** Cuotas de almacenamiento: solo aparecen en SRC-05 Edge Case 2 (límite de 50 GB, respuesta 507). Ningún requisito de SRC-02 las define.
- **V-04** Facturación (medición, facturas, Stripe/Zuora; SRC-07). No aparece en SRC-02. Alcance sin confirmar.
- **V-05** Notificaciones por correo transaccional y boletines (SRC-07). No aparecen en SRC-02. Alcance sin confirmar.
- **V-06** Integración con IdP: sincronización de directorio cada 6 h, caché de credenciales de hasta 1 h si el IdP cae (SRC-07). SRC-02 no lo especifica.
- **V-07** Papelera con recuperación de 30 días (SRC-04 §Data Retention). No hay requisito funcional correspondiente.
- **V-08** Coste objetivo de 0.15 $/GB/mes (SRC-03 §Technical Metrics). Es un objetivo de negocio, no un requisito verificable.
- **V-09** Modo offline y sincronización diferida de clientes: descrito en SRC-05 Scenario A, sin requisito en SRC-02.
- **V-10** Criterio de resolución de conflictos no definido: FR-6.2 pide resolución, SRC-05 Edge Case 4 pide last-writer-wins con ventana de 5 s y registro para resolución manual. Falta el criterio aceptado.
- **V-11** Ventanas de retención de versiones: FR-3.4 ofrece opciones de 30 días y 1 año sin definir cuál aplica por defecto.
- **V-12** Requisitos de accesibilidad y de idioma: no aparecen en ninguna fuente.

### Preguntas abiertas

| ID | Pregunta | Dueño sugerido (según fuentes) | Tipo |
|---|---|---|---|
| Q-01 (D-01) | ¿Es el escenario greenfield o brownfield? Si hay compatibilidad obligatoria con stores y sistemas legados, el escenario cambia y G0 debe reabrirse. | Persona aprobadora del run | Decisión humana |
| Q-02 | ¿Cuáles son los objetivos vinculantes de RTO, RPO y disponibilidad (C-01, C-02)? | Lead Architect y CISO (SRC-03) | Decisión humana |
| Q-03 | ¿Qué límites de tasa son vinculantes, por usuario, por región y globales (C-03)? | Lead Architect | Decisión humana |
| Q-04 | ¿Cuál es la retención obligatoria de auditoría, 10 o 12 años (C-04)? | Compliance Officer / CISO | Decisión humana |
| Q-05 | ¿Qué operaciones se permiten sobre contenido cifrado en cliente y cuáles requieren acceso en claro (C-05)? ¿Qué datos quedan cifrados en cliente? | CISO y Lead Architect | Decisión humana. **Respondida en 0.3.0** (ver decisiones 2026-12-14). |
| Q-06 | ¿WebDAV basta para la edición Office en línea, o se requiere WOPI u otro mecanismo (C-06)? | VP Product y Product Manager | Decisión humana |
| Q-07 | ¿Qué calendario es vigente, dado que las fechas de 2024 ya han pasado (C-07)? | VP Product | Decisión humana |
| Q-08 | ¿Qué funcionalidades pertenecen a cada fase (versiones, móvil, búsqueda) (C-08)? | Product Manager | Decisión humana |
| Q-09 | ¿Cuántos backends y de qué tipos deben soportarse en la fase inicial (C-09)? | Lead Architect | Decisión humana |
| Q-10 | ¿Qué objetivo de tiempo de subida aplica a conexiones de 1 Mbps (C-10)? | Product Manager | Decisión humana |
| Q-11 | ¿Qué percentil de latencia es el objetivo (p95 o p99) y con qué valor (C-11)? | Engineering Lead | Decisión humana |
| Q-12 | ¿Cuál es la escala real de archivos por namespace y de usuarios concurrentes (C-12, C-14)? | Lead Architect | Decisión humana |
| Q-13 | ¿Entran en alcance la facturación (V-04), el correo transaccional (V-05), la sincronización con IdP (V-06) y las cuotas (V-03)? | Product Manager | Decisión humana |
| Q-14 | ¿Debe existir modo offline (V-09) y qué criterio de resolución de conflictos se acepta (V-10)? | Product Manager | Decisión humana |
| Q-15 | ¿Quién es el responsable (owner) de este RCP (V-02)? | Persona aprobadora | Decisión humana |

## Decisiones humanas registradas (2026-12-13)

Respuestas de `human:ilver` a las preguntas de la línea base de negocio (`business/context-packs/BCP-001`, BOQ-01 a BOQ-11). Resuelven parcialmente las preguntas de este RCP.

| Pregunta RCP | Decisión | Contradicción o vacío afectado |
|---|---|---|
| Q-01 (D-01) | Escenario greenfield con integración de stores legados (BOQ-09) | C-13 resuelta |
| Q-02 | 99.95 % de disponibilidad, RTO 15 min y RPO 5 min (BOQ-11) | C-01 y C-02 resueltas; la cifra de 43 min/mes se corrige a unos 21.6 min/mes (EVD-028) |
| Q-06 | WebDAV para acceso de escritorio y WOPI para edición en línea de Office (BOQ-10) | C-06 resuelta; WOPI es un componente no descrito en las fuentes |
| Q-07 | GA = aprobación de G1 + 12 meses (BOQ-06); se descarta la GA de septiembre de 2024 | C-07 resuelta en lo relativo a la GA |
| Q-08 | Fase 1 incluye modo offline y correo transaccional; facturación fuera (BOQ-08) | V-04 y V-05 resueltos; V-09 resuelto |
| Q-13 | Alcance de facturación, correo y offline según BOQ-08 | V-04, V-05, V-09 |
| Q-04 | No respondida en el negocio: retención de auditoría 10 o 12 años (C-04) | C-04 abierta |
| Q-05 | No respondida: cifrado en cliente frente a búsqueda, diff y compresión (C-05) | C-05 abierta; bloquea la promoción |
| Q-09, Q-10, Q-11, Q-12, Q-14, Q-15 | Sin cubrir por las preguntas de negocio | Siguen abiertas |

**Efecto en readiness (2026-12-13):** tras estas decisiones, C-01, C-02, C-06 y C-13 quedan resueltas. Sigue abierta C-05 (cifrado en cliente frente a búsqueda y compresión en servidor), que requiere decisión del CISO y del Lead Architect. Readiness sigue en **NOT_READY** hasta resolver C-05.

## Decisiones humanas registradas (2026-12-14)

Decisiones de `human:ilver` registradas en `business-knowledge/RUN-001/decisiones-humanas-CNF.md`. Se aplican a este RCP en la versión 0.2.0.

| Decisión | Contenido | Efecto en este RCP |
|---|---|---|
| CNF-04 | Retención de auditoría de 12 años, permanente; los registros no se borran. | C-04 resuelta. Reemplaza la política de 10 años (SRC-04 §Data Retention; SRC-06; SRC-07). BR-003 ya refleja archivo permanente sin borrado. |
| CNF-06 | 100K conexiones concurrentes es el requisito; 1M queda como horizonte de crecimiento. | C-14 resuelta. Afecta a NFR-2.1 y SRC-07 §Scalability. Q-12 cubre solo la concurrencia; la escala por namespace (C-12) sigue abierta. |
| CNF-08 | Fase móvil en enero de 2027 (aprox. mes 13 desde G1 de 2026-12-13, dentro de la ventana M12–18 de SRC-06). | C-08 resuelta en lo relativo a la fase móvil. Sigue abierta la discrepancia de versiones (100 frente a 5; FR-3.1 frente a SRC-06 §Growth). |

**Estado de contradicciones y preguntas tras 0.2.0:**

| ID | Estado | Motivo |
|---|---|---|
| C-01, C-02 | Resuelta | RTO 15 min, RPO 5 min, disponibilidad 99.95 % (BOQ-11). Ver EVD-028: 21.6 min/mes. |
| C-04 | Resuelta | CNF-04. |
| C-06 | Resuelta | WebDAV para escritorio; WOPI para Office en línea (BOQ-10). WOPI no está en las fuentes. |
| C-07 | Resuelta en GA | GA = G1 + 12 meses (BOQ-06). |
| C-08 | Parcial | Móvil resuelta por CNF-08. Versiones (100 frente a 5) abiertas. |
| C-13 | Resuelta | Greenfield con integración de stores legados (BOQ-09). |
| C-14 | Resuelta | CNF-06. |
| C-05 | Resuelta (0.3.0) | Decisión A de human:ilver: cifrado en servidor con HSM y CMK por cliente en el MVP; E2E en cliente como opción futura (M12+) para datos marcados, sin búsqueda, diff ni compresión en servidor. Ver "Decisiones humanas registradas (2026-12-14, C-05)". |
| C-03, C-09, C-10, C-11, C-12 | Abiertas, alta/media | Sin decisión registrada. Q-03, Q-09, Q-10, Q-11, Q-12. |
| Q-04 | Resuelta | CNF-04. |
| Q-09, Q-12 (escala por namespace), Q-14, Q-15 | Abiertas | Sin cubrir. |

**Efecto en readiness (0.2.0):** quedan resueltas C-01, C-02, C-04, C-06, C-13 y C-14. Queda abierta C-05, que bloquea G1. Readiness técnico sigue en **NOT_READY** hasta resolver C-05. Las pendientes de severidad alta (C-03, C-10, C-12) no bloquean G1, pero sí las historias y criterios que dependen de ellas (G3).

## Decisiones humanas registradas (2026-12-14, C-05)

Decisión de `human:ilver` sobre C-05 (cifrado en cliente frente a búsqueda, diff y compresión en servidor). Coincide con la decisión ya registrada en `business-knowledge` RUN-001 (G3, evidencia `decisiones-contradicciones-G3.md`), con BR-012 (`stable`) y con ASR-003 (decisión G2 bifurcada).

- **Decisión:** en el MVP (M6–M9), el contenido se cifra en servidor con HSM y CMK por cliente (ADR-004 O-1; CLAUDE.md D-09). El cifrado de extremo a extremo en cliente queda como opción futura (M12+) solo para datos marcados de cliente, sin búsqueda, diff ni compresión en servidor sobre esos datos.
- **Consecuencia para requisitos:** FR-3.3 (diff), FR-5.3 (compresión transparente) y FR-7.1 (búsqueda de texto completo) aplican al contenido en claro del MVP. No aplican a contenido cifrado en cliente en el MVP.
- **Pendiente de confirmación formal:** VP-01 de ADR-004 (lugar del cifrado) sigue en `draft`. Su aceptación por el arquitecto líder no bloquea este RCP.
- **Decisión aún abierta:** qué datos quedan marcados para E2E en M12+ (depende de la clasificación de TRM-012). No bloquea el MVP.

## Decisiones humanas registradas (2026-12-14, cierre de preguntas)

Confirmadas por `human:ilver` sobre las respuestas candidatas del análisis de question-resolver. Aplican a la versión 0.4.0.

| Pregunta | Decisión | Efecto en el RCP |
|---|---|---|
| Q-03 / C-03 | Límite de tasa: 1.000 peticiones/min por usuario y 100.000/min globales (NFR-4.3, BR-019). Capacidad por región: 10.000 req/s (ASR-002, QA-05). | C-03 resuelta. BR-019 debe actualizar su cifra; pendiente de nueva aprobación de ese documento. |
| Q-07 / C-07 | GA = aprobación de G1 + 12 meses (BOQ-06). | C-07 resuelta. Los hitos M6/M9/M12 de ASR y ADR quedan obsoletos y deben reescribirse. |
| Q-08 / C-08 | Versiones: 5 en el MVP y 100 desde la fase 2 (BR-002). Móvil: enero de 2027 (CNF-08). | C-08 resuelta. |
| Q-09 / C-09 | 5 tipos de backend: S3, GCS, Azure Blob, NFS y MinIO. Las más de 20 existentes son instancias configuradas. Oracle 11g y PostgreSQL 9.6 son integración (BR-016). | C-09 resuelta. |
| Q-10 / C-10 | Se elimina el objetivo de 100 MB en menos de 2 s sobre 1 Mbps (NFR-1.1). Subidas reanudables con HTTP Range (D-08). El objetivo de transferencia se expresa como rendimiento frente al ancho de banda disponible. | C-10 resuelta. NFR-1.1 queda reemplazado por este criterio. |
| Q-11 / C-11 | Latencia p99 menor de 100 ms intra-región (ASR-002). | C-11 resuelta. |
| Q-12 / C-12, C-14 | Por namespace: 1M de archivos en el MVP, con techo de 1.000 M (BR-017). Concurrencia: 100K en el MVP y 1M como horizonte (CNF-06). | C-12 y C-14 resueltas. |
| Q-14 / V-09, V-10 | Modo offline en la fase 1 (BR-015). Ante una edición concurrente se conservan ambas versiones como copias en conflicto, sin pérdida de datos (ADR-001). Se descarta el last-writer-wins de 5 s de SRC-05 Edge Case 4. | V-09 y V-10 resueltas. Contradicción con ADR-001 resuelta a favor de ADR-001. |
| Q-15 / V-02 | Owner del RCP: `human:ilver`. | V-02 resuelta. |
| V-07 | Papelera de 30 días antes del borrado definitivo (BR-009). | Resuelta. |
| Q-02 (corrección) | Disponibilidad: MVP 99.9 % (unos 43 min/mes); GA 99.95 % (unos 21.6 min/mes) (BR-013, ASR-001). La lectura de la versión 0.2.0 que fijaba 99.95 % para el MVP queda corregida. | C-02 corregida. |

**Pendientes tras 0.4.0:**
- **V-11 resuelta:** ventana de retención de versiones de 1 año (decisión de `human:ilver`, 2026-12-14). Cierra PR-01 de la historia de versiones.
- **V-03 resuelta:** cuota por defecto de 50 GB por cliente (decisión de `human:ilver`, 2026-12-14; valor por defecto de IM-Q4 de [IMD-001](../business/information-model/IMD-001-servicio-webdav.md)). Cierra PR-01 de la historia de cuota (RCP-001-US-005). [BR-007](../business/rules/BR-007.md) debe actualizarse con este valor y requiere nueva aprobación, porque está en `stable`.
- **V-06:** sincronización con el proveedor de identidad cada 6 h (SRC-07). Sin decisión en la KB.
- **V-08:** coste de 0.15 $/GB/mes. Tratado como KPI de negocio, no como requisito verificable.
- **V-12:** accesibilidad e idioma. Sin fuente; pendiente de decidir si queda fuera de alcance.

## Decisiones humanas registradas (2026-12-14, autenticación de US-001)

Decididas por `human:ilver` al resolver PR-01 y PR-02 de [RCP-001-US-001](user-stories/RCP-001-US-001.md). Aplican a la versión 0.5.0.

| Pregunta | Decisión | Efecto en el RCP |
|---|---|---|
| PR-01 (US-001) | El timeout de inactividad de sesión es configurable por cliente, con valor por defecto de 1 hora (FR-2.4, EVD-007). | Cierra el valor por defecto que EVD-007 dejaba sin fijar. |
| PR-02 (US-001) | El MFA (TOTP o U2F, FR-2.5) es obligatorio en el alta de cada cliente de escritorio, según la opción O-2 de ADR-003. | Sustituye la lectura de FR-2.5 como soporte opcional. ADR-003 sigue en borrador hasta G3; T-01 (SSO con MFA en clientes nativos) sigue sin verificar. |

## Decisiones humanas registradas (2026-12-14, historias US-002 a US-014)

Decididas por `human:ilver` al resolver las preguntas abiertas de las historias (ver `user-stories/`). Aplican a la versión 0.6.0. Las historias y el RCP no cambian otros requisitos.

| Historia | Decisión | Efecto en el RCP |
|---|---|---|
| US-002 | Mapa de permisos por operación: GET y PROPFIND exigen lectura; PUT, MKCOL, MOVE y COPY, escritura; DELETE, borrado; compartir y administración según la operación. | Concreta EVD-007 (los cinco permisos) sin mapa explícito en el RCP. Validación técnica pendiente del Lead Architect. |
| US-003 | Si el proveedor de identidad cae, la caché de credenciales de 60 min aplica también a la revocación. En operación normal la revocación se aplica en 5 min. | Confirma BR-006 y C-13. |
| US-004 | PUT es la subida y GET la descarga. | Se incorporan a la enumeración de operaciones de FR-1.1 en el RCP. |
| US-005 | La cuota cuenta solo los documentos actuales, no sus versiones anteriores. | Precisa el uso de cuota de IMD-001. |
| US-008 | El keepalive no extiende las 24 h del bloqueo exclusivo (FR-4.3). | Aclara EVD-007 y FR-4.3. CLAUDE.md del proyecto contradice este punto y debe corregirse. |
| US-009 | Un bloqueo compartido no impide escrituras de usuarios que no lo tienen; solo el exclusivo impide escrituras de otros (BR-001). | Concreta IM-Q2. |
| US-010 | Restaurar desde la papelera exige el mismo permiso que eliminar (borrado). | Concreta BSN-003. |
| US-011 | Las lecturas (descargas) generan registro de auditoría en el MVP. Si el registro no puede escribirse, la operación se rechaza. | Confirma ASR-003 QA-05, BR-004 y C-12. ADR-005 O-4 queda en contradicción y debe corregirse. |
| US-013 | La rotación anual de claves forma parte del MVP. | Añade la rotación al alcance de PII y PHI (ADR-004, borrador). |
| US-014 | Límite de tasa rechazado con 429 Too Many Requests y cabecera Retry-After. | Completa BR-019 con el código de respuesta. |

**Pendientes que no cierran aquí:**
- US-012 PR-02: tiempo de recuperación de Glacier. Decisión de producto.
- US-013 PR-01: lista de datos PII y PHI. Decisión del CISO.
- Documentos `stable` que requieren nueva aprobación: BR-007 (cuota 50 GB), BR-019 (límites y código 429) e IMD-001 sección 6 (conservación permanente).

## Decisiones humanas registradas (2026-12-14, PHI y resoluciones de US-011 a US-013)

Decididas por `human:ilver`. Aplican a la versión 0.7.0.

| Pregunta | Decisión | Efecto en el RCP |
|---|---|---|
| PHI (US-013 PR-01, BOQ-04) | En el MVP se clasifica como PII lo que define GDPR. PHI (datos de salud, HIPAA) queda para la fase 2. | Los requisitos de cifrado con HSM de US-013 se aplican en el MVP a PII. Los de PHI pasan a la fase 2. Requiere que el CISO confirme la lista de categorías PII. |
| Auditoría de lecturas (ADR-005 O-4) | Las lecturas se auditan en el MVP. | Confirma lo ya recogido en US-011 y ASR-003 QA-05. |
| Glacier (US-012 PR-02) | La recuperación de un registro archivado se completa en 24 horas. | Fija el plazo de consulta de auditoría de archivo. |
| Conservación (BR-003, CNF-04, ASR-003) | 12 años, conservación permanente, sin borrado y sin configuración por cliente. | Confirma CNF-04 y retira "configurable por cliente" de ASR-003. |

**Pendiente:** ASR-003 sigue tratando HIPAA como valor por defecto del MVP, mientras BOQ-04 lo aplaza a la fase 2. Hay que resolver la contradicción antes de G3.

## Trazabilidad

**Handoff para la siguiente tarea (T02, G3):**

- IDs de artefactos: `RCP-001`. Las historias y épicas se emitirán como `RCP-001-US-NNN` y `RCP-001-EPC-NNN`. No se han asignado IDs de US todavía.
- Evidencia: EVD-001 a EVD-031; registro en `.iap_kbm/requirements-engineering/runs/RUN-001/evidence/T01/evidence-register.json`.
- Fuentes: SRC-01 a SRC-08 y G0-EVD (inventario en `.../evidence/T01/source-inventory.json`).
- Versión del RCP: 0.7.0 (borrador). Cambios: PHI en fase 2 y PII según GDPR en el MVP; auditoría de lecturas; Glacier en 24 horas; conservación sin configuración por cliente. Antes, 0.6.0: decisiones de las historias US-002 a US-014 (permisos por operación, PUT y GET, cuota sin versiones, keepalive, bloqueos, papelera, auditoría de lecturas, rotación de claves, 429); decisiones de autenticación PR-01 y PR-02 de US-001 (timeout configurable con 1 h por defecto; MFA obligatorio en el alta); cierre de Q-03, Q-07 a Q-12, Q-14, Q-15, V-02, V-07, V-09 y V-10 (decisiones de 2026-12-14); corrección de C-02 para el MVP; los cambios anteriores siguen vigentes: decisiones CNF-04, CNF-06 y CNF-08 aplicadas; decisión C-05 (A) aplicada; contradicciones C-01, C-02, C-04, C-05, C-06, C-07 (GA), C-08 (móvil), C-13 y C-14 resueltas; retirada `x-condition: waived-upstream`.
- Dependencias: G2 de este run pendiente de aprobación humana citando el handoff G6 de `business-knowledge` RUN-001 (aprobado 2026-12-14); V-01 cerrado.
- Contradicciones críticas abiertas: ninguna. Quedan abiertas las de severidad alta C-03, C-10 y C-12, y las medias C-09 y C-11, sin decisión registrada.
- Estado de gate: G1 pendiente de aprobación humana. Readiness técnico: **READY** (las críticas están resueltas; las altas se listan como pendientes, no bloqueantes para G1).

**Relación entre preguntas y fuentes:** cada pregunta Q-NN cita sus contradicciones (C-NN) o vacíos (V-NN). Cada contradicción cita las fuentes y ubicaciones de la tabla de evidencia.
