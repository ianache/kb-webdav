# G0 — Alcance, escenario, fuentes y plan (RUN-001)

Producido por `architecture-design-orchestrator` 0.12.4 el 2026-12-13. Evidencia operativa, no es un documento OKF. No implica aprobación.

## 1. Alcance propuesto

Diseño de arquitectura del **WebDAV Document Management Service** de CloudVault Inc., que reemplaza FTP y protocolos propietarios (FACT, `01-PROBLEM_STATEMENT.md`).

- Dentro: contexto y evidencia, ASR y alternativas de solución, ADR y handoff a desarrollo.
- Fuera: código, infraestructura, conformidad (G4), evolución y drift (G5).
- El material se declara caso de estudio para probar el plugin (FACT, `README.md`).

## 2. Escenario

`greenfield`: G0, G1, G2, G3, G6.

INFERENCE: hay integración con sistemas previos (almacenamiento de más de 10 años, Oracle 11g, PostgreSQL 9.6), pero no se entregó código ni baseline verificable. Si existen y se aportan, corresponde `brownfield` (añade G4) en un run nuevo.

Omisiones registradas: G4 y G5.

## 3. Fuentes (sha256)

| Fuente (`raw_content/`) | sha256 |
|---|---|
| 01-PROBLEM_STATEMENT.md | ecaab397106afa9d093943d71869188aa8c58c752be8679e7fe8e9e454ebdb36 |
| 02-REQUIREMENTS.md | dbee5bf463124cf8a926595acf7fbfcd86e7c5351fe745702f61b0bd0f034c79 |
| 03-STAKEHOLDERS_CONTEXT.md | 89fa9c3d67895d8e221922868dea62ed8f44a40fc840a0b2a8487a025101542e |
| 04-ARCHITECTURAL_CONSTRAINTS.md | 4d426fd86feafad75817b2719e562e86e7aaf3883fd5e485862c848c94f21399 |
| 05-USE_CASES_SCENARIOS.md | ec29d54b08f319a9b4845281ca1eeaf5fca48000abc0b65f1d552a2943bbf78e |
| 06-ARCHITECTURE_VISION.md | 307fb5a08330d7831c7573873edecf7ac7f75aad6b8746522c6339724027248b |
| 07-INTEGRATION_CONSIDERATIONS.md | fa080feb9022c4bf76921d034e54de4e332dcd7120cdb4465bdcfca3fc6183e7 |
| README.md | 14790a70ef40e81affcecc3f45d01e66aabe978676fb52729f019520dea84a31 |

Ninguna declara `status: stable` ni aprobación. Las cinco "decisiones" del `README.md` y la visión de `06` se tratan como **propuestas**, no como decisiones aprobadas.

## 4. Plan y enrutamiento (pathmap 1.3.0)

| Tarea | Skill | Gate de entrada → cierre | Tipos → carpeta |
|---|---|---|---|
| T01 | context-and-evidence-designer | G0 → G1 | ACP → `architecture/context/`; C4 → `architecture/views/c4/` |
| T02 | asr-and-solution-designer | G1 → G2 | ASR → `architecture/asrs/`; DASP → `architecture/solutions/`; C4; SEQ → `architecture/views/sequences/` |
| T03 | decision-governor | G2 → G3 | ADR → `architecture/adrs/` |
| T04 | development-handoff | G3 → G6 | ADH → `architecture/handoffs/`; DASP; C4; SEQ |

No hay overrides de ruta.

## 5. Contradicciones e inviabilidades detectadas

| ID | Hallazgo | Evidencia | Se resuelve antes de |
|---|---|---|---|
| C-01 | Cronograma vencido: MVP 06/2024 y GA 09/2024, hoy 2026-12-13. Además conviven 6 meses (MVP), 12 meses (mercado), 18 meses (SOC2) y 24 meses (proyecto). | 04 Schedule; 03 L8, L14; README | G1 |
| C-02 | RTO/RPO: 15 min / 5 min frente a 60 s / 0 s; `07` exige RPO 0. | 02 NFR-3.2; 05 UC-4; 07 Reliability | G2 |
| C-03 | NFR-1.1 es físicamente imposible: 100 MB a 1 Mbps requieren al menos 800 s, no menos de 2 s. | 02 NFR-1.1 | G2 |
| C-04 | 99.95 % de disponibilidad permite unos 22 min/mes, no 43 (43 corresponde a 99.9 %). | 03 KPIs; 07 Reliability | G2 |
| C-05 | Límite global de tasa: 100K req/min (~1.7K req/s) frente a 10K req/s por región y 1M req/s global. | 02 NFR-4.3, NFR-2.2; 04 Scaling | G2 |
| C-06 | Retención de auditoría: 12 años frente a 10 años. | 04 L27, L98; 06 comp. 8 | G2 |
| C-07 | Concurrencia 100K frente a 1M usuarios; 1M+ frente a 1B archivos por cliente. | 02 NFR-2; 04; 07 | G2 |
| C-08 | Latencia <100 ms expresada como p99, p95 (con p99 <200 ms) o sin percentil. | 01; 02 NFR-1.3; 07 | G2 |
| C-09 | Cifrado en cliente frente a búsqueda full-text, diff y compresión en servidor. | 05 Escenario B; 02 FR-3.3, FR-5.3, FR-7.1 | G3 |
| C-10 | Residencia de datos (GDPR) frente a replicar entre regiones datos y log de transacciones; auditoría inmutable frente a borrado GDPR. | 02 NFR-3.4; 04; 07 | G3 |
| C-11 | "Sin conflictos perdidos" frente a last-writer-wins y consistencia eventual; consistencia fuerte de locks y permisos en activo-activo de 3 regiones sin topología definida (la visión usa leader-follower). | 05 UC-2, Edge 4; 04; 06 | G3 |
| C-12 | Auditoría "sin huecos" frente a búfer en memoria cuando cae la cola. | 05 UC-5; 07 Message Queue | G3 |
| C-13 | Revocación en tiempo real y zero-trust frente a cachear credenciales 1 h si cae el IdP. | 03 CISO; 07 Identity | G3 |
| C-14 | "20+ backends de almacenamiento" frente a 4–5 nombrados. | 01 L46; 02 FR-5.1; 04 | G1 |
| C-15 | Presupuesto de nube $500K/año frente a ingesta de auditoría de 100 TB/mes (con 100 TB de datos el año 1), 3 regiones activas y miles de instancias. Requiere dimensionamiento; no se ha calculado costo. | 03; 06 comp. 1, 8 | G2 |
| C-16 | Experiencia en Go "alta" frente a "talento Go escaso, requiere ramp-up". No hay dotación móvil declarada. | 04 Team; README Decision 2; 03 | G3 |

## 6. Clasificación

- **FACT:** lo citado arriba está escrito en las fuentes.
- **INFERENCE:** escenario greenfield; C-03, C-04 y C-05 se derivan por cálculo.
- **ASSUMPTION:** las fuentes representan la intención vigente aunque estén fechadas en 2024-Q1.
- **UNKNOWN:** fechas vigentes; existencia de código o sistema actual; volumen y perfil de carga reales; costo; quién actúa como arquitecto aprobador.

## 7. Dependencia aguas arriba (CA-04.3)

No existe línea base `stable` de requirements-engineering ni de business-knowledge. Si se continúa sin ella, los documentos OKF llevan `x-condition: waived-upstream` y su promoción a `stable` queda bloqueada hasta cerrar la dependencia.

`approve-gate` promueve a `stable` y limpia `x-condition`. Por tanto, aprobar G1–G6 con `approve-gate` no es compatible con ese bloqueo mientras la dependencia siga abierta. El arquitecto debe decidirlo antes de aprobar G1.

## 8. Decisiones requeridas en G0

1. Confirmar alcance, escenario `greenfield` y las 8 fuentes.
2. Dependencia aguas arriba: (a) producir primero la línea base de requisitos o (b) continuar con `waived-upstream`, con artefactos en `draft`.
3. C-01: fijar el cronograma vigente.
4. Las demás contradicciones pueden entrar en G1 como preguntas abiertas y cerrarse en el gate indicado.
