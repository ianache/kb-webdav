# G3 — Decisiones y ADR (RUN-001)

Evidencia operativa. No implica aprobación. La aprobación la registra solo un humano `human:<id>`.

**Estado:** las recomendaciones del agente se han aplicado a los ADR (`adr_status: Aceptado`), a petición del arquitecto. La aprobación de G3 sigue pendiente.

## Decisiones aplicadas (pendientes de aprobación humana)

| ADR | Decisión aplicada | Alternativas descartadas o diferidas |
|---|---|---|
| `architecture/adrs/adr-001-consistencia-topologia-escritura.md` (CVWD-ADR-001) | O-2: región de origen por cliente en MVP; evolución a O-1 condicionada a verificar C-10 y coste | O-1 diferida; O-3 y O-4 descartadas |
| `architecture/adrs/adr-002-recuperacion-ante-desastres.md` (CVWD-ADR-002) | O-2: secundaria caliente, RTO 15 min, RPO 5 min (fija C-02) | O-1 diferida si se confirma RTO 60 s y RPO 0; O-3 y O-4 descartadas |
| `architecture/adrs/adr-003-autenticacion-clientes-nativos.md` (CVWD-ADR-003) | O-2: token de dispositivo tras SSO+MFA en la web | O-1 pendiente de verificar T-01; O-3 y O-4 descartadas |
| `architecture/adrs/adr-004-cifrado-contenido.md` (CVWD-ADR-004) | O-1: cifrado en servidor con HSM y CMK por cliente | O-2 extremo a extremo diferida (C-09); O-3 descartada |
| `architecture/adrs/adr-005-auditoria-escritura.md` (CVWD-ADR-005) | O-2: outbox durable, rechazo de la operación si no puede persistir | O-1 descartada por disponibilidad del bus; O-3 descartada (NFR-4.5) |

Todos los ADR: `status: draft`, `x-condition: waived-upstream`.

## Checklist (STD G3)

- [x] Inputs y versiones identificados: raw_content 02, 04, 05, 06, 07; ACP; ASR 001 a 004; DASP-001; C4-002; SEQ-001 y SEQ-002; G2 aprobado.
- [x] Fuentes reales y afirmaciones clasificadas: FACT, INFERENCE, ASSUMPTION y UNKNOWN en cada ADR.
- [x] `validate.py` de la skill (frontmatter y cuerpo ADR): PASS en los 5 ADR, tras aplicar las recomendaciones.
- [x] `validate_okf.py`: PASS en los 5 ADR.
- [x] `validate_pathmap.py` (tipo ADR → `architecture/adrs/`): PASS en los 5 ADR.
- [x] Catálogo de elementos cubre todos los E-nn de cada diagrama.
- [x] Puntos de variación VP-nn con dimensión, variantes, momento de vinculación y responsable.
- [x] Evaluación ATAM; cada escenario referencia un QA-nn de su propia tabla.
- [ ] Diagramas Mermaid renderizados con `mmdc`: **no ejecutado**.
- [ ] Verificación de T-01 a T-06 (ACP): **no realizada**. ADR-003 depende de T-01 y T-06.
- [ ] Aprobación humana documentada: pendiente.

## Puntos abiertos que siguen sin decidir

- C-04 (SLA 99.95 % o 99.9 %).
- C-06 (retención de auditoría de 10 o 12 años).
- C-09 (cifrado en cliente) y C-10 (residencia y borrado GDPR).
- C-13 (revocación frente a caché de credenciales).
- D-02 y D-03 (Go, Kubernetes e Istio): sin ADR propio; confirmar o abrir ADR.
- Vida útil de los tokens de dispositivo (ADR-003).
- Failback de CVWD-SEQ-002: contradicción interna de s05 (paso 8 frente a "sin intervención manual").
