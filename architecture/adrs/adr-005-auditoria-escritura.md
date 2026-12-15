---
type: ADR
id: "CVWD-ADR-005"
title: "Garantía de auditoría sin huecos en las operaciones de escritura"
description: "Opciones para registrar cada operación de escritura en la auditoría inmutable: síncrona, asíncrona con outbox durable o búfer en memoria. Decisión no tomada."
version: "0.1.0"
status: draft
adr_status: Aceptado
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, adr, audit, events]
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
  - id: seq-001
    resource: architecture/views/sequences/seq-001-escritura-webdav.md
related: ["CVWD-ASR-003", "CVWD-SEQ-001", "CVWD-ADR-003"]
---

# CVWD-ADR-005 — Garantía de auditoría sin huecos en las operaciones de escritura

- **Estado:** Aceptado
- **Fecha:** 2026-12-14
- **Decisor:** arquitecto líder (pendiente de asignar por nombre en G3)
- **ASR relacionados:** CVWD-ASR-003 (QA-04, QA-05)
- **Depende de / Reemplaza a:** —

## Contexto y drivers

- FACT: 100 % de operaciones registradas y auditoría inmutable (NFR-4.5, s02; s07 "100 % operation logging"; s04 "immutable audit trail").[^s02][^s07][^s04]
- FACT: auditoría de 10 o 12 años (C-06, s04 y s07).[^s04][^s07]
- FACT: s06 propone Kafka y Elasticsearch para la auditoría; s07 menciona colas y "buffer en memoria" cuando la cola está caída.[^s06][^s07]
- FACT: auditoría sin huecos frente a búfer en memoria (C-12, ACP).
- FACT: consultas en menos de 5 s para un año de datos (s05 UC-5).[^s05]
- INFERENCE: un búfer en memoria pierde eventos si el proceso cae; no está verificado con las fuentes.

## Escenarios de calidad afectados

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Prioridad |
|---|---|---|---|---|---|---|---|---|
| QA-01 | Auditoría | Cualquier escritura (CVWD-ASR-003 QA-05) | Operación de escritura | Servicio de auditoría | Fallo del bus | Operación rechazada o evento duradero | UNKNOWN (C-12) | Alta |
| QA-02 | Auditoría | Oficial de cumplimiento (CVWD-ASR-003 QA-04) | Consulta de accesos | API de auditoría | Normal | Resultado firmado | Menor de 5 s (s05 UC-5) | Alta |
| QA-03 | Integridad | Manipulación de registros (s05 UC-5) | Intento de alteración | Auditoría | Normal | Detección de manipulación | Firma criptográfica (s05) | Alta |
| QA-04 | Cumplimiento | Retención (C-06) | Fin de plazo | Archivo | Largo plazo | Conservación del plazo legal | 10 o 12 años (UNKNOWN, C-06) | Media |

## Opciones consideradas

Las opciones y sus pros y contras son una reconstrucción del agente. El decisor no registró el análisis de alternativas.

- **O-1. Escritura síncrona en auditoría antes de confirmar la operación.** Pros: ninguna operación sin registro. Contras: latencia en cada escritura; si la auditoría cae, bloquea escrituras (disponibilidad).
- **O-2. Outbox durable: el evento se persiste junto a la operación y se publica de forma asíncrona con reintentos.** Pros: sin huecos si la persistencia es atómica con la operación; no bloquea por el bus. Contras: complejidad (transacción local, reintentos, idempotencia).
- **O-3. Búfer en memoria con envío asíncrono.** Pros: mínima latencia. Contras: pierde eventos al caer el proceso; incumple NFR-4.5 y C-12.
- **O-4. No auditar operaciones de lectura en MVP.** Descartada por human:ilver (2026-12-14): las lecturas se auditan en el MVP. Pros: menos volumen. Contras: incumple NFR-4.5 y s05 UC-5 (acceso a PHI; en fase 2, por BOQ-04, el criterio de PHI se aplica entonces).

## Decisión

Decidida (recomendación aplicada, pendiente de aprobación humana en G3): **O-2 con rechazo de la operación si el outbox no puede persistir**, porque combina cero huecos con disponibilidad del bus.

Sub-decisiones no tomadas: el plazo de retención (C-06) y el criterio de firma. La auditoría de lectura entra en el MVP (decisión de human:ilver, 2026-12-14; O-4 descartada).

## Representación visual

Diagrama del alcance de la decisión y sus relaciones, con los elementos del catálogo y los puntos de variación.

```mermaid
flowchart LR
    subgraph ALCANCE["Alcance de la decisión"]
        E01["E01 Manejador WebDAV"]
        E02["E02 Almacén transaccional local (outbox)"]
        E03["E03 Publicador de eventos"]
        E04["E04 Bus de eventos (Kafka)"]
        E05["E05 Almacén de auditoría inmutable"]
    end
    E01 -->|"operación + evento en la misma transacción (O-2)"| E02
    E02 -->|"lectura del outbox"| E03
    E03 -->|"publica con reintentos"| E04
    E04 -->|"persiste"| E05
```

### Catálogo de elementos

| ID | Elemento | Descripción | ¿Punto de variación? | VP | Trazabilidad |
|---|---|---|---|---|---|
| E01 | Manejador WebDAV | Origen de las operaciones | No | — | CVWD-ASR-003 QA-05 |
| E02 | Almacén transaccional local (outbox) | Persiste el evento con la operación | Sí | VP-01 | CVWD-ASR-003 QA-05 |
| E03 | Publicador de eventos | Envía eventos con reintentos | Sí | VP-02 | s02 NFR-4.5 |
| E04 | Bus de eventos | Kafka propuesto en s06 | No | — | s06 Componente 8 |
| E05 | Almacén de auditoría inmutable | Retención y firma | No | — | s05 UC-5 |

### Puntos de variación

| ID | Dimensión de variación | Variantes | Momento de vinculación | Valor por defecto | Responsable | Relación ATAM |
|---|---|---|---|---|---|---|
| VP-01 | Modo de registro | Síncrono (O-1); outbox (O-2) | diseño | Outbox (recomendación) | arquitecto líder | Compromiso T-01 |
| VP-02 | Política de reintento | Infinito con alerta; con límite y cola de error | diseño | Con alerta y cola de error (recomendación) | arquitecto líder | Riesgo R-01 |

## Evaluación ATAM

| Tipo | ID | Descripción | Escenario | Atributos en conflicto | Mitigación o condición |
|---|---|---|---|---|---|
| Sensibilidad | S-01 | La latencia de escritura depende del registro síncrono | QA-01 | Auditoría frente a latencia | Medir con O-1 |
| Compromiso | T-01 | Cero huecos frente a disponibilidad del bus | QA-01 | Auditoría frente a disponibilidad | Rechazo de escritura si el outbox no persiste |
| Riesgo | R-01 | Reintento infinito retrasa la consulta de auditoría | QA-02 | Consulta frente a integridad | Alertas y cola de error |
| No-riesgo | N-01 | La firma criptográfica se aplica igual en todas las opciones | QA-03 | — | Ninguna |

## Consecuencias

- **Positivas:** O-2 cumple NFR-4.5 sin bloquear el bus, y deja claro el criterio de rechazo.
- **Negativas y riesgos:** complejidad de idempotencia; retraso de consulta si hay reintentos.
- **Impacto en pruebas:** prueba de caída del bus (CVWD-SEQ-001 paso 8) y de idempotencia.

## Riesgos, dependencias y preguntas abiertas

- Decisiones de VP-01 y VP-02 aplicadas (recomendación); pendientes de aprobación humana en G3.
- C-12: confirmar si se rechaza la operación cuando no se puede auditar (recomendado).
- C-06: plazo legal de retención (10 o 12 años).
- Dependencia: CVWD-SEQ-001 (paso 8) y ADR-003 (registro de accesos).

## Evidencia y procedencia

- FACT: citas a s02, s04, s05, s06, s07 y ACP.
- INFERENCE: pérdida de eventos con búfer en memoria (no verificada).
- UNKNOWN: plazo legal (C-06) y criterio de rechazo (C-12).

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s06]: `raw_content/06-ARCHITECTURE_VISION.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
