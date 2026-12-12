# Extractor L0 -> L1 para BCR.ITCER.IDX.NSA.M (Indice de Tipo de Cambio Efectivo Real, serie
# global, BCR) -- quinto predictor de la matriz (senda S6.4, tipo de cambio real), catalogado
# en catalogos/03_series.csv (publicacion_id = BCR.ITCER).
#
# La publicacion trae tres series de cabecera en la misma hoja (global, bilateral con Estados
# Unidos, con Centroamerica). Se admite solo la GLOBAL en esta pasada -- es la serie que resume
# competitividad cambiaria ponderada frente a todos los socios comerciales (ver
# 01_publicaciones/BCR.ITCER.yaml), mismo criterio ya aplicado a BCR.BALANZA_COMERCIAL
# (admitir la serie de cabecera mas directa, dejar los desgloses como candidatos futuros, no una
# omision). Autorizado a proceder sin pregunta explicita a Harold para esta tanda de predictores
# (instruccion de la sesion, 2026-09-16).
#
# Mismo mecanismo que R/extraer_bcr_ivae.R, duplicado a proposito (ver nota
# equivalente en R/extraer_bcr_remesas.R). Sin celdas vacias al inicio (arranca
# ene-2000 con dato real) -- no necesita el forward-fill extendido de extraer_bcr_ipp.R.
#
# Salida: data/L1_staging/BCR_ITCER_series_largo.csv, formato largo (serie_id, periodo, valor,
# provisional). periodo en formato "YYYY-Mnn".

# SIE-sv, Fase 1 (2026-12-12, SV1-03): lo que era el cuerpo de este script es la funcion paso_extraer_bcr_itcer().
# El Makefile la llama con scripts/paso.R.
paso_extraer_bcr_itcer <- function() {
  series <- read.csv("catalogos/03_series.csv", stringsAsFactors = FALSE, na.strings = "")
  series <- series[series$publicacion_id == "BCR.ITCER", ]

  if (nrow(series) == 0) {
    stop("FALLO VISIBLE: no hay filas de BCR.ITCER en catalogos/03_series.csv.")
  }

  # Seleccion del archivo de L0: archivo_l0_vigente() (vintage_lib.R). Sin conjunto es el vintage
  # vigente de siempre; con SIE_CONJUNTO (make master CONJUNTO=... SALIDA=...), el que el conjunto
  # declara, con su sha256 verificado al usarse (conjunto_lib.R).
  vintages <- leer_vintages()
  conjunto <- conjunto_activo()

  resultados <- vector("list", nrow(series))
  for (i in seq_len(nrow(series))) {
    fila <- series[i, ]
    path <- archivo_l0_vigente(fila$publicacion_id, conjunto, vintages)
    if (!file.exists(path)) {
      stop("FALLO VISIBLE: archivo L0 ausente para ", fila$serie_id, ": ", path)
    }
    resultados[[i]] <- extraer_serie_mensual(
      path = path, hoja = fila$hoja, fila_dato = as.integer(fila$fila_dato),
      col_inicio = fila$col_inicio,
      periodo_max = periodo_max_de_archivo(path, vintages),
      fila_anios = as.integer(fila$fila_anios),
      fila_trimestres = as.integer(fila$fila_trimestres),
      serie_id = fila$serie_id
    )
  }

  largo <- do.call(rbind, resultados)

  # --- Validaciones (fallar de forma visible, no advertir) ---
  if (nrow(largo) == 0) stop("FALLO VISIBLE: extracción produjo cero filas.")

  dup <- largo[duplicated(largo[, c("serie_id", "periodo")]), ]
  if (nrow(dup) > 0) {
    stop("FALLO VISIBLE: períodos duplicados dentro de una serie:\n",
         paste(capture.output(print(dup)), collapse = "\n"))
  }

  n_series_esperadas <- nrow(series)
  n_series_obtenidas <- length(unique(largo$serie_id))
  if (n_series_obtenidas != n_series_esperadas) {
    stop("FALLO VISIBLE: se esperaban ", n_series_esperadas, " series, se obtuvieron ",
         n_series_obtenidas)
  }

  dir.create(ruta_capa("L1_staging"), showWarnings = FALSE, recursive = TRUE)
  largo <- largo[order(largo$serie_id, largo$periodo), ]
  write.csv(largo, ruta_capa("L1_staging", "BCR_ITCER_series_largo.csv"), row.names = FALSE, na = "")

  cat("OK:", nrow(largo), "observaciones,", n_series_obtenidas, "series ->",
      ruta_capa("L1_staging", "BCR_ITCER_series_largo.csv"), "\n")
  invisible(NULL)
}
