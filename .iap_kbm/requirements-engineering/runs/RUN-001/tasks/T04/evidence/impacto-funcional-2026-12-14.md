# T04 — Impacto funcional (2026-12-14)

Superficie de cambio derivada de RCP-001 0.7.0 y de las historias RCP-001-US-001 a US-014 con sus decisiones registradas.

## Superficies afectadas
| Superficie | Historias | Cambio por decisión | Certeza |
|---|---|---|---|
| Autenticación y sesión | US-001 | Timeout configurable por cliente (1 h por defecto); MFA obligatorio en el alta | confirmed (decisión) |
| Autorización por operación | US-002, US-003 | Mapa de permisos por operación; caché de 60 min al caer el IdP | confirmed (decisión) |
| Operaciones WebDAV de documentos | US-004 | PUT y GET como subida y descarga; subida reanudable | confirmed |
| Cuota | US-005 | 50 GB por defecto; cuota solo sobre documentos actuales | confirmed |
| Versiones y restauración | US-007 | Retención de 1 año; restaurar crea versión nueva | confirmed |
| Bloqueos | US-008, US-009 | Keepalive no extiende las 24 h; solo el exclusivo bloquea escrituras | confirmed |
| Papelera | US-010 | Restaurar exige permiso de borrado | confirmed |
| Auditoría | US-011, US-012 | Se auditan lecturas; si no se escribe el registro, se rechaza; archivo a 12 años con recuperación en 24 h | confirmed |
| Cifrado y claves | US-013 | PII según GDPR en MVP; PHI en fase 2; rotación anual de claves | confirmed (PHI y rotación) / suspected (lista PII pendiente del CISO) |
| API y tasa | US-014 | 1.000 por minuto por usuario, 100.000 global, 429 con Retry-After | confirmed |

## Documentos de la KB afectados
- RCP-001 0.7.0: ya incorpora todas las decisiones (aprobado en G1).
- Historias y épicas: US-001 a US-014 y EPC-001 a EPC-004 (stable tras G3).
- business-knowledge: BR-007, BR-019 e IMD-001 ya actualizados y aprobados; BR-011 con lista PII pendiente (riesgo aceptado).
- Arquitectura: ADR-003, ADR-004 y ADR-005 en borrador (riesgo aceptado en G3); ASR-003 corregido; CLAUDE.md del proyecto con keepalive contradictorio (sin cambios por decisión).

## Huecos
- Lista de categorías PII del CISO (BR-011).
- Casos negativos de US-007, US-013, US-004, US-008, US-010 y US-011 (riesgo aceptado en G4).
- No hay análisis de impacto sobre código o pruebas: fuera de alcance de requirements.

## Resultado técnico
CONDITIONAL. Requiere aceptación humana de los huecos anteriores para READY. No es una aprobación.
