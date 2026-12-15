# Validación de G4 tras la reapertura (2026-12-14)

Cambios: BR-002 (nota de fase), BR-003 (conservación permanente, CNF-04), BR-008 (BCAP-006), nuevas BR-018 (token) y BR-019 (límite de tasa; cifra pendiente de confirmar). CTLG-BR regenerado con rules.py build.

## rules.py check business/rules
19 reglas revisadas, 0 errores.

## validate_okf --publication BR-*.md CTLG-BR.md
NO CONFORME: 0

## validate_pathmap --check-catalog BR
{"valid": true, "message": "Catálogo CTLG-BR consistente 1:1 en business/rules (19 documentos)"}
