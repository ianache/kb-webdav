# G2 — ASR y solución (RUN-001)

Evidencia operativa. No implica aprobación. La aprobación la registra solo un humano `human:<id>`.

## Artefactos

| Archivo | Tipo | Estado si se aprueba G2 |
|---|---|---|
| `architecture/asrs/asr-001-disponibilidad-recuperacion.md` | ASR | `draft`; `x-condition: waived-upstream` (excepción de G1) |
| `architecture/asrs/asr-002-rendimiento-latencia.md` | ASR | `draft`; `x-condition: waived-upstream` |
| `architecture/asrs/asr-003-seguridad-auditoria.md` | ASR | `draft`; `x-condition: waived-upstream` |
| `architecture/asrs/asr-004-escalabilidad-concurrencia.md` | ASR | `draft`; `x-condition: waived-upstream` |
| `architecture/solutions/dasp-001-solucion-webdav.md` | DASP | `draft`; `x-condition: waived-upstream` |
| `architecture/views/c4/c4-002-contenedores-webdav.md` | C4 | `draft`; `x-condition: waived-upstream` |
| `architecture/views/sequences/seq-001-escritura-webdav.md` | SEQ | `draft`; `x-condition: waived-upstream` |
| `architecture/views/sequences/seq-002-conmutacion-por-fallo.md` | SEQ | `draft`; `x-condition: waived-upstream` |

Los documentos no han sido promovidos a `stable`. Esa promoción solo ocurre con `approve-gate` de un humano.

## Checklist (STD G2)

- [x] Inputs y versiones identificados: raw_content 01 a 07 y README; ACP `CVWD-ACP-001` y C4 `CVWD-C4-001` (G1 aprobado con excepción CA-04.3).
- [x] Fuentes reales y afirmaciones clasificadas: FACT, INFERENCE, ASSUMPTION y UNKNOWN en cada ASR y SEQ.
- [x] Validadores: `validate_okf.py` PASS en los 8 documentos; `validate.py` de la skill PASS; `validate_pathmap.py` PASS por tipo y ruta (ASR → `asrs/`, DASP → `solutions/`, C4 → `views/c4/`, SEQ → `views/sequences/`).
- [x] Contradicciones, riesgos y preguntas abiertas visibles: C-02, C-03, C-04, C-05, C-06, C-07, C-08, C-09, C-10, C-11, C-12, C-13, C-14; T-01 a T-06 marcados como INFERENCE por verificar.
- [ ] Dependencias y decisiones humanas registradas: pendiente de revisión humana.
- [ ] Aprobación humana documentada: pendiente.

## Decisiones que G2 NO toma (quedan para G3 o para el arquitecto)

- C-02 (RTO/RPO), C-04 (99.95 % o 99.9 %), C-08 (percentil), C-03 (cifra de transferencia inalcanzable).
- C-05 y C-07 (límites de tasa y techo de usuarios y archivos).
- C-06 (retención de auditoría), C-09 (cifrado en cliente), C-10 (residencia y borrado GDPR), C-12 (rechazo si no se audita), C-13 (revocación frente a caché).
- C-11 (activo-activo o región de origen).
- C-14 (backends adicionales) y la relación S-01 → X-04 (sistemas heredados).
- D-01 a D-09 del ACP: candidatos para G3, sin ADR.
- Tecnologías de los contenedores de C4-002: `[PENDIENTE]` hasta G3.

## Verificación pendiente

- T-01 (SSO con MFA en clientes nativos), T-02 (límite de descarga de Windows), T-03 (cargas reanudables y colas de bloqueo fuera de RFC 4918), T-04 (WOPI para Office), T-05 (versiones de software fuera de soporte), T-06 (U2F reemplazado por WebAuthn/FIDO2): sin prueba de concepto ni documentación de proveedor.
- Revisión visual de los diagramas Mermaid de CVWD-DASP-001, CVWD-C4-002, CVWD-SEQ-001 y CVWD-SEQ-002: no realizada.

## Dependencias aguas arriba

- Línea base de requirements-engineering y business-knowledge: omitida en G0. Todos los documentos de G2 llevan `x-condition: waived-upstream`, según la excepción CA-04.3 aprobada en G1.
