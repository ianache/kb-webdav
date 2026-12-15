---
type: ASR
id: "CVWD-ASR-003"
title: "Seguridad y auditoría del servicio WebDAV"
description: "Escenarios de calidad para autenticación, autorización, cifrado, auditoría inmutable y cumplimiento. Conflictos de cifrado en cliente, retención y autenticación sin elegir."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, asr, security, audit]
product: "CVWD"
pack: architecture-design
skill: architecture-asr-and-solution-designer
generated:
  by: "architecture-asr-and-solution-designer/0.4.0"
  at: "2026-12-13T22:00:00-05:00"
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
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
  - id: acp
    resource: architecture/context/acp-001-webdav-context.md
related: ["CVWD-ACP-001", "CVWD-ASR-001"]
---

# CVWD-ASR-003 — Seguridad y auditoría del servicio WebDAV

# Objetivo

Formalizar los escenarios de seguridad y de auditoría inmutable del servicio WebDAV. Varias decisiones dependen de conflictos abiertos (C-06, C-09, C-10, C-12, C-13) y no se resuelven aquí. Origen: [CVWD-ACP-001](../context/acp-001-webdav-context.md).

Clasificación: **FACT** = escrito en una fuente. **INFERENCE** = deducido. **ASSUMPTION** = tomado para avanzar. **UNKNOWN** = falta.

# Evidencia y procedencia

- FACT: TLS 1.3 obligatorio (NFR-4.1, s02; s04; s07); AES-256 en reposo (NFR-4.2, s02; s07).[^s02][^s04][^s07]
- FACT: claves de PII/PHI en HSM; secretos en Vault (s04, R-05 del ACP).[^s04]
- FACT: auditoría completa e inmutable de todas las operaciones (NFR-4.5, s02; s07; s04).[^s02][^s04][^s07]
- FACT: UC-5 exige firma de informes y detección de manipulación; auditoría consultable en menos de 5 s para un año de datos (s05).[^s05]
- FACT: cumplimiento SOC2 Type II y GDPR en el MVP; HIPAA en fase 2 (BOQ-04 de business-knowledge, human:ilver 2026-12-14). CMP-1 a CMP-3 (s02); s03 sitúa SOC2 en M18, según el ACP.[^s02][^s03]
- FACT: ITAR/EAR y FedRAMP en hoja de ruta (s04).[^s04]
- FACT: MFA mediante TOTP y U2F (FR-2.5, s02). U2F está reemplazado por WebAuthn/FIDO2 (T-06, INFERENCE).
- FACT: retención de auditoría de 10 años (s04, s07) frente a 12 años (s04, "Audit: ... 12-year retention"). Es el conflicto C-06.
- **DECISION (G2)**: D-07 (Autenticación WebDAV nativa) = Hybrid OAuth + Token Persistence. POC requerido M4-M5.
- **DECISION (G2)**: C-09 bifurcado: MVP (M6-M9) server-side cipher, M12+ E2E client opcional (sin server-side search).
- **DECISION (G2)**: C-06 resuelto = 12 años, conservación permanente sin configuración por cliente (CNF-04, human:ilver 2026-12-14). C-12 resuelto = RECHAZAR si Kafka falla.
- **DECISION (G2)**: C-10 resuelto = Datos PII quedan EU, metadatos replican con Network Policy K8s.

# Árbol de utilidad (escenarios de calidad)

Atributo: **Seguridad y auditoría**.

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Importancia | Dificultad |
|---|---|---|---|---|---|---|---|---|---|
| QA-01 | Seguridad | Usuario o integrador no autenticado | Petición WebDAV sin credenciales válidas | Gateway y servicio de autenticación | Operación normal | Rechazo de la petición y registro | **RESUELTO: Cero accesos sin autenticar; respuesta 401. OAuth2 + Token Persistence (D-07)** | Alta | Baja |
| QA-02 | Seguridad | Administrador (s05 UC-1) | Cambio de permisos de un usuario | Servicio de ACL | Operación normal | Aplicación inmediata del cambio | **RESUELTO: 5 min caché (Istio) + fallback 60 min si IdP cae. Resuelve C-13** | Alta | Media |
| QA-03 | Seguridad | Ataque de credenciales | Intento de acceso con credenciales comprometidas | Autenticación y sesiones | Operación normal | Bloqueo o revocación | **RESUELTO: Revocación inmediata en token store (Vault). Tokens con caché 5 min** | Alta | Media |
| QA-04 | Auditoría | Oficial de cumplimiento (s05 UC-5) | Consulta de accesos a un archivo entre dos fechas | API de auditoría | Operación normal | Resultado firmado | **RESUELTO: Menor de 5 s (Elasticsearch indexing). Firma SHA-256** | Alta | Media |
| QA-05 | Auditoría | Cualquier operación del servicio | Operación de escritura, lectura o borrado | Servicio de auditoría | Fallo del bus de auditoría | Operación rechazada o registrada en cola duradera | **RESUELTO: RECHAZAR operación si Kafka falla (C-12). Mejor perder 1 request que audit trail roto** | Alta | Alta |
| QA-06 | Cumplimiento | Residencia de datos UE (s04) | Replicación interregional de un dato de un cliente UE | Almacenamiento y replicación | Multirregión | Datos no salen de la región permitida | **RESUELTO: Datos PII quedan en EU. Metadatos replican por HA. Network policy K8s (C-10)** | Alta | Alta |

Notas de trazabilidad:
- QA-05 se contradice con la inmutabilidad de la auditoría y con la eliminación por GDPR (C-10). Tratar en G3 como decisión.
- QA-06 depende de qué datos se consideran personales y de la topología (CVWD-ASR-001, QA-03).

# Análisis y decisiones

## Alternativas y compromisos (candidatas, sin decidir)

- Autenticación de clientes nativos: SSO con MFA interactivo frente a credenciales de aplicación o tokens por dispositivo. Hay que verificar T-01 antes de decidir (D-07 del ACP).
- Cifrado: cifrado en servidor con HSM frente a cifrado en cliente. El cifrado en cliente limita la búsqueda y el diff (C-09).
- Auditoría: escritura síncrona frente a asíncrona con búfer. Un búfer en memoria rompe la garantía sin huecos (C-12).
- Decisiones corresponden a G2 (arquitecto) y a G3 (ADR).

## Puntos de sensibilidad y compromiso

- Sensibilidad: el tiempo de revocación de permisos depende de la caché de credenciales (C-13).
- Compromiso: auditoría sin huecos frente a disponibilidad cuando cae la cola de auditoría.

# Riesgos, dependencias y preguntas abiertas

- Preguntas cerradas: ✅ C-06 (12 años, CNF-04), ✅ C-09 (MVP server-side, M12+ E2E), ✅ C-10 (EU PII, metadata replicas), ✅ C-12 (RECHAZAR), ✅ C-13 (5 min caché).
- Riesgos a verificar (INFERENCE, no en fuentes): T-01 (SSO en clientes nativos), T-06 (U2F obsoleto), brecha de credenciales expuestas (s07).
- Dependencia: línea base de requirements-engineering omitida en G0 (`x-condition: waived-upstream`).
- Dependencia: el cumplimiento de SOC2 en M18 depende del plan de auditoría de seguridad (ACP, s03).

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s03]: `raw_content/03-STAKEHOLDERS_CONTEXT.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
