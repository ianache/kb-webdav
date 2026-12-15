---
type: ADH
id: "CVWD-ADH-001"
title: "Handoff técnico de arquitectura a desarrollo — Servicio WebDAV"
description: "Contexto, decisiones aprobadas en G3 (con excepción CA-04.3), restricciones, verificaciones previas y criterios de aceptación para el equipo de desarrollo del servicio WebDAV. Documentos en draft; no promover a stable sin cerrar la línea base aguas arriba."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, handoff, development, webdav]
product: "CVWD"
pack: architecture-design
skill: architecture-development-handoff
generated:
  by: "architecture-development-handoff/0.4.0"
  at: "2026-12-14T10:00:00-05:00"
sources:
  - id: s02
    resource: raw_content/02-REQUIREMENTS.md
  - id: s04
    resource: raw_content/04-ARCHITECTURAL_CONSTRAINTS.md
  - id: s05
    resource: raw_content/05-USE_CASES_SCENARIOS.md
  - id: s06
    resource: raw_content/06-ARCHITECTURE_VISION.md
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
  - id: acp
    resource: architecture/context/acp-001-webdav-context.md
  - id: c4-001
    resource: architecture/views/c4/c4-001-system-context.md
  - id: c4-002
    resource: architecture/views/c4/c4-002-contenedores-webdav.md
  - id: dasp
    resource: architecture/solutions/dasp-001-solucion-webdav.md
  - id: adr-001
    resource: architecture/adrs/adr-001-consistencia-topologia-escritura.md
  - id: adr-002
    resource: architecture/adrs/adr-002-recuperacion-ante-desastres.md
  - id: adr-003
    resource: architecture/adrs/adr-003-autenticacion-clientes-nativos.md
  - id: adr-004
    resource: architecture/adrs/adr-004-cifrado-contenido.md
  - id: adr-005
    resource: architecture/adrs/adr-005-auditoria-escritura.md
related: ["CVWD-ACP-001", "CVWD-C4-001", "CVWD-C4-002", "CVWD-DASP-001", "CVWD-ADR-001", "CVWD-ADR-002", "CVWD-ADR-003", "CVWD-ADR-004", "CVWD-ADR-005"]
---

# Objetivo

Dar al equipo de desarrollo el contexto, las decisiones y las restricciones aprobadas en G3 para construir el servicio WebDAV To-Be de CloudVault. Este documento no añade decisiones nuevas: toda decisión está en los ADR de [CVWD-ADR-001](../adrs/adr-001-consistencia-topologia-escritura.md) a [CVWD-ADR-005](../adrs/adr-005-auditoria-escritura.md).

**Condición de uso:** los documentos de la cadena siguen en `draft` con `x-condition: waived-upstream` (excepción CA-04.3, aprobada en G1). El equipo puede planificar y prototipar con ellos, pero no debe tratarlos como especificación estable hasta que la línea base de requirements-engineering y business-knowledge esté cerrada.

Clasificación: **FACT** = escrito en una fuente. **INFERENCE** = deducido, por verificar. **ASSUMPTION** = tomado para avanzar. **UNKNOWN** = falta.

# Evidencia y procedencia

## Entregables aprobados y cadena de decisiones

| Gate | Artefacto | Estado | Uso para desarrollo |
|---|---|---|---|
| G1 | [CVWD-ACP-001](../context/acp-001-webdav-context.md) | draft, waived-upstream | Contexto, restricciones R-01 a R-08, contradicciones C-01 a C-16 |
| G1 | [CVWD-C4-001](../views/c4/c4-001-system-context.md) | draft, waived-upstream | Frontera del sistema y sistemas externos X-01 a X-09 |
| G2 | [CVWD-ASR-001](../asrs/asr-001-disponibilidad-recuperacion.md) a [CVWD-ASR-004](../asrs/asr-004-escalabilidad-concurrencia.md) | draft, waived-upstream | Escenarios de calidad QA-nn para pruebas de aceptación |
| G2 | [CVWD-DASP-001](../solutions/dasp-001-solucion-webdav.md) | draft, waived-upstream | Componentes C-01 a C-10 y trazabilidad ASR→componente |
| G2 | [CVWD-C4-002](../views/c4/c4-002-contenedores-webdav.md) | draft, waived-upstream | Contenedores E-01 a E-10 y relaciones |
| G2 | [CVWD-SEQ-001](../views/sequences/seq-001-escritura-webdav.md) y [CVWD-SEQ-002](../views/sequences/seq-002-conmutacion-por-fallo.md) | draft, waived-upstream | Escritura con bloqueo y auditoría; conmutación por fallo |
| G3 | [CVWD-ADR-001](../adrs/adr-001-consistencia-topologia-escritura.md) | Aceptado, draft | Topología O-2 (región de origen por cliente) |
| G3 | [CVWD-ADR-002](../adrs/adr-002-recuperacion-ante-desastres.md) | Aceptado, draft | Secundaria caliente; RTO 15 min; RPO 5 min |
| G3 | [CVWD-ADR-003](../adrs/adr-003-autenticacion-clientes-nativos.md) | Aceptado, draft | Credencial de dispositivo tras SSO+MFA en la web |
| G3 | [CVWD-ADR-004](../adrs/adr-004-cifrado-contenido.md) | Aceptado, draft | Cifrado en servidor con HSM y CMK por cliente |
| G3 | [CVWD-ADR-005](../adrs/adr-005-auditoria-escritura.md) | Aceptado, draft | Outbox durable; rechazo de la operación si no persiste |

Los ADR están aprobados por el arquitecto en G3 con excepción CA-04.3. Ninguna de sus recomendaciones ha sido verificada en prueba de concepto.

## Dependencias de G4 y G5

- G4 (conformidad): omitido por greenfield, sin código ni baseline verificable (justificado en G0).
- G5 (evolución): omitido por greenfield, sin sistema en operación (justificado en G0).

# Análisis y decisiones

## Decisiones que el equipo debe implementar

| ID | Decisión | Restricción que la origina | Verificación previa |
|---|---|---|---|
| D-A | Región de origen por cliente con lectura replicada (ADR-001 O-2) | Residencia UE (R-06, C-10) | Prueba de conmutación de origen (SEQ-002) |
| D-B | Región secundaria caliente, réplica asíncrona, RTO 15 min y RPO 5 min (ADR-002) | NFR-3.2, C-02 | Prueba de RPO real con carga de referencia |
| D-C | Token de dispositivo emitido tras SSO+MFA en la web (ADR-003) | FR-2.5, NFR-5.2 | **T-01 y T-06 obligatorios antes de implementar** |
| D-D | Cifrado en servidor con HSM y CMK por cliente; secretos en Vault (ADR-004) | R-05, NFR-4.2 | Prueba de rotación de CMK |
| D-E | Outbox durable para auditoría; rechazo si no persiste (ADR-005) | NFR-4.5, C-12 | Prueba de caída del bus (SEQ-001 paso 8) |

## Restricciones de implementación (FACT)

- Lenguaje backend Go; frontends TypeScript/React, Swift y Kotlin; escritorio Python (R-01, s04).
- Kubernetes con Helm y Docker Compose para on-premise (R-02); malla Istio/Envoy sin gateway propio (R-05).
- Proveedores de nube AWS, GCP y Azure; almacenamiento S3, GCS, Azure Blob, NFS y MinIO (R-03, R-04).
- TLS 1.3 obligatorio; AES-256 en reposo; HSM para PII/PHI; Vault para secretos (R-05, s04).
- Cobertura de pruebas mayor de 80 %; dos aprobaciones de revisión; migraciones sin caída (R-08).
- Versiones mínimas de s04 fuera de soporte: Go 1.21, Kubernetes 1.27, PostgreSQL 9.6 y Oracle 11g (T-05). **Confirmar versiones vigentes antes de fijar la pila.**

## Verificaciones previas obligatorias (bloquean implementación)

| ID | Verificación | Afecta a | Forma de verificar |
|---|---|---|---|
| T-01 | Clientes WebDAV nativos completan SSO/MFA interactivo (Windows, Finder) | D-C, NFR-5.2 | Prueba de concepto con un cliente de cada SO |
| T-03 | Carga reanudable y cola de bloqueos sobre WebDAV (RFC 4918 no las define) | FR-4.4, s05 Escenario B | Diseño de extensión propia y prueba |
| T-06 | U2F reemplazado por WebAuthn/FIDO2 | FR-2.5 | Revisión del requisito con producto |
| — | Consenso entre regiones (R-01 de ADR-001) | D-A | Prueba de fallo de quórum |
| — | Latencia de PROPFIND de 1000 ítems (NFR-1.2) y de transferencia (C-03) | CVWD-ASR-002 | Prueba de carga |
| T-02 | Límite de descarga del cliente de Windows (~50 MB, ampliable) | Tamaño máximo 1 TB | Prueba con cliente real |
| T-04 | Edición en Office web usa WOPI, no WebDAV | Criterio de éxito de Office en línea | Fuera de alcance de WebDAV; requiere ADR propio |

## Preguntas abiertas que no bloquean el inicio del desarrollo

- C-04: SLA 99.95 % o 99.9 % (afecta a ADR-002 y a alertas).
- C-06: retención de auditoría 10 o 12 años (afecta a almacenamiento de ADR-005).
- C-09: cifrado en cliente (ADR-004 variante O-2).
- C-10: datos personales y borrado GDPR (ADR-001 y ADR-004).
- C-13: revocación inmediata frente a caché de 1 h (ADR-003).
- D-02 y D-03: lenguaje y orquestación propuestos por las fuentes, sin ADR propio. **Confirmar o abrir ADR.**
- Relación S-01 a X-04 (sistemas heredados Oracle 11g y PostgreSQL 9.6): sin definir (C4-001).

## Orden sugerido de trabajo

1. Pruebas de concepto de T-01, T-03 y consenso entre regiones. Bloquean D-A y D-C.
2. Esqueleto del manejador WebDAV (E-02) con las operaciones PROPFIND, MOVE, COPY, DELETE, MKCOL, LOCK y UNLOCK (FR-1.2).
3. Capa de almacenamiento (E-06) con un adaptador (S3 o MinIO) y prueba de cifrado (D-D).
4. Outbox de auditoría (E-08, D-E) antes de cualquier escritura de producción.
5. Conmutación y prueba de RPO (D-B) con datos de carga de referencia.

# Riesgos, dependencias y preguntas abiertas

- Riesgo: implementar D-C sin verificar T-01 puede obligar a rehacer el flujo de autenticación.
- Riesgo: la contradicción de failback en SEQ-002 (paso 8 frente a "sin intervención manual" de s05) afecta a la automatización de D-B.
- Dependencia: línea base de requirements-engineering y business-knowledge (omitida en G0; `x-condition: waived-upstream`).
- Dependencia: cuando se cierre la línea base, los documentos deben revisarse antes de promoverse a stable.

## Criterios de aceptación del handoff

- Cada requisito implementado trazable a un QA-nn de CVWD-ASR-001 a 004 o a un FR/NFR de s02.
- Ninguna decisión implementada sin su ADR aprobado.
- Las verificaciones de la sección correspondiente están cerradas antes de la fase de implementación afectada.
- Se mantiene la marca `waived-upstream` en la documentación derivada hasta el cierre de la línea base.
