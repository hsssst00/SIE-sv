# helper-siesv.R
#
# SIE-sv, Fase 1 (2026-12-12, SV1-08): las pruebas cargan el paquete siesv desde el repositorio, en vez de hacer
# source() a src/. testthat::test_dir() corre este archivo antes que las pruebas.
pkgload::load_all(here::here(), quiet = TRUE, helpers = FALSE)
