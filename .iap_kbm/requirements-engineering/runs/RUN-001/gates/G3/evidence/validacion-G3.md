# Validación G3 (RUN-001, T02)

- us_ids.py check: 14 US y 4 épicas, 0 errores, 0 avisos.
- validate_us_body.py: 14 US, 0 errores, 63 avisos (IDs internos PR, EVD, C, R, V, CNF y T-BLOQUEO sin documento en el workspace; términos "completa", "completo" y "válido" en criterios sin definir). Se registran como preguntas abiertas pendientes de revisión.
- validate_okf.py --publication: OK en los 18 archivos.
- Estado de las US: draft (preguntas PR-NN que bloquean criterios).
- Pendientes no cubiertos por historias: búsqueda (FR-7.1), colaboración (FR-6), residencia UE (BR-010), WOPI (BR-014), modo offline (BR-015), correo transaccional, facturación (fase 2), MFA obligatorio.
- Contradicciones de fuente: IMD-001 sección 6 describe BR-003 como borrado tras revisión, pero BR-003 fija conservación permanente (CNF-04); BR-013 fija 99.9 % para el MVP y el RCP usa 99.95 %.
