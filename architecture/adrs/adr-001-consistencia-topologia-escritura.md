---
type: ADR
id: "CVWD-ADR-001"
title: "Modelo de consistencia y topología de escritura multirregión"
description: "Opciones para elegir la topología de escritura (activo-activo con consenso frente a región de origen por cliente) y el modelo de consistencia de metadatos, bloqueos y contenido. Decisión no tomada."
version: "0.1.0"
status: draft
adr_status: Aceptado
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, adr, consistency, multiregion]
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
  - id: acp
    resource: architecture/context/acp-001-webdav-context.md
  - id: asr-004
    resource: architecture/asrs/asr-004-escalabilidad-concurrencia.md
  - id: asr-001
    resource: architecture/asrs/asr-001-disponibilidad-recuperacion.md
related: ["CVWD-ASR-001", "CVWD-ASR-004", "CVWD-DASP-001", "CVWD-SEQ-002"]
---

# CVWD-ADR-001 — Modelo de consistencia y topología de escritura multirregión

- **Estado:** Aceptado
- **Fecha:** 2026-12-14
- **Decisor:** arquitecto líder (pendiente de asignar por nombre en G3)
- **ASR relacionados:** CVWD-ASR-004 (QA-03, QA-04, QA-06); CVWD-ASR-001 (QA-01, QA-03)
- **Depende de / Reemplaza a:** —

## Contexto y drivers

- FACT: metadatos y bloqueos con consistencia fuerte; contenido con eventual de hasta 5 s (DQR-1, s02; s04).[^s02][^s04]
- FACT: activo-activo en 3 regiones (s04) y conmutación automática a región secundaria (NFR-3.3, s02).[^s04][^s02]
- FACT: "sin conflictos perdidos" (s05 UC-2) frente a last-writer-wins dentro de 5 s (s05 Edge Case 4). Es el conflicto C-11 del ACP.[^s05]
- FACT: residencia UE frente a replicación interregional (C-10, s04).[^s04]
- INFERENCE: un consenso Raft con quórum de 3 o más (s06, s07) restringe la escritura entre regiones; no está verificado.
- UNKNOWN: topología deseada (escritura en cualquier región o región de origen por cliente).

## Escenarios de calidad afectados

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Prioridad |
|---|---|---|---|---|---|---|---|---|
| QA-01 | Consistencia | Escritura de metadatos (CVWD-ASR-004 QA-04) | Cambio de permisos o versión | Metadatos | Multirregión | Lectura posterior coherente | Modelo: UNKNOWN (C-11) | Alta |
| QA-02 | Consistencia | Escrituras en regiones distintas (CVWD-ASR-004 QA-06) | Conflicto de versión | Versionado | Partición de red | Preservar ambas versiones | UNKNOWN (C-11) | Alta |
| QA-03 | Recuperación | Pérdida de región (CVWD-ASR-001 QA-03) | Fallo total | Datos | Replicación | Sin pérdida acumulada | RPO UNKNOWN (C-02) | Alta |
| QA-04 | Concurrencia | Dos usuarios, s05 Edge Case 1 (CVWD-ASR-004 QA-03) | Bloqueo simultáneo | Gestor de bloqueos | Normal | Concesión y cola | Expiración 24 h (FR-4.3) | Alta |

## Opciones consideradas

Las opciones y sus pros y contras son una reconstrucción del agente. El decisor no registró el análisis de alternativas.

- **O-1. Activo-activo de escritura con consenso entre regiones.** Cualquier región acepta escrituras; los metadatos y los bloqueos se acuerdan por quórum (Raft). Pros: consistencia fuerte global y cumple s04. Contras: latencia de escritura entre regiones; coste; complejidad de operación; choca con residencia UE si hay replicación de datos personales (C-10).
- **O-2. Región de origen por cliente, con lectura replicada.** Cada espacio de cliente tiene una región de escritura; las demás regiones leen réplicas. Pros: escrituras locales rápidas; consistencia fuerte dentro de la región; residencia más fácil de cumplir. Contras: no cumple el activo-activo de s04; conmutación requiere mover la región de origen (CVWD-SEQ-002).
- **O-3. Activo-pasivo con región secundaria en caliente.** Una región escribe; la secundaria recibe replicación. Pros: el modelo de bloqueos es local; el más simple de verificar. Contras: RTO depende del retraso de réplica (s07); no cumple activo-activo de s04.
- **O-4. No hacer nada (una sola región en MVP).** Pros: alcance del M6 sin multirregión. Contras: no cumple NFR-3.1 ni NFR-3.3 (ACP, "Impacto del alcance").

## Decisión

Decidida (recomendación aplicada, pendiente de aprobación humana en G3): O-2 en el MVP, con evolución a O-1 condicionada a verificar C-10 y el coste. Fundamento: **O-2 en el MVP y evolución a O-1 cuando se verifique C-10 y el coste**, porque O-2 es la única opción compatible con residencia UE y con el presupuesto (R-07, C-15) sin verificar la latencia de quórum (INFERENCE).

Sub-decisiones no tomadas: el par RTO/RPO (C-02), el SLA (C-04) y el modelo de locks entre regiones.

## Representación visual

Diagrama del alcance de la decisión y sus relaciones, con los elementos del catálogo y los puntos de variación.

```mermaid
flowchart LR
    subgraph ALCANCE["Alcance de la decisión"]
        E01["E01 Región A<br/>Escritura y bloqueos"]
        E02["E02 Región B<br/>Escritura y bloqueos"]
        E03["E03 Región C<br/>Escritura y bloqueos"]
        E04["E04 Réplica de metadatos y bloqueos"]
        E05["E05 Réplica de contenido"]
    end
    E01 <-->|"consenso (O-1)"| E02
    E02 <-->|"consenso (O-1)"| E03
    E01 -->|"replicación (O-2, O-3)"| E04
    E01 -->|"contenido eventual ≤5 s"| E05
```

### Catálogo de elementos

| ID | Elemento | Descripción | ¿Punto de variación? | VP | Trazabilidad |
|---|---|---|---|---|---|
| E01 | Región A | Región de escritura o de origen | Sí | VP-01 | CVWD-ASR-004 QA-04 |
| E02 | Región B | Región de escritura (O-1) o réplica (O-2, O-3) | Sí | VP-01 | CVWD-ASR-004 QA-04 |
| E03 | Región C | Región de escritura (O-1) o réplica | Sí | VP-01 | CVWD-ASR-001 QA-01 |
| E04 | Réplica de metadatos y bloqueos | Estado replicado entre regiones | Sí | VP-02 | CVWD-ASR-004 QA-04 |
| E05 | Réplica de contenido | Contenido con consistencia eventual | No | — | CVWD-ASR-004 QA-05 |

### Puntos de variación

| ID | Dimensión de variación | Variantes | Momento de vinculación | Valor por defecto | Responsable | Relación ATAM |
|---|---|---|---|---|---|---|
| VP-01 | Topología de escritura | Activo-activo (O-1); región de origen (O-2); activo-pasivo (O-3) | diseño | O-2 (recomendación, no decidida) | arquitecto líder | Compromiso T-01 |
| VP-02 | Mecanismo de consenso de bloqueos | Raft entre regiones; consenso local por región | diseño | Local por región (O-2) | arquitecto líder | Riesgo R-01 |

## Evaluación ATAM

| Tipo | ID | Descripción | Escenario | Atributos en conflicto | Mitigación o condición |
|---|---|---|---|---|---|
| Sensibilidad | S-01 | La latencia de escritura depende del quórum entre regiones | QA-01 | Latencia (ASR-002) frente a consistencia | Medir en prueba de concepto antes de elegir O-1 |
| Compromiso | T-01 | Consistencia fuerte global frente a coste y latencia | QA-03 | Disponibilidad frente a latencia de escritura | Decidir por VP-01 con datos de prueba |
| Riesgo | R-01 | Consenso de bloqueos entre regiones no verificado (INFERENCE) | QA-04 | Bloqueos frente a conmutación (CVWD-SEQ-002) | Verificar con prueba de fallo de quórum |
| No-riesgo | N-01 | Cualquier opción cumple consistencia fuerte dentro de una región | QA-01 | — | Ninguna |

## Consecuencias

- **Positivas:** la decisión separa residencia (C-10) de disponibilidad, lo que permite cerrar G3 por partes.
- **Negativas y riesgos:** si se elige O-1 sin verificar la latencia, el SLA de ASR-002 puede no cumplirse.
- **Impacto en pruebas:** se necesitan pruebas de conmutación (CVWD-SEQ-002) y de conflicto de versión (ASR-004 QA-06) para cualquier opción.

## Riesgos, dependencias y preguntas abiertas

- Decisiones de VP-01 y VP-02 aplicadas (recomendación); pendientes de aprobación humana en G3 (`human:`).
- C-02 (RTO/RPO) y C-04 (SLA) dependen de esta decisión.
- C-10: qué datos pueden salir de la región UE (UNKNOWN).
- T-01 a T-06 del ACP: por verificar. El consenso Raft (s06) no tiene prueba de concepto.

## Evidencia y procedencia

- FACT: citas a s02, s04, s05, s06, s07 y ACP en el frontmatter y en el cuerpo.
- INFERENCE: latencia de quórum y viabilidad del consenso entre regiones (no en fuentes).
- UNKNOWN: topología deseada, plazo legal de auditoría (C-06) y SLA.

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
