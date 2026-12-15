---
type: ADR
id: "CVWD-ADR-003"
title: "Autenticación de clientes WebDAV nativos con SSO y MFA"
description: "Opciones para autenticar clientes WebDAV nativos (Windows, macOS, Linux, Office) con SSO y MFA, dado el riesgo T-01. Decisión no tomada."
version: "0.1.0"
status: draft
adr_status: Aceptado
x-condition: waived-upstream
owner: "team:architecture"
classification: internal
tags: [architecture, adr, authentication, mfa]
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
  - id: asr-003
    resource: architecture/asrs/asr-003-seguridad-auditoria.md
  - id: acp
    resource: architecture/context/acp-001-webdav-context.md
related: ["CVWD-ASR-003", "CVWD-ADR-005"]
---

# CVWD-ADR-003 — Autenticación de clientes WebDAV nativos con SSO y MFA

- **Estado:** Aceptado
- **Fecha:** 2026-12-14
- **Decisor:** arquitecto líder (pendiente de asignar por nombre en G3)
- **ASR relacionados:** CVWD-ASR-003 (QA-01 a QA-03)
- **Depende de / Reemplaza a:** —

## Contexto y drivers

- FACT: autenticación multiprotocolo Basic, Digest, OIDC, SAML2 y OAuth2 (FR-2.1, s02); MFA por TOTP y U2F (FR-2.5, s02).[^s02]
- FACT: "montar sin configuración" en Windows/Mac/Linux (NFR-5.2, s02); SSO con AD, LDAP, Okta, Azure AD o Auth0 (s07).[^s02][^s07]
- FACT: credenciales en caché 1 h si cae el proveedor de identidad (s07); revocación inmediata en s05 Scenario C.[^s07][^s05]
- INFERENCE (T-01, no verificado): los clientes WebDAV nativos no completan flujos OIDC/SAML interactivos con MFA; por eso "montar sin configuración" con SSO y MFA puede no ser posible.
- INFERENCE (T-06): U2F está reemplazado por WebAuthn/FIDO2.
- UNKNOWN: qué prevalece si cae el proveedor de identidad (C-13).

## Escenarios de calidad afectados

| ID | Atributo | Fuente | Estímulo | Artefacto | Entorno | Respuesta | Medida | Prioridad |
|---|---|---|---|---|---|---|---|---|
| QA-01 | Seguridad | Cliente no autenticado (CVWD-ASR-003 QA-01) | Petición sin credenciales válidas | Gateway y autenticación | Normal | Rechazo y registro | Cero accesos sin autenticar | Alta |
| QA-02 | Seguridad | Administrador (CVWD-ASR-003 QA-02) | Cambio de permisos | ACL | Normal | Aplicación inmediata | UNKNOWN (C-13) | Alta |
| QA-03 | Seguridad | Ataque de credenciales (CVWD-ASR-003 QA-03) | Credenciales comprometidas | Autenticación | Normal | Bloqueo o revocación | UNKNOWN | Alta |
| QA-04 | Usabilidad | Usuario final (s02 NFR-5.2) | Montaje del recurso | Cliente nativo | Windows, Mac, Linux | Montaje sin configuración manual | Sin cifra en fuente | Media |

## Opciones consideradas

Las opciones y sus pros y contras son una reconstrucción del agente. El decisor no registró el análisis de alternativas.

- **O-1. SSO interactivo en navegador (OIDC/SAML) para cualquier cliente nativo.** Pros: un solo flujo de identidad; MFA del proveedor. Contras: T-01, los clientes nativos no lo soportan de forma fiable; obliga a configuración manual (incumple NFR-5.2).
- **O-2. Credencial de aplicación por dispositivo, emitida tras SSO+MFA en la web.** Pros: el cliente nativo usa un token revocable; MFA se cumple en el alta; compatible con NFR-5.2 tras el alta. Contras: un paso de configuración inicial; gestión de tokens.
- **O-3. Basic o Digest sobre TLS con contraseña, sin MFA en el cliente.** Pros: sencillo y compatible. Contras: incumple FR-2.5 y CMP-1; no cumple la revocación inmediata.
- **O-4. No hacer nada (sin autenticación nativa en MVP).** Pros: alcance. Contras: no cumple FR-2.1 ni las 3 ventas pendientes de s03.

## Decisión

Decidida (recomendación aplicada, pendiente de aprobación humana en G3): **O-2 para clientes nativos y OIDC/SAML en la web**, porque T-01 es un riesgo que debe verificarse antes de depender de O-1 y O-2 cumple MFA y revocación.

Sub-decisiones no tomadas: vida útil de los tokens de dispositivo, comportamiento si cae el proveedor de identidad (C-13) y si la verificación de T-01 invalida O-1.

## Representación visual

Diagrama del alcance de la decisión y sus relaciones, con los elementos del catálogo y los puntos de variación.

```mermaid
flowchart LR
    subgraph ALCANCE["Alcance de la decisión"]
        E01["E01 Cliente nativo"]
        E02["E02 Navegador (web)"]
        E03["E03 Servicio de autenticación"]
        E04["E04 Proveedor de identidad"]
        E05["E05 Registro de dispositivos"]
    end
    E02 -->|"OIDC / SAML + MFA"| E04
    E04 -->|"afirmación"| E03
    E03 -->|"emite token de dispositivo (O-2)"| E05
    E01 -->|"token de dispositivo"| E03
    E01 -.->|"SSO interactivo (O-1, T-01)"| E04
```

### Catálogo de elementos

| ID | Elemento | Descripción | ¿Punto de variación? | VP | Trazabilidad |
|---|---|---|---|---|---|
| E01 | Cliente nativo | Windows, Mac, Linux, Office | Sí | VP-01 | CVWD-ASR-003 QA-01 |
| E02 | Navegador | Acceso web con SSO | No | — | s02 FR-2.1 |
| E03 | Servicio de autenticación | Valida identidad y emite tokens | No | — | CVWD-ASR-003 QA-01 |
| E04 | Proveedor de identidad | AD, LDAP, Okta, Azure AD, Auth0 | No | — | s07 |
| E05 | Registro de dispositivos | Revocación de tokens | Sí | VP-02 | CVWD-ASR-003 QA-02 |

### Puntos de variación

| ID | Dimensión de variación | Variantes | Momento de vinculación | Valor por defecto | Responsable | Relación ATAM |
|---|---|---|---|---|---|---|
| VP-01 | Forma de autenticación del cliente nativo | Credencial de dispositivo (O-2); SSO interactivo (O-1); Basic/Digest (O-3) | diseño | Credencial de dispositivo (recomendación) | arquitecto líder | Riesgo R-01 |
| VP-02 | Vida útil y revocación del token | Por dispositivo, por usuario, por política | diseño | Por dispositivo, revocable (recomendación) | arquitecto líder | Compromiso T-01 |

## Evaluación ATAM

| Tipo | ID | Descripción | Escenario | Atributos en conflicto | Mitigación o condición |
|---|---|---|---|---|---|
| Sensibilidad | S-01 | La facilidad de montaje depende de la forma de autenticación elegida | QA-04 | Usabilidad frente a seguridad | Medir en piloto |
| Compromiso | T-01 | MFA en el alta frente a montaje sin configuración | QA-04 | Seguridad frente a usabilidad | Alta única con MFA |
| Riesgo | R-01 | T-01 no verificado: O-1 puede no ser viable | QA-01 | Seguridad frente a usabilidad | Prueba de concepto con cliente de Windows y de Finder |
| No-riesgo | N-01 | Cualquier opción rechaza accesos sin credencial | QA-01 | — | Ninguna |

## Consecuencias

- **Positivas:** O-2 evita depender de flujos interactivos en clientes nativos y permite revocación.
- **Negativas y riesgos:** un paso de alta; gestión de tokens; cumplimiento de NFR-5.2 solo tras el alta.
- **Impacto en pruebas:** prueba de revocación inmediata (C-13) y de flujo de alta en cada cliente.

## Riesgos, dependencias y preguntas abiertas

- Decisiones de VP-01 y VP-02 aplicadas (recomendación); pendientes de aprobación humana en G3.
- T-01 y T-06 del ACP: verificar antes de G3.
- C-13: qué prevalece si cae el proveedor de identidad.
- Dependencia: ADR-005 (auditoría de accesos).

## Evidencia y procedencia

- FACT: citas a s02, s04, s05 y s07.
- INFERENCE: T-01 y T-06 (no en fuentes).
- UNKNOWN: vida útil de tokens y comportamiento ante caída del IdP.

[^s02]: `raw_content/02-REQUIREMENTS.md`
[^s05]: `raw_content/05-USE_CASES_SCENARIOS.md`
[^s07]: `raw_content/07-INTEGRATION_CONSIDERATIONS.md`
