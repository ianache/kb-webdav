---
type: ADR
id: "CVWD-ADR-004"
title: "Cifrado de contenido y claves para datos personales"
description: "Opciones de dónde y cómo cifrar el contenido (servidor con HSM, cliente de extremo a extremo, proveedor de nube) frente a la búsqueda y el diff. Decisión no tomada."
version: "0.1.0"
status: draft
adr_status: Aceptado
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, adr, encryption, keys]
product: "CVWD"
pack: architecture-design
skill: architecture-decision-governor
generated:
  by: "architecture-decision-governor/0.5.0"
  at: "2026-12-14T09:00:00-05:00"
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
  - id: asr-003
    resource: architecture/asrs/asr-003-seguridad-auditoria.md
  - id: acp
    resource: architecture/context/acp-001-webdav-context.md
related: ["CVWD-ASR-003", "CVWD-ADR-001"]
---

# CVWD-ADR-004 — Cifrado de contenido y claves para datos personales

- **Estado:** Aceptado
- **Fecha:** 2026-12-14
- **Decisor:** arquitecto líder (pendiente de asignar por nombre en G3)
- **ASR relacionados:** CVWD-ASR-003 (QA-06); CVWD-ASR-002 (QA-03)
- **Depende de / Reemplaza a:** CVWD-ADR-001 (residencia)

## Contexto y drivers

- FACT: AES-256 en reposo y TLS 1.3 en tránsito (NFR-4.1 y NFR-4.2, s02; s04).[^s02][^s04]
- FACT: claves de PII y PHI en HSM; secretos en Vault (s04).[^s04]
- FACT: CMK por cliente en el cifrado de sobre de almacenamiento (s07).[^s07]
- FACT: cifrado de cliente antes de la transmisión en Scenario B (s05).[^s05]
- FACT: búsqueda de texto completo (FR-7.1), diff (FR-3.3) y compresión transparente (FR-5.3) en servidor (s02).[^s02]
- FACT: conflicto C-09 entre cifrado en cliente y búsqueda, diff y compresión en servidor (ACP).
- FACT: adaptadores multinube S3, GCS, Azure Blob, NFS y MinIO (FR-5.1, s02; s04).[^s02][^s04]

## Escenarios de calidad afectados

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Prioridad |
|---|---|---|---|---|---|---|---|---|
| QA-01 | Seguridad | Acceso a datos en reposo (CVWD-ASR-003 NFR-4.2) | Lectura de almacenamiento | Contenido | Normal | Datos cifrados | AES-256 (NFR-4.2) | Alta |
| QA-02 | Cumplimiento | Residencia UE (CVWD-ASR-003 QA-06) | Replicación de dato personal | Almacenamiento | Multirregión | Dato no sale de la región permitida | UNKNOWN (C-10) | Alta |
| QA-03 | Funcional | Búsqueda de texto (FR-7.1) | Consulta de texto | Índice | Normal | Resultado correcto | UNKNOWN (C-09) | Media |
| QA-04 | Portabilidad | Adaptadores de almacenamiento (FR-5.1) | Cambio de backend | Capa de almacenamiento | Multinube | Sin cambios en el protocolo | UNKNOWN | Media |

## Opciones consideradas

Las opciones y sus pros y contras son una reconstrucción del agente. El decisor no registró el análisis de alternativas.

- **O-1. Cifrado en servidor con envelope encryption y claves en HSM (CMK por cliente).** Pros: compatible con búsqueda, diff y compresión; cumple s04 y s07. Contras: el operador del servicio puede descifrar con autorización; no es extremo a extremo.
- **O-2. Cifrado de extremo a extremo en cliente.** Pros: el servicio no ve el contenido en claro. Contras: rompe búsqueda, diff y compresión en servidor (C-09); complejidad en clientes nativos.
- **O-3. Cifrado solo del proveedor de nube (SSE del proveedor).** Pros: sencillo. Contras: sin control de claves propio; no cumple HSM para PII/PHI (s04).
- **O-4. No cifrar en reposo en MVP.** Pros: ninguno relevante. Contras: incumple NFR-4.2.

## Decisión

Decidida (recomendación aplicada, pendiente de aprobación humana en G3): **O-1** para el MVP con claves de PII en HSM y CMK por cliente, porque es la única que cumple búsqueda, diff y s04 a la vez. Las claves de PHI se gestionan en HSM en la fase 2, cuando entra HIPAA (BOQ-04 de business-knowledge, human:ilver 2026-12-14). O-2 queda como variante para datos marcados como de cliente en una fase posterior, si C-09 lo exige.

Sub-decisiones no tomadas: qué datos son personales (C-10), si el cliente exige cifrado de extremo a extremo (C-09) y el proveedor de HSM.

## Representación visual

Diagrama del alcance de la decisión y sus relaciones, con los elementos del catálogo y los puntos de variación.

```mermaid
flowchart LR
    subgraph ALCANCE["Alcance de la decisión"]
        E01["E01 Servicio de contenido"]
        E02["E02 Gestión de claves (HSM / Vault)"]
        E03["E03 Almacenamiento de objetos"]
        E04["E04 Índice de búsqueda"]
        E05["E05 Cliente con cifrado de extremo a extremo"]
    end
    E01 -->|"clave de datos (CMK)"| E02
    E01 -->|"cifra y escribe"| E03
    E01 -->|"texto para indexar"| E04
    E05 -.->|"O-2 variante"| E01
```

### Catálogo de elementos

| ID | Elemento | Descripción | ¿Punto de variación? | VP | Trazabilidad |
|---|---|---|---|---|---|
| E01 | Servicio de contenido | Cifra y descifra según la política | Sí | VP-01 | CVWD-ASR-003 QA-01 |
| E02 | Gestión de claves | HSM para PII en el MVP; HSM para PHI en fase 2; Vault para secretos | No | — | s04; BOQ-04 |
| E03 | Almacenamiento de objetos | S3, GCS, Azure Blob, NFS, MinIO | No | — | s02 FR-5.1 |
| E04 | Índice de búsqueda | Búsqueda sobre texto | Sí | VP-02 | s02 FR-7.1 |
| E05 | Cliente con cifrado de extremo a extremo | Cifrado antes de transmitir | Sí | VP-01 | s05 Scenario B |

### Puntos de variación

| ID | Dimensión de variación | Variantes | Momento de vinculación | Valor por defecto | Responsable | Relación ATAM |
|---|---|---|---|---|---|---|
| VP-01 | Lugar del cifrado | Servidor con HSM (O-1); extremo a extremo (O-2); proveedor (O-3) | diseño | Servidor con HSM (recomendación) | arquitecto líder | Compromiso T-01 |
| VP-02 | Alcance de la indexación | Indexar en claro (O-1); indexar solo metadatos (O-2) | diseño | Indexar en claro en servidor (recomendación) | arquitecto líder | Riesgo R-01 |

## Evaluación ATAM

| Tipo | ID | Descripción | Escenario | Atributos en conflicto | Mitigación o condición |
|---|---|---|---|---|---|
| Sensibilidad | S-01 | La búsqueda depende de que el servidor vea el texto | QA-03 | Confidencialidad frente a búsqueda | Decidir VP-02 |
| Compromiso | T-01 | Extremo a extremo frente a búsqueda, diff y compresión | QA-03, QA-01 | Confidencialidad frente a funcionalidad | Aceptar en G3 |
| Riesgo | R-01 | Indexar en claro amplía la superficie de ataque | QA-01 | Seguridad frente a búsqueda | Control de acceso al índice |
| No-riesgo | N-01 | El cifrado en tránsito con TLS 1.3 es común a todas las opciones | QA-01 | — | Ninguna |

## Consecuencias

- **Positivas:** O-1 mantiene la funcionalidad y da control de claves propio.
- **Negativas y riesgos:** el operador puede acceder al contenido con autorización; no es extremo a extremo.
- **Impacto en pruebas:** pruebas de rotación de CMK y de acceso al índice.

## Riesgos, dependencias y preguntas abiertas

- Decisiones de VP-01 y VP-02 aplicadas (recomendación); pendientes de aprobación humana en G3.
- C-09 y C-10: cifrado en cliente y residencia.
- Dependencia: ADR-001 (topología) para residencia.
- Riesgo T-05: versiones de software fuera de soporte; no afecta a esta decisión directamente.

## Evidencia y procedencia

- FACT: citas a s02, s04, s05, s06, s07 y ACP.
- INFERENCE: viabilidad de búsqueda sobre contenido cifrado (no verificada).
- UNKNOWN: datos personales concretos (C-10) y necesidad de extremo a extremo (C-09).

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
