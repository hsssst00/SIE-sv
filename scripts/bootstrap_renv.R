# Bootstrap del entorno reproducible del proyecto.
# Correr una sola vez, en una máquina con R y acceso a CRAN.
# Genera el renv.lock real. Ya se ejecutó: el renv.lock vigente salió de renv::snapshot() (checklist B de la Fase 0
# de SIE-sv). Antes decía que el repositorio se creó sin acceso a CRAN y que este paso no se había ejecutado
# (revisión independiente del 2026-12-08, M5).
#
# Uso:
#   source("scripts/bootstrap_renv.R")

if (!requireNamespace("renv", quietly = TRUE)) {
  install.packages("renv")
}

renv::init(bare = TRUE)

# Paquetes fijados en ADR-009 — no añadir aquí sin registrar el ADR correspondiente.
paquetes <- c(
  "pointblank",   # validación de esquema (ADR-005)
  "seasonal",     # ajuste estacional X-13ARIMA-SEATS (ADR-001, ADR-004)
  "jsonlite",     # lectura de datapackage.json
  "here",         # rutas relativas al proyecto
  "testthat",     # pruebas
  # --- Fase 2, agregados despues de ADR-009 conforme fueron haciendo falta -------------
  "chromote",     # navegador headless para el portal del BCR — ADR-009 2026-08-20
  # Agregados el 2026-08-28 (hallazgo M1 de la auditoria de Fase 2): los tres se usan en
  # codigo commiteado y ninguno estaba declarado. digest venia funcionando como dependencia
  # transitiva ajena; con lib_adquisicion.R -el nucleo de Fase 2- haciendo library(digest),
  # esa excepcion dejo de sostenerse (la propia salvedad de verificar_fuente_celda.R lo
  # anticipaba). polite y readxl no estaban NI EN renv.lock: en una maquina limpia tras
  # renv::restore(), verificar_robots_ut.R y calendario_bcr_extraer.R no arrancaban.
  "digest",       # sha256 en lib_adquisicion.R, verificar_fuente_celda.R, verificar_l0_fisico.R
  "readxl",       # lectura del calendario de divulgacion en calendario_bcr_extraer.R
  # Agregados el 2026-09-17 (hallazgo I3 de la revision independiente de Fase 3): mismo patron
  # que M1/el bloque anterior -- se usaban en codigo commiteado (validate_catalogs.R,
  # ut_demanda_serie.R, calendario_bcr_extraer.R) sin estar declarados aqui ni en DESCRIPTION,
  # aunque ya estaban en renv.lock como dependencia transitiva.
  "stringr",      # calendario_bcr_extraer.R
  "pkgload",      # carga siesv desde el repositorio: Makefile, scripts/ y pruebas (SV1-05). Ya llegaba por testthat.
  "codetools"     # guarda de variables libres en tests/test-paquete.R (decision de Harold del 2026-12-12)
  # SIE-sv, Fase 1 (2026-12-12, SV1-07): salen duckdb (ADR-005), xml2 (ADR-009) y dplyr, que ningun codigo usa;
  # dplyr y xml2 siguen en renv.lock como dependencias de pointblank y gt, y duckdb sale tambien del lock
  # (decision de Harold del 2026-12-12; notas en ADR-005 y ADR-009).
  # SIE-sv, Fase 1 (2026-12-11): polite salio con UT (su unico usuario era verificar_robots_ut.R; nota
  # en ADR-009).
  # SIE-sv: fabletools y MCS salieron con el codigo de pronosticos (2026-11-22, ADR-011), y yaml el 2026-11-25
  # (auditoria independiente de la Fase 0 de SIE-sv, M5): sus unicos usuarios eran motor_backtesting.R,
  # correr_fase6.R, tablas_informe_fase6.R y test-catalogo-modelos.R. Sigue en renv.lock como dependencia de
  # htmlwidgets y usethis.
  # (2026-12-19, auditoria independiente de la Fase 1 de SIE-sv, M4: usethis salio del lock el 2026-12-11 con
  # polite; yaml sigue como dependencia de htmlwidgets, knitr, pointblank y rmarkdown.)
)

install.packages(paquetes)

# snapshot.type por defecto es "implicit": solo registra paquetes
# referenciados via library()/::/require() en el codigo del proyecto. Como
# estos paquetes se fijan por ADR-009 antes de que exista codigo que los
# use (Fase 0-4), hay que nombrarlos explicitamente para que queden en el
# lockfile. Se agrega "renv" a la lista porque snapshot(packages = ...)
# restringe el snapshot a lo indicado y deja de incluirlo automaticamente.
renv::snapshot(packages = c(paquetes, "renv"))

message("Entorno inicializado. renv.lock generado. Verificar con renv::status().")
