---
type: ACP
id: "CVWD-ACP-001"
title: "Contexto de arquitectura — Servicio WebDAV de gestión documental"
description: "Contexto, evidencia, restricciones, contradicciones y preguntas abiertas para diseñar el servicio WebDAV de CloudVault."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, context, webdav]
product: "CVWD"
pack: architecture-design
skill: architecture-context-and-evidence-designer
generated:
  by: "architecture-context-and-evidence-designer/0.4.0"
  at: "2026-12-13T18:38:24-05:00"
sources:
  - id: s01
    resource: raw_content/01-PROBLEM_STATEMENT.md
  - id: s02
    resource: raw_content/02-REQUIREMENTS.md
  - id: s03
    resource: raw_content/03-STAKEHOLDERS_CONTEXT.md
  - id: s04
    resource: raw_content/04-ARCHITECTURAL_CONSTRAINTS.md
  - id: s05
    resource: raw_content/05-USE_CASES_SCENARIOS.md
  - id: s06
    resource: raw_content/06-ARCHITECTURE_VISION.md
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
  - id: s08
    resource: raw_content/README.md
related: ["CVWD-C4-001"]
---

# Objetivo

Dar al diseño de ASR y solución (G2) una base única y trazable. Vista asociada: [CVWD-C4-001](../views/c4/c4-001-system-context.md).

Clasificación usada: **FACT** (está escrito en una fuente), **INFERENCE** (deducido; el conocimiento externo a las fuentes queda marcado "por verificar"), **ASSUMPTION** (se toma como cierto para avanzar), **UNKNOWN** (falta).

Los plazos se expresan como meses desde el inicio del proyecto (M0), por decisión de `human:ilver` en G0.

# Evidencia y procedencia

## Problema y drivers (FACT)

- CloudVault atiende a más de 50 clientes empresariales con FTP heredado y protocolos propietarios: sin versionado ni control de concurrencia, con integración costosa y soporte caro.[^s01]
- Se busca un servicio WebDAV estándar, con integración nativa en Windows, macOS, Linux y Office, seguridad empresarial y auditoría.[^s01]
- Drivers: presión competitiva (lanzar en 12 meses), 3 ventas pendientes de soporte WebDAV, HIPAA/GDPR como apertura de mercado y reducción de 30 % del costo de infraestructura.[^s03]

## Actores

| Actor | Necesidad | Fuente |
|---|---|---|
| Administrador empresarial | ACL, SSO, auditoría, despliegue en menos de 2 h | s03, s05 UC-1 |
| Usuario final | Montar como unidad, sin conexión, sincronización | s03, s05 UC-2 |
| Desarrollador integrador | API REST, tokens, webhooks | s03, s05 UC-3 |
| Oficial de cumplimiento | Consultar y exportar auditoría firmada | s05 UC-5 |
| Operaciones / DevOps | Conmutación por fallo, monitoreo | s05 UC-4 |

Interesados de decisión: VP de Producto (plazo), CFO (costo), CISO (zero-trust, SOC2 en M18), arquitecto líder, líder de ingeniería (12 personas).[^s03]

## As-Is

FACT: FTP heredado, APIs propietarias, un almacenamiento de más de 10 años que debe seguir soportado y bases Oracle 11g y PostgreSQL 9.6 a integrar.[^s01][^s03][^s04]

UNKNOWN: topología, volúmenes, contratos, datos y código de lo actual. No se entregó baseline, por lo que no se reconstruye arquitectura As-Is.

## Restricciones declaradas (FACT)

| ID | Restricción | Fuente |
|---|---|---|
| R-01 | Go (backend), TypeScript/React (web), Swift y Kotlin (móvil), Python (escritorio) | s04 |
| R-02 | Kubernetes; Docker Compose y Helm para on-premise | s04 |
| R-03 | AWS primario; GCP secundario; Azure terciario | s04 |
| R-04 | S3, GCS, Azure Blob, NFS, MinIO | s04 |
| R-05 | Istio/Envoy, sin gateway propio; Prometheus/Grafana; Vault; HSM para claves de PII/PHI | s04 |
| R-06 | Residencia UE (GDPR), CCPA, LGPD; HIPAA; SOC2; ITAR/EAR; FedRAMP en hoja de ruta | s04 |
| R-07 | Presupuesto: USD 2.5M de capital en 24 meses y USD 500K/año de nube; máximo 12 personas más contratistas | s03 |
| R-08 | Cobertura de pruebas >80 %; 2 aprobaciones de revisión; migraciones sin caída | s04 |

## Drivers de calidad candidatos

Se formalizan como ASR en G2. Donde hay dos valores, ninguno queda elegido.

| Atributo | Valor en fuentes | Conflicto |
|---|---|---|
| Disponibilidad | 99.95 % | C-04 |
| Recuperación | RTO 15 min / RPO 5 min, o RTO 60 s / RPO 0 | C-02 |
| Latencia | <100 ms (p99 o p95); PROPFIND de 1000 ítems <500 ms | C-08 |
| Concurrencia y carga | 100K conexiones; 10K req/s por región | C-05, C-07 |
| Consistencia | Fuerte en metadatos y locks; contenido eventual ≤5 s | C-11 |
| Seguridad | TLS 1.3, AES-256, MFA, ACL finas, auditoría inmutable | C-12, C-13 |
| Retención de auditoría | 10 o 12 años | C-06 |

## Plazos relativos

| Hito | Mes | Fuente |
|---|---|---|
| MVP (WebDAV, autenticación, versionado) | M6 | s04, s06 |
| Beta | M7–M9 (derivado) | s04 |
| Disponibilidad general | M9 (derivado) | s04 |
| Búsqueda, colaboración, móvil | M12 | s04 |
| Presión de mercado | M12 | s03 |
| SOC2 | M18 | s03 |
| Fin de presupuesto | M24 | s03 |

# Análisis y decisiones

No se toma ninguna decisión de arquitectura en este documento. Las decisiones del README y la visión de `06` son propuestas.[^s06][^s08]

## Candidatos a decisión (para G2 y G3)

| ID | Pregunta | Propuesta en fuentes |
|---|---|---|
| D-01 | ¿Cómo se abstrae el almacenamiento multinube? | Adaptadores |
| D-02 | ¿Qué lenguaje en backend? | Go |
| D-03 | ¿Qué orquestación y malla? | Kubernetes, Istio |
| D-04 | ¿Qué modelo de consistencia y topología multirregión? | Fuerte en metadatos, eventual en contenido |
| D-05 | ¿Cómo se garantiza la auditoría? | Event sourcing, Kafka |
| D-06 | ¿Cómo se coordinan los locks? | Raft |
| D-07 | ¿Cómo se autentican los clientes WebDAV nativos con SSO y MFA? | Sin propuesta |
| D-08 | ¿Cómo se hacen cargas reanudables sobre WebDAV? | Sin propuesta |
| D-09 | ¿Dónde se cifra? | Sin propuesta coherente (C-09) |

## Impacto del alcance

INFERENCE: el plan de una sola región en M6 (s06) no sostiene por sí solo el 99.95 % ni la conmutación por fallo exigidos, mientras la disponibilidad general es en M9 y la multirregión ocupa M6–M12. Hay que definir qué SLA aplica en cada fase.

## Riesgos técnicos detectados por la revisión crítica

INFERENCE a partir de conocimiento de protocolos y productos; **no está en las fuentes y debe verificarse** con prueba de concepto o documentación del proveedor antes de usarse en un ADR.

| ID | Riesgo | Afecta |
|---|---|---|
| T-01 | Los clientes WebDAV nativos (Windows, Finder) no completan flujos OIDC/SAML interactivos; "montar sin configuración" con SSO y MFA puede no ser posible | FR-2.1, FR-2.5, NFR-5.2 |
| T-02 | El cliente WebDAV de Windows limita por defecto el tamaño de archivo descargable (del orden de 50 MB, ampliable hasta unos 4 GB) | Máximo de 1 TB, NFR-5.2 |
| T-03 | RFC 4918 no define cargas reanudables ni cola de locks; un lock en conflicto se rechaza. Ambas requieren extensiones propias | Escenarios A y B, FR-4.4, caso límite 1 |
| T-04 | La edición en Office web usa otro protocolo (WOPI), no WebDAV | Criterio de éxito de Office en línea |
| T-05 | Varias versiones mínimas citadas estarían fuera de soporte a la fecha actual: Go 1.21, Kubernetes 1.27, PostgreSQL 9.6, Oracle 11g | R-01, R-02, integración heredada |
| T-06 | U2F está reemplazado por WebAuthn/FIDO2 | FR-2.5 |

# Riesgos, dependencias y preguntas abiertas

## Contradicciones

| ID | Contradicción | Cierre | Pregunta a responder |
|---|---|---|---|
| C-01 | Hojas de ruta distintas para multinube, móvil y búsqueda (M12 frente a año 2); las fechas absolutas quedan sustituidas por plazos relativos | G2 | ¿Qué hoja de ruta manda? |
| C-02 | Dos objetivos de RTO/RPO | G2 | ¿15 min / 5 min o 60 s / 0? |
| C-03 | 100 MB a 1 Mbps en <2 s es imposible (mínimo 800 s) | G2 | ¿Qué se quiso medir? |
| C-04 | 99.95 % son unos 22 min/mes, no 43 | G2 | ¿99.95 % o 99.9 %? |
| C-05 | 100K req/min globales frente a 10K req/s por región y 1M req/s | G2 | ¿Qué límites aplican? |
| C-06 | Auditoría a 10 o 12 años | G2 | ¿Cuál es el plazo legal? |
| C-07 | 100K o 1M usuarios concurrentes; 1M o 1B archivos | G2 | ¿Cuál es objetivo y cuál techo futuro? |
| C-08 | Latencia con percentiles distintos | G2 | ¿Qué percentil y qué operaciones? |
| C-09 | Cifrado en cliente frente a búsqueda, diff y compresión en servidor | G3 | ¿Se requiere cifrado en cliente? |
| C-10 | Residencia UE frente a replicación interregional; auditoría inmutable frente a borrado GDPR | G3 | ¿Qué datos pueden salir de la región? |
| C-11 | "Sin conflictos perdidos" frente a last-writer-wins; locks fuertes en activo-activo sin topología definida | G3 | ¿Activo-activo de escritura o región de origen por cliente? |
| C-12 | Auditoría sin huecos frente a búfer en memoria | G3 | ¿Se rechaza la operación si no puede auditarse? |
| C-13 | Revocación inmediata frente a credenciales en caché 1 h | G3 | ¿Qué prevalece si cae el IdP? |
| C-14 | "20+ backends" frente a 5 nombrados | G2 | ¿Cuáles son los otros? |
| C-15 | Ingesta de auditoría de 100 TB/mes frente a 100 TB de datos el año 1 y USD 500K/año | G2 | ¿Es correcta la cifra de ingesta? Falta estimar costo |
| C-16 | Experiencia en Go "alta" frente a "talento escaso"; sin dotación móvil | G3 | ¿Capacidad real del equipo? |

## Supuestos

- A-01: las fuentes expresan la intención vigente aunque estén fechadas en 2024.
- A-02: `classification: internal` para estos documentos.
- A-03: las aplicaciones web, de escritorio y móvil propias forman parte del sistema.

## Desconocidos

Perfil real de carga (tamaños de archivo, mezcla de operaciones), sistema actual y plan de migración desde FTP, costo estimado, propiedad de la facturación y alcance de FedRAMP e ITAR.

## Dependencias

- Línea base de requirements-engineering y business-knowledge: **omitida** por `human:ilver` en G0. No hay requisitos validados aguas arriba.
- Riesgos ya declarados en s07 (backend caído, fallo de consenso, retraso de réplica, fallo de clúster, DDoS, credenciales expuestas, brechas de auditoría) se mantienen y se evalúan en G2.[^s07]

[^s01]: `raw_content/01-PROBLEM_STATEMENT.md`
[^s03]: `raw_content/03-STAKEHOLDERS_CONTEXT.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s06]: `raw_content/06-ARCHITECTURE_VISION.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
[^s08]: `raw_content/README.md`
