# Extractor L0 -> L1 para ONEC.IPC.IDX.NSA.M (Índice de Precios al Consumidor, base
# diciembre 2009, índice general) -- deflactor de BCR.REMESAS.NOM.NSA.M (ADR-010:
# deflactación caso por caso), catalogado en catalogos/03_series.csv (publicacion_id =
# ONEC.IPC.BASE_2009).
#
# Mismo mecanismo que R/extraer_bcr_ivae.R, duplicado a propósito (ver nota
# equivalente en R/extraer_bcr_remesas.R). Particularidad de esta fuente:
# col_inicio en 03_series.csv (M, no B) ya excluye las celdas vacías de enero-noviembre de
# 2009 -- no hay valores faltantes dentro del rango realmente extraído, a diferencia de lo
# que ocurriría si se extrajera desde B.
#
# Salida: data/L1_staging/ONEC_IPC_series_largo.csv, formato largo (serie_id, periodo, valor,
# provisional). periodo en formato "YYYY-Mnn".

# SIE-sv, Fase 1 (2026-12-12, SV1-03): lo que era el cuerpo de este script es la funcion paso_extraer_onec_ipc().
# El Makefile la llama con scripts/paso.R.
paso_extraer_onec_ipc <- function() {
  series <- read.csv("catalogos/03_series.csv", stringsAsFactors = FALSE, na.strings = "")
  series <- series[series$publicacion_id == "ONEC.IPC.BASE_2009", ]

  if (nrow(series) == 0) {
    stop("FALLO VISIBLE: no hay filas de ONEC.IPC.BASE_2009 en catalogos/03_series.csv.")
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
    resultados[[i]] <- extraer_serie_mensual_anio_completo(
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
  write.csv(largo, ruta_capa("L1_staging", "ONEC_IPC_series_largo.csv"), row.names = FALSE, na = "")

  cat("OK:", nrow(largo), "observaciones,", n_series_obtenidas, "series ->",
      ruta_capa("L1_staging", "ONEC_IPC_series_largo.csv"), "\n")
  invisible(NULL)
}
