# T03 — Revisión de criterios de aceptación (2026-12-14)

Revisión de US-001 a US-014 (RCP-001 0.7.0) con el criterio de Given/When/Then y de casos negativos.

## Resultados por historia
| Historia | CA | Given/When/Then | Casos negativos o de error |
|---|---|---|---|
| US-001 | 4 | 4/4 | 4 |
| US-002 | 3 | 3/3 | 3 |
| US-003 | 3 | 3/3 | 3 |
| US-004 | 3 | 3/3 | 1 |
| US-005 | 3 | 3/3 | 2 |
| US-006 | 3 | 3/3 | 3 |
| US-007 | 3 | 3/3 | 0 |
| US-008 | 3 | 3/3 | 1 |
| US-009 | 3 | 3/3 | 3 |
| US-010 | 3 | 3/3 | 1 |
| US-011 | 3 | 3/3 | 1 |
| US-012 | 3 | 3/3 | 2 |
| US-013 | 3 | 3/3 | 0 |
| US-014 | 3 | 3/3 | 2 |

## Hallazgos
- **Estructura:** todos los criterios siguen Given/When/Then.
- **Casos negativos insuficientes:** US-007 y US-013 no tienen ningún caso negativo o de error. US-004, US-008, US-010 y US-011 tienen solo uno.
- **Recomendación:** añadir un criterio negativo en US-007 y US-013, y uno adicional en las cuatro historias con un solo caso.

## Resultado técnico
CONDITIONAL para G4. Los criterios son verificables, pero faltan casos negativos en dos historias y son escasos en cuatro. No es una aprobación.
