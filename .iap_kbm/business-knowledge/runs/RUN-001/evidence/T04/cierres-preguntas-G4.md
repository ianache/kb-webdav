# Cierre de preguntas abiertas de BR (human:ilver, 2026-12-14)

Cerradas con KB (9): BR-001 cola FIFO (ASR-004 QA-03); BR-003 12 años (ASR-003 C-06); BR-004 rechazar si la auditoría falla (ASR-003 C-12); BR-006 propagación 5 min (ASR-003 QA-02); BR-012 decisión C-05 ya tomada; BR-014 alcance WOPI a ADR propio; BR-016 20+ son instancias y stores legados son integración (BOQ-09); BR-017 corrección de SRC-07.
Cerrada por decisión humana (1): BR-013 SLA MVP 99.9 %, GA 99.95 %.
Propuestas aceptadas (3): BR-004 sin estados (registro inmutable); BR-009 papelera en fase 1; BR-015 modo offline como requisito.
Quedan 16 preguntas abiertas con responsable, todas de decisión.

## Riesgo aceptado (human:ilver, 2026-12-14)

Se aceptan como riesgo las 16 preguntas abiertas restantes, cada una con su responsable:
BR-001 (coexistencia de bloqueos), BR-002 (versión a eliminar), BR-003 (proceso de eliminación), BR-005 (herencia de ACL, concesión de admin), BR-007 (cuota en fase 1, cuotas por defecto), BR-008 (responsable de la cuarentena), BR-009 (papelera sobre versiones), BR-010 (regiones fuera de la UE, residencia de backups), BR-011 (definición de PII/PHI, proveedor de HSM), BR-012 (datos con cifrado de extremo a extremo), BR-014 (WOPI frente a OneDrive), BR-015 (fase de facturación).

## Respuestas a las 16 preguntas abiertas (human:ilver, 2026-12-14)

Estas respuestas se registran como decisión. Las BR afectadas (001, 002, 003, 005, 007, 008, 009, 010, 011, 012, 013, 014, 015) no se han reeditado: G4 ya está aprobado y editar una BR aprobada reabre el gate.

| BR | Respuesta |
|---|---|
| BR-001 Coexistencia de bloqueos | Un bloqueo exclusivo impide cualquier otro bloqueo de escritura. Pendiente de confirmar si los bloqueos compartidos de lectura conviven con él (Lead Architect). |
| BR-002 Versión a eliminar | Se elimina la versión más antigua al superar el límite (Product Manager). |
| BR-003 Eliminación al vencer | Se archiva en S3 Glacier y se borra solo tras revisión de compliance (CISO). |
| BR-005 Herencia de ACL | Pendiente de diseño (Lead Architect). |
| BR-005 Concesión de admin | Lo concede el administrador del tenant (CISO). |
| BR-007 Cuota en fase 1 | Sí entra en fase 1, porque el flujo 507 ya existe en la integración (Product Manager). |
| BR-007 Cuota por defecto | Pendiente de decisión (VP de Producto). |
| BR-008 Cuarentena | Responsable: Support Manager. |
| BR-009 Papelera y versiones | Pendiente de decisión (Product Manager). |
| BR-010 Regiones fuera de la UE | Definir las regiones para CCPA y LGPD antes de GA (CISO). |
| BR-010 Backups | Los backups siguen la misma residencia que los datos (DevOps Lead). |
| BR-011 PII y PHI | Hace falta una lista de categorías (CISO). |
| BR-011 Proveedor de HSM | Pendiente de decisión técnica (Lead Architect). |
| BR-012 Cifrado extremo a extremo posterior | Se registra como condición y no se implementa en el MVP (CISO). |
| BR-014 WOPI frente a OneDrive | WOPI para edición en navegador. OneDrive queda fuera salvo decisión contraria (VP de Producto). |
| BR-015 Facturación | Fase 2 (Product Manager). |

Las inferencias de esta tabla necesitan confirmación explícita de cada responsable: BR-007 (cuota en fase 1), BR-010 (backups), BR-015 (fase 2).

## Aplicación de respuestas (reapertura de G4, human:ilver, 2026-12-14)

Las BR se regeneraron desde reglas.json. Quedan 7 preguntas abiertas, aceptadas como riesgo: BR-001 (bloqueos compartidos de lectura), BR-005 (herencia de ACL), BR-007 (cuota por defecto), BR-009 (papelera y versiones), BR-010 (regiones CCPA y LGPD antes de GA), BR-011 (lista de PII y PHI, y proveedor de HSM).
