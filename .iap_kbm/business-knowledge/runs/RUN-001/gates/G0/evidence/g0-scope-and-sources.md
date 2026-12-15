# G0 — Alcance y fuentes (business-knowledge RUN-001)

Evidencia operativa. No implica aprobación. La aprobación la registra solo un humano `human:<id>`.

## Objetivo

Construir la línea base de conocimiento de negocio del servicio WebDAV de gestión documental de CloudVault Inc.: BCP y BO (G1), STK y BCAP (G2), TRM (G3), BR (G4), IMD y BSN (G5) y handoff G6. Esta línea base es la dependencia upstream de `requirements-engineering` RUN-001 (su gate G2 se aprueba con el handoff G6 de este run o con una decisión humana explícita de continuar sin él).

## Escenario y producto

- Escenario: **greenfield** (`workflow.py init --scenario greenfield`, sin `--omit`).
- Producto: servicio WebDAV HTTP de gestión documental (To-Be), que sustituye el acceso FTP legacy y las APIs propietarias de 50+ clientes empresariales (fuente: SRC-01).
- Fuera de alcance de este run: requisitos funcionales detallados y criterios de aceptación (los produce `requirements-engineering`), y decisiones de arquitectura (`architecture-design`).

## Fuentes autorizadas (sha256 verificados contra el run de requirements-engineering)

| ID | Recurso | sha256 |
|---|---|---|
| SRC-01 | raw_content/01-PROBLEM_STATEMENT.md | ecaab397106afa9d093943d71869188aa8c58c752be8679e7fe8e9e454ebdb36 |
| SRC-02 | raw_content/02-REQUIREMENTS.md | dbee5bf463124cf8a926595acf7fbfcd86e7c5351fe745702f61b0bd0f034c79 |
| SRC-03 | raw_content/03-STAKEHOLDERS_CONTEXT.md | 89fa9c3d67895d8e221922868dea62ed8f44a40fc840a0b2a8487a025101542e |
| SRC-04 | raw_content/04-ARCHITECTURAL_CONSTRAINTS.md | 4d426fd86feafad75817b2719e562e86e7aaf3883fd5e485862c848c94f21399 |
| SRC-05 | raw_content/05-USE_CASES_SCENARIOS.md | ec29d54b08f319a9b4845281ca1eeaf5fca48000abc0b65f1d552a2943bbf78e |
| SRC-06 | raw_content/06-ARCHITECTURE_VISION.md | 307fb5a08330d7831c7573873edecf7ac7f75aad6b8746522c6339724027248b |
| SRC-07 | raw_content/07-INTEGRATION_CONSIDERATIONS.md | fa080feb9022c4bf76921d034e54de4e332dcd7120cdb4465bdcfca3fc6183e7 |
| SRC-08 | raw_content/README.md | 14790a70ef40e81affcecc3f45d01e66aabe978676fb52729f019520dea84a31 |

Las fuentes no contienen información de negocio ajena a este caso de estudio. Toda afirmación de la línea base debe citar SRC-NN y su ubicación.

## Contradicciones que afectan a la línea base de negocio

Heredadas del RCP-001 de requirements-engineering (ver su registro de evidencia):

- RTO/RPO y disponibilidad (99.95 % frente a 99.9 %): afectan a objetivos y KPI técnicos de BO.
- Escenario: G0 declara greenfield, pero las fuentes exigen compatibilidad con stores y sistemas legados (Oracle 11g, PostgreSQL 9.6, backend de 10+ años). Afecta a BCP (restricciones) y a IMD.
- Fechas de hitos: fuentes con 2024 frente a hitos relativos M6/M12/M18. Afecta a BCP (horizonte).
- Retención de auditoría 10 frente a 12 años: afecta a reglas (BR) de retención.

Estas contradicciones no se resuelven en G0; el run debe registrarlas como preguntas abiertas y no inventar valores.

## Dependencias

- Ninguna upstream para G0.
- Downstream: `requirements-engineering` RUN-001 (G2), que consume este run.

## Owner propuesto

`human:ilver` (provisional; las fuentes no identifican un responsable de negocio). Confirmar en la aprobación de G0.

## Checklist G0

- [x] Objetivo y producto identificados.
- [x] Escenario declarado (greenfield) y sin omisiones.
- [x] Fuentes registradas con sha256.
- [x] Contradicciones con impacto de negocio declaradas.
- [x] Dependencia downstream declarada.
- [ ] Owner confirmado (provisional).
- [ ] Aprobación humana: pendiente.
