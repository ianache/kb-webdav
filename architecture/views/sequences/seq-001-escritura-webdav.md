---
type: SEQ
id: "CVWD-SEQ-001"
title: "Secuencia de escritura de archivo por WebDAV"
description: "Flujo de subida de un archivo con bloqueo, versión, auditoría y notificación, según la visión To-Be. Pasos sin fijar de consistencia y de fallo marcados como pendientes."
version: "0.1.0"
status: draft
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, sequence, write-path]
product: "CVWD"
pack: architecture-design
skill: architecture-asr-and-solution-designer
generated:
  by: "architecture-asr-and-solution-designer/0.4.0"
  at: "2026-12-13T22:00:00-05:00"
sources:
  - id: s02
    resource: raw_content/02-REQUIREMENTS.md
  - id: s05
    resource: raw_content/05-USE_CASES_SCENARIOS.md
  - id: s06
    resource: raw_content/06-ARCHITECTURE_VISION.md
  - id: s07
    resource: raw_content/07-INTEGRATION_CONSIDERATIONS.md
  - id: dasp
    resource: architecture/solutions/dasp-001-solucion-webdav.md
  - id: c4-002
    resource: architecture/views/c4/c4-002-contenedores-webdav.md
related: ["CVWD-DASP-001", "CVWD-C4-002", "CVWD-ASR-004"]
---

# CVWD-SEQ-001 — Secuencia de escritura de archivo por WebDAV

# Objetivo

Describir la subida de un archivo por WebDAV (PUT/LOCK) según el flujo de escritura de la visión (s06, "Write Path"). Lo origina el escenario de consistencia de [CVWD-ASR-004](../../asrs/asr-004-escalabilidad-concurrencia.md) (QA-03 y QA-06) y el escenario de auditoría [CVWD-ASR-003](../../asrs/asr-003-seguridad-auditoria.md) (QA-05).

# Escenario

- Disparador: el cliente WebDAV de un usuario envía una subida de archivo.
- Precondiciones: el usuario está autenticado y tiene permiso de escritura. El archivo no tiene un bloqueo exclusivo activo de otro usuario.
- Resultado esperado: el archivo queda almacenado con una nueva versión, auditado, con notificación emitida y bloqueo liberado. El cliente recibe 201 Created (s06).

# Participantes

| ID | Participante | Tipo | Fuente |
|---|---|---|---|
| P-01 | Cliente WebDAV (X-01) | sistema externo | [CVWD-C4-001](../c4/c4-001-system-context.md) |
| P-02 | Gateway (E-01 / C-01) | contenedor | [CVWD-C4-002](../c4/c4-002-contenedores-webdav.md) |
| P-03 | Manejador WebDAV (E-02 / C-02) | contenedor | CVWD-C4-002 |
| P-04 | Autenticación (E-03 / C-03) | contenedor | CVWD-C4-002 |
| P-05 | Gestor de bloqueos (E-04 / C-04) | contenedor | CVWD-C4-002 |
| P-06 | Servicio de metadatos (E-05 / C-05) | contenedor | CVWD-C4-002 |
| P-07 | Almacenamiento (E-06 / C-06) | contenedor | CVWD-C4-002 |
| P-08 | Versiones (E-07 / C-07) | contenedor | CVWD-C4-002 |
| P-09 | Auditoría (E-08 / C-08) | contenedor | CVWD-C4-002 |
| P-10 | Notificaciones (E-10 / C-10) | contenedor | CVWD-C4-002 |

# Secuencia

```mermaid
sequenceDiagram
  participant P01 as Cliente WebDAV
  participant P02 as Gateway
  participant P03 as Manejador WebDAV
  participant P04 as Autenticación
  participant P05 as Bloqueos
  participant P06 as Metadatos
  participant P07 as Almacenamiento
  participant P08 as Versiones
  participant P09 as Auditoría
  participant P10 as Notificaciones
  P01->>P02: LOCK y PUT (HTTPS)
  P02->>P03: Petición validada por límites de tasa
  P03->>P04: Validar identidad y permisos
  P04-->>P03: Resultado
  P03->>P05: Adquirir bloqueo exclusivo
  P05-->>P03: Concedido o en cola
  P03->>P06: Reservar entrada de archivo
  P03->>P07: Escribir contenido
  P07-->>P03: Confirmación
  P03->>P08: Crear versión
  P08-->>P03: Versión creada
  P03->>P09: Registrar evento de escritura
  P03->>P10: Publicar cambio
  P03->>P05: Liberar bloqueo
  P03-->>P01: 201 Created
```

| Paso | Origen | Destino | Mensaje | Sincrónico o asíncrono |
|---|---|---|---|---|
| 1 | P-01 Cliente | P-02 Gateway | LOCK y PUT sobre HTTPS | Sincrónico |
| 2 | P-02 Gateway | P-03 Manejador | Petición tras límites de tasa | Sincrónico |
| 3 | P-03 Manejador | P-04 Autenticación | Validar identidad y permisos | Sincrónico |
| 4 | P-03 Manejador | P-05 Bloqueos | Adquirir bloqueo exclusivo | Sincrónico |
| 5 | P-03 Manejador | P-06 Metadatos | Reservar entrada de archivo | Sincrónico |
| 6 | P-03 Manejador | P-07 Almacenamiento | Escribir contenido | Sincrónico |
| 7 | P-03 Manejador | P-08 Versiones | Crear versión | Sincrónico |
| 8 | P-03 Manejador | P-09 Auditoría | Registrar evento de escritura | UNKNOWN — decisión abierta: C-12, síncrono o asíncrono |
| 9 | P-03 Manejador | P-10 Notificaciones | Publicar cambio | Asíncrono |
| 10 | P-03 Manejador | P-05 Bloqueos | Liberar bloqueo | Sincrónico |

Nota: el orden de los pasos 6 a 8 es el de la visión (s06). No es una decisión: el orden de compromiso entre contenido y metadatos está en C-11 y CVWD-ASR-004.

# Casos de error y compensación

- Bloqueo en conflicto (paso 4): la petición queda en cola (FR-4.4) o se rechaza. RFC 4918 no define cola de bloqueos y rechaza un bloqueo en conflicto (T-03). Respuesta y compensación: UNKNOWN — decisión abierta: arquitecto.
- Fallo de almacenamiento (paso 6): reintento con backoff exponencial (s07). Si el backend no responde, UNKNOWN — decisión abierta: respuesta de fallo; s07 habla de conmutación a almacenamiento secundario.
- Fallo de auditoría (paso 8): si no puede registrarse, se decide si se rechaza la operación (C-12). UNKNOWN — decisión abierta: decisión en G3.
- Fallo tras escribir contenido (pasos 6 a 8): compensación entre contenido y versión (patrón saga, s07). UNKNOWN — decisión abierta: definición de compensación.
- Pérdida del bloqueo por expiración (24 h, FR-4.3): UNKNOWN — decisión abierta: comportamiento en el cliente.

# Evidencia y procedencia

- Secuencia: s06 "Write Path" (pasos de subida, bloqueo, metadatos, almacenamiento, versión, auditoría, búsqueda, notificación y liberación).
- Búsqueda (paso de indexación en s06) no está en esta secuencia: se traslada a un evento asíncrono, marcado como INFERENCE.
- Respuesta 201 Created: s06.
- Errores de cuota (507) y de corrupción (checksum): s05 Edge Cases 2 y 3, no incluidos en esta secuencia.

# Riesgos, dependencias y preguntas abiertas

- C-11: orden de compromiso entre contenido y metadatos.
- C-12: auditoría sin huecos frente a búfer en memoria.
- T-03: RFC 4918 no define carga reanudable; el flujo de subida por bloques queda pendiente.
- Dependencia: la línea base de requisitos aguas arriba está omitida (`x-condition: waived-upstream`).
