# test-paquete.R
#
# Guardas del paquete siesv (SIE-sv, Fase 1, bloque D).
#
# Al pasar src/ a R/, cada script se volvio una funcion paso_*() y lo que se repetia quedo una sola vez (SV1-03 y
# SV1-04). Si una constante que una funcion usa queda dentro del cuerpo de otra, el paquete carga igual y la falla
# aparece recien al correr el paso (asi aparecio TRIM_ROMANO el 2026-12-12). La primera prueba la detecta antes;
# codetools entro en renv.lock para ella (decision de Harold del 2026-12-12). Las otras comprueban que el Makefile
# solo llama pasos que existen y que R/ no conserva source() ni library() de los scripts.

test_that("toda variable libre de las funciones de siesv se resuelve en el paquete o en lo que importa", {
  ns <- asNamespace("siesv")
  # Nombres de columna que pointblank evalua por su cuenta (no son variables de R).
  columnas_pointblank <- c("metodologia_id", "publicacion_id", "serie_producto", "transf_id",
                           "periodo", "serie_id", "valor")
  funciones <- Filter(function(n) is.function(get(n, envir = ns)), ls(ns, all.names = TRUE))
  sin_resolver <- unlist(lapply(funciones, function(n) {
    g <- codetools::findGlobals(get(n, envir = ns), merge = FALSE)$variables
    g <- setdiff(g, columnas_pointblank)
    g <- g[!vapply(g, exists, logical(1), envir = ns, inherits = TRUE)]
    if (length(g)) paste0(n, "(): ", paste(g, collapse = ", "))
  }))
  expect_identical(sin_resolver, NULL, info = paste(sin_resolver, collapse = "; "))
})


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
