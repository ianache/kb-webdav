# Validación de G5 tras resolver IM-Q1..Q6 y BSN-Q1..Q2 (2026-12-14)

## check_model IMD-001
AVISO '(derivado)' está en la tabla de conceptos pero en ningún diagrama.
AVISO '—' está en la tabla de conceptos pero en ningún diagrama.
10 conceptos en diagramas, 8 relaciones, 1 conceptos con diagrama de estados, 0 errores, 2 avisos.

## check_scenario BSN-001
business/scenarios/BSN-001-edicion-con-bloqueo.md: OK
  nota: sin --workspace: no se verific� la existencia de BR ni TRM

## validate_okf --publication
business/information-model/IMD-001-servicio-webdav.md: OK (perfil documental; no aprobaci�n humana)
business/scenarios/BSN-001-edicion-con-bloqueo.md: OK (perfil documental; no aprobaci�n humana)

## validate_pathmap
usage: validate_pathmap.py [-h] [--workspace WORKSPACE] [--type TYPE]
                           [--file FILE] [--override OVERRIDE]
                           [--check-catalog {BR,TRM}]
validate_pathmap.py: error: --type y --file son obligatorios (o usa --check-catalog)
