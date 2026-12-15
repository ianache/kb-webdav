# G0 — Alcance y fuentes (RUN-001, requirements-engineering)

Evidencia operativa. No implica aprobación. La aprobación la registra solo un humano `human:<id>`.

## Alcance

- Escenario: **greenfield** (sin sistema en operación ni baseline de código; confirmado en architecture-design RUN-001, G0).
- Producto: servicio WebDAV de gestión documental de CloudVault (To-Be).
- Objetivo del run: producir la línea base de requisitos (RCP, historias de usuario, épicas, revisión de criterios) que cierre la dependencia aguas arriba de `architecture-design` RUN-001 (G6).
- Fuera de alcance de este run: la línea base de negocio (BR, IMD, TRM), que la produce `business-knowledge`. Ver "Dependencia".

## Fuentes (sha256)

| Fuente | sha256 |
|---|---|
| raw_content/01-PROBLEM_STATEMENT.md | ecaab397106afa9d093943d71869188aa8c58c752be8679e7fe8e9e454ebdb36 |
| raw_content/02-REQUIREMENTS.md | dbee5bf463124cf8a926595acf7fbfcd86e7c5351fe745702f61b0bd0f034c79 |
| raw_content/03-STAKEHOLDERS_CONTEXT.md | 89fa9c3d67895d8e221922868dea62ed8f44a40fc840a0b2a8487a025101542e |
| raw_content/04-ARCHITECTURAL_CONSTRAINTS.md | 4d426fd86feafad75817b2719e562e86e7aaf3883fd5e485862c848c94f21399 |
| raw_content/05-USE_CASES_SCENARIOS.md | ec29d54b08f319a9b4845281ca1eeaf5fca48000abc0b65f1d552a2943bbf78e |
| raw_content/06-ARCHITECTURE_VISION.md | 307fb5a08330d7831c7573873edecf7ac7f75aad6b8746522c6339724027248b |
| raw_content/07-INTEGRATION_CONSIDERATIONS.md | fa080feb9022c4bf76921d034e54de4e332dcd7120cdb4465bdcfca3fc6183e7 |
| raw_content/README.md | 14790a70ef40e81affcecc3f45d01e66aabe978676fb52729f019520dea84a31 |

## Contradicciones conocidas en las fuentes (heredadas de architecture-design, ACP-001)

- Dos objetivos de RTO/RPO (15 min / 5 min frente a 60 s / 0).
- Disponibilidad 99.95 % frente a 99.9 % (y minutos/mes inconsistentes).
- Límites de tasa y concurrencia (100K req/min frente a 10K req/s por región).
- Retención de auditoría de 10 o 12 años.
- Cifrado en cliente frente a búsqueda, diff y compresión en servidor.
- Edición Office en línea con WOPI, no WebDAV.
- Fechas de hitos: año 2024 en fuentes frente a plazos relativos (M6, M12, M18).

## Dependencia

La línea base de negocio (BR, IMD, TRM) no existe en `business-knowledge` para este proyecto. Sin ella, G2 de este run no puede aprobarse con `stable`. Según el protocolo epistémico, G2 puede aprobarse con `x-condition: waived-upstream` sobre los documentos generados, pero eso no cierra la dependencia de architecture-design RUN-001 (G6 no admite esa marca).

## Plan propuesto

- T01 (G1): Requirements Context Pack, `af-evidence-context-designer`.
- G2: línea base de negocio. Decisión humana: producir BR/IMD/TRM con `business-knowledge` o continuar sin línea base (con excepción registrada).
- T02 (G3): historias de usuario y épicas, `af-user-story-designer`.
- T03 (G4): revisión de criterios de aceptación, `af-acceptance-quality-reviewer`.
- T04 (G5): análisis de impacto, `af-functional-impact-mapper`.
- T05 (G6): paquete y handoff, `af-requirements-pack-publisher`.

## Checklist G0

- [x] Escenario y alcance identificados.
- [x] Fuentes registradas con sha256.
- [x] Contradicciones conocidas declaradas.
- [x] Dependencia de business-knowledge declarada.
- [ ] Aprobación humana: pendiente.
