---
type: IMD
id: "IMD-001"
title: "Modelo de información conceptual del servicio WebDAV"
description: "Conceptos de negocio del servicio WebDAV de CloudVault y sus relaciones, para el alcance de la fase 1."
version: "0.1.0"
status: stable
owner: "human:ilver"
classification: internal
tags: [business, imd]
product: "CLOUDVAULT"
pack: business-knowledge
skill: biz-information-model-designer
generated:
  by: "biz-information-model-designer/1.0.0"
  at: "2026-12-14T10:00:00-05:00"
sources:
  - id: "SRC-02"
    resource: "raw_content/02-REQUIREMENTS.md"
    title: "Requirements Specification — WebDAV HTTP Service"
  - id: "SRC-05"
    resource: "raw_content/05-USE_CASES_SCENARIOS.md"
    title: "Use Cases & User Scenarios"
related: ["TRM-003", "TRM-004", "TRM-005", "TRM-006", "TRM-007", "TRM-015", "BR-001", "BR-002", "BR-003", "BR-005", "BR-006", "BR-007", "BR-011", "BCAP-001", "BO-004"]
---

# IMD-001 — Modelo de información conceptual del servicio WebDAV

> **Qué es y qué no es:** es un modelo **conceptual**. Muestra qué conceptos de negocio existen y cómo se relacionan. **No** es un modelo de datos: no define tablas, atributos técnicos, identificadores ni persistencia.
>
> **Procedencia:** SRC-02 (requisitos) y SRC-05 (casos de uso), más las reglas BR-001 a BR-017 aprobadas en G4 y el glosario TRM aprobado en G3. En los diagramas, las relaciones marcadas **(inf.)** son inferencias.

## 1. Vista general

Tres bloques: **organización** (cliente, espacio documental, permiso, cuota), **contenido** (documento, versión, bloqueo) y **control** (registro de auditoría, backend de almacenamiento).

## 2. Diagrama — bloques de organización, contenido y control

```mermaid
erDiagram
    CLIENTE ||--o{ ESPACIO_DOCUMENTAL : "organiza"
    CLIENTE ||--o| CUOTA : "tiene (inf.)"
    CUOTA ||--o| USO_CUOTA : "se calcula (derivado)"
    ESPACIO_DOCUMENTAL ||--o{ DOCUMENTO : "contiene"
    ESPACIO_DOCUMENTAL ||--o{ PERMISO : "define"
    DOCUMENTO ||--o{ VERSION : "tiene"
    DOCUMENTO |o--o{ BLOQUEO : "puede tener"
    DOCUMENTO ||--o{ REGISTRO_AUDITORIA : "genera"
    ESPACIO_DOCUMENTAL }o--|| BACKEND_ALMACENAMIENTO : "se almacena en (inf.)"
```

**Conceptos derivados** (se calculan, no se registran):
- Uso de cuota: suma del tamaño de los documentos de un cliente. Fuente: SRC-05 Edge Case 2.

## 3. Diagrama — ciclo de vida del bloqueo

Ver sección 7.

## 4. Conceptos

| Concepto | Nombre en diagrama | Qué es | Bloque | Glosario | Fuente | Horizonte |
|---|---|---|---|---|---|---|
| Cliente | CLIENTE | Organización que contrata el servicio y dueña de sus espacios documentales | Organización | TRM-016 | SRC-05 UC-1; SRC-01 | Fase 1 |
| Espacio documental de cliente | ESPACIO_DOCUMENTAL | Espacio aislado de documentos con ACL propias | Organización | TRM-005 | SRC-05 UC-1 paso 3 | Fase 1 |
| Permiso | PERMISO | Derecho de lectura, escritura, borrado, compartir o administración sobre un espacio o archivo | Organización | TRM-018 | SRC-02 FR-2.2 | Fase 1 |
| Cuota | CUOTA | Límite de almacenamiento asignado a un cliente | Organización | TRM-015 | SRC-05 Edge Case 2; BR-007 | Fase 1 |
| Documento | DOCUMENTO | Archivo gestionado por el servicio dentro de un espacio documental, con versiones y bloqueos | Contenido | TRM-017 | SRC-02 FR-1, FR-3.1 | Fase 1 |
| Versión | VERSION | Copia histórica de un documento | Contenido | TRM-004 | SRC-02 FR-3.1; BR-002 | Fase 1 y 2 |
| Bloqueo | BLOQUEO | Reserva de un documento, exclusiva para escritura o compartida para lectura | Contenido | TRM-003 | SRC-02 FR-4; BR-001 | Fase 1 |
| Registro de auditoría | REGISTRO_AUDITORIA | Registro inmutable de una operación sobre un documento | Control | TRM-007 | SRC-02 NFR-4.5; BR-003, BR-004 | Fase 1 |
| Backend de almacenamiento | BACKEND_ALMACENAMIENTO | Sistema externo que guarda los archivos | Control | TRM-006 | SRC-02 FR-5.1; BR-016 | Fase 1 |
| Uso de cuota | USO_CUOTA — (derivado) | Consumo de almacenamiento de un cliente | Organización | TRM-015 | SRC-05 Edge Case 2 | Fase 1 |

## 5. Relaciones

| ID | Relación | Cardinalidad | Clasificación | Fuente | Pregunta |
|---|---|---|---|---|---|
| R-01 | Cliente organiza espacios documentales | 1 : N | FACT | SRC-05 UC-1 pasos 1 y 3 | — |
| R-02 | Espacio documental contiene documentos | 1 : N | FACT | SRC-02 NFR-2.4 | — |
| R-03 | Documento tiene versiones | 1 : N | FACT | SRC-02 FR-3.1; BR-002 | — |
| R-04 | Documento puede tener bloqueos | 0..1 exclusivo y 0..N compartidos, sin coexistir | FACT para compartidos; DECISION para la no coexistencia (IM-Q2, criterio aprobado por human:ilver) | SRC-02 FR-4.1 y FR-4.2; BR-001 | IM-Q2 (resuelta) |
| R-05 | Espacio documental define permisos; las carpetas heredan la ACL del espacio salvo sobrescritura | 1 : N | FACT (permisos); DECISION (herencia por defecto, opción a, aprobada por human:ilver) | SRC-02 FR-2.2; BR-005 | IM-Q3 (resuelta) |
| R-06 | Documento genera registros de auditoría | 1 : N | FACT | SRC-02 NFR-4.5; BR-004 | — |
| R-07 | Cliente tiene una cuota | 0..1 : 1 | FACT: la cuota es por cliente (TRM-015; BR-007) | SRC-05 Edge Case 2; BR-007; TRM-015 | IM-Q4 (resuelta) |
| R-08 | Espacio documental se almacena en backend | N : 1 | INFERENCE: la instancia se configura, según BR-016 | SRC-02 FR-5.1; BR-016 | — |

## 6. Reglas que actúan sobre el modelo

| Regla | Sobre qué concepto | Qué impone |
|---|---|---|
| BR-001 | BLOQUEO | Un bloqueo exclusivo activo impide otro bloqueo de escritura; los bloqueos expiran a las 24 horas |
| BR-002 | VERSION | Se conservan 5 versiones en la fase MVP y 100 desde la fase 2; al superar el límite se elimina la más antigua |
| BR-003 | REGISTRO_AUDITORIA | Retención de 12 años; conservación permanente, sin borrado (BR-003, CNF-04) |
| BR-004 | REGISTRO_AUDITORIA | Toda operación sobre documentos genera registro; si no puede escribirse, la operación se rechaza |
| BR-005 | PERMISO | Toda operación exige el permiso correspondiente en la ACL |
| BR-006 | PERMISO | Una revocación se aplica en un máximo de 5 minutos |
| BR-007 | CUOTA | Una subida que supera la cuota se rechaza con 507 y sin archivo parcial |
| BR-011 | DOCUMENTO | Las claves de datos PII y PHI se gestionan en HSM |

## 7. Diagrama de Estados

Ciclo de vida del concepto BLOQUEO, con sus estados y transiciones según las reglas ECA de la sección 7.

### BLOQUEO

```mermaid
stateDiagram-v2
    [*] --> ACTIVO_EXCLUSIVO : solicitud de bloqueo exclusivo
    [*] --> ACTIVO_COMPARTIDO : solicitud de bloqueo compartido
    ACTIVO_EXCLUSIVO --> [*] : liberación por el titular
    ACTIVO_EXCLUSIVO --> EXPIRADO : pasan 24 horas
    ACTIVO_COMPARTIDO --> EXPIRADO : pasan 24 horas
    EXPIRADO --> [*] : cierre del bloqueo
```

**Estados**

| Estado | Nombre en diagrama | Descripción | Tipo | Fuente |
|---|---|---|---|---|
| Activo exclusivo | ACTIVO_EXCLUSIVO | El titular puede escribir; otros quedan en cola | Intermedio | BR-001; SRC-05 Edge Case 1 |
| Activo compartido | ACTIVO_COMPARTIDO | Varios lectores pueden acceder en lectura | Intermedio | SRC-02 FR-4.2 |
| Expirado | EXPIRADO | El bloqueo deja de tener efecto por tiempo | Final | BR-001; SRC-02 FR-4.3 |

**Transiciones (reglas ECA: Evento – Condición – Acción)**

| ID | Origen | Destino | Evento | Condición (constraints) | Acción | Clasificación | Fuente | Pregunta |
|---|---|---|---|---|---|---|---|---|
| T-BLOQUEO-01 | [*] | ACTIVO_EXCLUSIVO | Solicitud de bloqueo exclusivo | No hay bloqueo activo de ningún tipo (BR-001; IM-Q2) | Se concede el bloqueo | FACT | BR-001; SRC-05 Edge Case 1 | — |
| T-BLOQUEO-02 | [*] | ACTIVO_COMPARTIDO | Solicitud de bloqueo compartido | No hay bloqueo exclusivo activo (IM-Q2, criterio aprobado) | Se concede el bloqueo; si existe un exclusivo, la solicitud queda en cola | FACT | SRC-02 FR-4.2; BR-001; decisión human:ilver (IM-Q2) | IM-Q2 (resuelta) |
| T-BLOQUEO-03 | ACTIVO_EXCLUSIVO | [*] | Liberación por el titular | Ninguna | Se libera; el siguiente en cola puede obtenerlo | FACT | SRC-05 Edge Case 1 | — |
| T-BLOQUEO-04 | ACTIVO_EXCLUSIVO | EXPIRADO | Pasan 24 horas | Ninguna (BR-001) | Se deja de aplicar el bloqueo | FACT | BR-001 | — |
| T-BLOQUEO-05 | ACTIVO_COMPARTIDO | EXPIRADO | Pasan 24 horas | Ninguna | Se deja de aplicar el bloqueo | FACT | SRC-02 FR-4.3 | — |

## 8. Preguntas abiertas del modelo

| ID | Pregunta | Afecta a | Responsable | Prioridad |
|---|---|---|---|---|
| IM-Q1 | CLIENTE sin término en el glosario | CLIENTE | Glossary curator | Media. Definición aprobada; falta alta en CTLG-TRM |
| IM-Q2 | ¿Un bloqueo compartido puede coexistir con uno exclusivo? | R-04, T-BLOQUEO-02 | Lead Architect | **Resuelta**: no se concede lectura compartida mientras hay un exclusivo activo (aprobado por human:ilver). Pendiente de validación técnica del Lead Architect |
| IM-Q3 | ¿Cómo se heredan los permisos entre espacio y carpetas? | R-05 | Lead Architect | **Resuelta, opción (a)**: herencia por defecto desde el espacio, sobrescribible por carpeta (aprobado por human:ilver). Pendiente de validación técnica del Lead Architect |
| IM-Q4 | ¿La cuota se asigna al cliente o al espacio documental? | R-07 | VP de Producto | **Resuelta**: al cliente (TRM-015; BR-007). Pendiente solo el valor por defecto de la cuota (BR-007) |
| IM-Q5 | DOCUMENTO sin término en el glosario | DOCUMENTO | Glossary curator | Media. Definición aprobada; falta alta en CTLG-TRM |
| IM-Q6 | PERMISO sin término en el glosario | PERMISO | Glossary curator | Media. Definición aprobada; falta alta en CTLG-TRM |

## 9. Historial de cambios del modelo

| Fecha | Cambio | Relaciones, conceptos o transiciones afectados | Fuente |
|---|---|---|---|
| 2026-12-14 | Alta inicial del modelo | Modelo completo | SRC-02, SRC-05, BR-001 a BR-017 |
| 2026-12-14 | Cierre de IM-Q1 a IM-Q6 por decisión de human:ilver: definiciones de CLIENTE, DOCUMENTO y PERMISO; criterio de no coexistencia (IM-Q2); herencia por defecto (IM-Q3, opción a); cuota por cliente (IM-Q4) | R-04, R-05, R-07, T-BLOQUEO-01, T-BLOQUEO-02, conceptos CLIENTE, DOCUMENTO y PERMISO | Decisiones humanas; TRM-015; BR-007 |

## 10. Preparación y validación

- **Estado:** CONDITIONAL para pasar a `data-modeling-database-design`
- **Motivo:** las seis preguntas abiertas quedan resueltas o con definición aprobada. Falta dar de alta en el glosario (CTLG-TRM) CLIENTE, DOCUMENTO y PERMISO, lo que reabre G3 porque sus artefactos están aprobados.
- **Validación por bloque:**
  - [ ] Organización — Lead Architect — confirmar herencia de ACL (IM-Q3, opción a)
  - [ ] Contenido — Lead Architect — confirmar no coexistencia de bloqueos (IM-Q2)
  - [ ] Control — CISO — confirmar que el registro de auditoría es el único concepto de control
- **Inferencias a aceptar o rechazar:** R-08 (backend). R-04 y R-07 pasan a decisión y hecho respectivamente, según la sección 5.
