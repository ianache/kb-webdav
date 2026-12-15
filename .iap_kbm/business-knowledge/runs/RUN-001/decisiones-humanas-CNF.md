# Decisiones humanas sobre conflictos CNF y riesgos aceptados (RUN-001, 2026-12-14)

Registradas por human:ilver. No modifican artefactos aprobados; su aplicación a BCP, BR, IMD y BSN queda pendiente de un lote de revisión.

| ID | Conflicto | Decisión | Consecuencia para la KB |
|---|---|---|---|
| CNF-06 | Usuarios concurrentes: 100K frente a 1M | 100K conexiones concurrentes es el requisito. 1M queda como horizonte de crecimiento | Fuentes: NFR-2.1 y SRC-07 L133 |
| CNF-04 | Retención de auditoría: 12 años frente a 10 | 12 años, de forma permanente. Los registros no se borran nunca | BR-003 dice "borrado solo tras revisión de compliance" y queda en contradicción con esta decisión: hay que reescribirla (archivo permanente en S3 Glacier, sin borrado) |
| CNF-08 | Fase móvil | Enero de 2027 | Con G1 aprobado el 2026-12-13, enero de 2027 es aproximadamente el mes 13, dentro de la ventana M12–18 de SRC-06 |
