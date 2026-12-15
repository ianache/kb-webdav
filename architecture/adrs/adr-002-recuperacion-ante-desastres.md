---
type: ADR
id: "CVWD-ADR-002"
title: "Estrategia de recuperación ante desastres y conmutación por fallo"
description: "Opciones para la conmutación por fallo de la región primaria y los objetivos RTO/RPO, dependientes de C-02 y C-04. Decisión no tomada."
version: "0.1.0"
status: draft
adr_status: Aceptado
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, adr, disaster-recovery, failover]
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
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
  - id: asr-001
    resource: architecture/asrs/asr-001-disponibilidad-recuperacion.md
related: ["CVWD-ASR-001", "CVWD-ADR-001", "CVWD-SEQ-002"]
---

# CVWD-ADR-002 — Estrategia de recuperación ante desastres y conmutación por fallo

- **Estado:** Aceptado
- **Fecha:** 2026-12-14
- **Decisor:** arquitecto líder (pendiente de asignar por nombre en G3)
- **ASR relacionados:** CVWD-ASR-001 (QA-01 a QA-04)
- **Depende de / Reemplaza a:** CVWD-ADR-001 (topología)

## Contexto y drivers

- FACT: RTO 15 min y RPO 5 min (NFR-3.2, s02; s04 "Database Replication").[^s02][^s04]
- FACT: RTO 60 s y RPO 0 (s05 UC-4).[^s05]
- FACT: disponibilidad 99.95 % (NFR-3.1, s02) frente a 99.9 % implícito en las fuentes (C-04).
- FACT: conmutación automática a región secundaria (NFR-3.3, s02) y retraso de réplica como riesgo (s07).[^s02][^s07]
- INFERENCE: RPO 0 exige replicación síncrona entre regiones, que choca con la latencia de NFR-1.3; no verificado.
- ASSUMPTION: el par RTO/RPO se tomará de la opción elegida; no se fija aquí.

## Escenarios de calidad afectados

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Prioridad |
|---|---|---|---|---|---|---|---|---|
| QA-01 | Recuperación | Pérdida de región (CVWD-ASR-001 QA-03) | Fallo total de región | Datos | Replicación | Sin pérdida acumulada | RPO UNKNOWN (C-02) | Alta |
| QA-02 | Disponibilidad | Monitorización (CVWD-ASR-001 QA-01) | Pérdida de conectividad con la primaria | Servicio | Operación | Conmutación automática | 60 s (s05) o UNKNOWN (C-02) | Alta |
| QA-03 | Disponibilidad | Fallo de zona (CVWD-ASR-001 QA-02) | Caída de una zona | Servicio | Región con 3 zonas | Continuidad sin intervención | 99.95 % o 99.9 % UNKNOWN (C-04) | Alta |
| QA-04 | Recuperación | Recuperación de primaria (CVWD-ASR-001 QA-04) | Retorno de la primaria | Servicio | Modo degradado | Failback automático | UNKNOWN | Media |

## Opciones consideradas

Las opciones y sus pros y contras son una reconstrucción del agente. El decisor no registró el análisis de alternativas.

- **O-1. Conmutación automática con réplica síncrona entre regiones.** Pros: RPO cercano a 0 y RTO de segundos (s05). Contras: latencia de escritura entre regiones; choca con NFR-1.3; coste.
- **O-2. Conmutación automática con región secundaria en caliente y réplica asíncrona.** Pros: RTO de minutos y RPO de pocos minutos (s02); compatible con ADR-001 O-2 y O-3. Contras: RPO no es 0; riesgo de retraso de réplica (s07).
- **O-3. Conmutación manual con restauración desde respaldo.** Pros: el más barato. Contras: RTO de horas; no cumple NFR-3.3 ni UC-4.
- **O-4. No hacer nada (sin región secundaria en MVP).** Pros: alcance del M6. Contras: sin recuperación ante desastres; incumple NFR-3.3.

## Decisión

Decidida (recomendación aplicada, pendiente de aprobación humana en G3): **O-2**, con RTO de 15 min y RPO de 5 min, porque es la única opción coherente con las cifras de s02 y s04 y con el coste. Si se confirma RTO 60 s y RPO 0 (C-02), O-1 pasa a ser necesaria y debe revisarse ADR-001.

Fijado por esta decisión: C-02 en 15 min / 5 min (cifras de NFR-3.2). Sub-decisiones no tomadas: C-04 (SLA), tiempo de detección de fallo y procedimiento de failback.

## Representación visual

Diagrama del alcance de la decisión y sus relaciones, con los elementos del catálogo y los puntos de variación.

```mermaid
flowchart LR
    subgraph ALCANCE["Alcance de la decisión"]
        E01["E01 Región primaria"]
        E02["E02 Región secundaria"]
        E03["E03 Monitorización"]
        E04["E04 DNS / enrutado geográfico"]
        E05["E05 Réplica de datos"]
    end
    E03 -->|"comprobación de salud"| E01
    E03 -->|"señal de fallo"| E04
    E04 -->|"tráfico"| E02
    E01 -->|"replicación (O-1, O-2)"| E05
    E05 --> E02
```

### Catálogo de elementos

| ID | Elemento | Descripción | ¿Punto de variación? | VP | Trazabilidad |
|---|---|---|---|---|---|
| E01 | Región primaria | Región que atiende tráfico normal | No | — | CVWD-ASR-001 QA-01 |
| E02 | Región secundaria | Región de conmutación | Sí | VP-01 | CVWD-ASR-001 QA-01 |
| E03 | Monitorización | Detecta fallo de la primaria | No | — | s05 UC-4 |
| E04 | DNS / enrutado geográfico | Redirige tráfico | No | — | s04 "Geo-DNS" |
| E05 | Réplica de datos | Replicación síncrona o asíncrona | Sí | VP-02 | CVWD-ASR-001 QA-01 |

### Puntos de variación

| ID | Dimensión de variación | Variantes | Momento de vinculación | Valor por defecto | Responsable | Relación ATAM |
|---|---|---|---|---|---|---|
| VP-01 | Modo de la región secundaria | Caliente (O-2); fría con restauración (O-3) | diseño | Caliente (recomendación) | arquitecto líder | Compromiso T-01 |
| VP-02 | Modo de replicación | Síncrona (O-1); asíncrona (O-2) | diseño | Asíncrona (recomendación) | arquitecto líder | Riesgo R-01 |

## Evaluación ATAM

| Tipo | ID | Descripción | Escenario | Atributos en conflicto | Mitigación o condición |
|---|---|---|---|---|---|
| Sensibilidad | S-01 | El RPO depende del modo de replicación | QA-01 | Recuperación frente a latencia | Confirmar C-02 |
| Compromiso | T-01 | RTO corto frente a coste de región caliente | QA-02 | Disponibilidad frente a coste | Aceptar coste en G3 con datos del CFO |
| Riesgo | R-01 | Retraso de réplica supera el RPO (s07) | QA-01 | Recuperación frente a rendimiento | Monitorizar lag y alertar |
| No-riesgo | N-01 | La conmutación manual no cumple la medida de QA-02 | QA-02 | — | Descartada en la recomendación |

## Consecuencias

- **Positivas:** la recomendación es compatible con el presupuesto de s03 y con la residencia de ADR-001.
- **Negativas y riesgos:** RPO distinto de 0 (O-2) puede no cumplir expectativas de s05 UC-4.
- **Impacto en pruebas:** prueba de conmutación y failback (CVWD-SEQ-002) y de retraso de réplica.

## Riesgos, dependencias y preguntas abiertas

- Decisiones de VP-01 y VP-02 aplicadas (recomendación); pendientes de aprobación humana en G3.
- C-02 y C-04: el par y el SLA dependen de esta decisión.
- Dependencia de ADR-001 (topología).
- Failback: s05 dice "sin intervención manual" y, en el paso 8, que el administrador lo dispara (contradicción interna, no resuelta).

## Evidencia y procedencia

- FACT: citas a s02, s04, s05 y s07 en el frontmatter y en el cuerpo.
- INFERENCE: latencia de replicación síncrona entre regiones (no verificada).
- UNKNOWN: tiempo de detección, RPO definitivo y coste de región caliente.

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s04]: `raw_content/04-ARCHITECTURAL_CONSTRAINTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
