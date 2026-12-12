# test-paquete.R
#
# Guardas del paquete siesv (SIE-sv, Fase 1, bloque D).
#
# Al pasar src/ a R/, cada script se volvio una funcion paso_*() (SV1-03). Estas pruebas comprueban que el Makefile
# solo llama pasos que existen y que R/ no conserva source() ni library() de los scripts.
# (Una guarda de variables libres con codetools::findGlobals() queda pendiente: codetools no esta en renv.lock.)

test_that("cada paso de make master es una funcion paso_*() de siesv", {
  mk <- readLines(here::here("Makefile"), warn = FALSE)
  pasos <- sub("^\tRscript scripts/paso\\.R ", "", grep("^\tRscript scripts/paso\\.R ", mk, value = TRUE))
  expect_gt(length(pasos), 0L)
  ns <- asNamespace("siesv")
  faltan <- pasos[!vapply(pasos, function(p) exists(p, envir = ns, mode = "function", inherits = FALSE), logical(1))]
  expect_identical(faltan, character(0))
})

test_that("R/ no tiene source() ni library() de nivel superior", {
  archivos <- list.files(here::here("R"), pattern = "\\.R$", full.names = TRUE)
  malas <- unlist(lapply(archivos, function(a) {
    l <- readLines(a, warn = FALSE, encoding = "UTF-8")
    i <- grep("^(source|library|require)\\(", l)
    if (length(i)) paste0(basename(a), ":", i)
  }))
  expect_identical(malas, NULL)
})
