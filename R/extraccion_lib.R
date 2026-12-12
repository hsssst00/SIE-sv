# extraccion_lib.R
#
# SIE-sv, Fase 1 (2026-12-12, SV1-04): definiciones que los 8 extractores L0 -> L1 repetian, cada uno en su
# propio script. En el paquete todo R/ comparte un espacio de nombres, asi que quedan una sola vez. Las tres
# variantes de lo que cada script llamaba extraer_serie() se conservan sin cambios de logica, con nombre
# propio:
#   - extraer_serie_mensual(): extraer_bcr_balanza_comercial.R, extraer_bcr_indices_precios_comercio_exterior.R, extraer_bcr_itcer.R, extraer_bcr_ivae.R, extraer_bcr_remesas.R (texto tomado de extraer_bcr_balanza_comercial.R).
#   - extraer_serie_mensual_anio_completo(): extraer_bcr_ipp.R, extraer_onec_ipc.R (texto tomado de extraer_bcr_ipp.R).
#   - extraer_serie_pib(): extraer_bcr_pib.R (texto tomado de extraer_bcr_pib.R).

col_to_idx <- function(s) {
  Reduce(function(acc, ch) acc * 26L + (utf8ToInt(ch) - utf8ToInt("A") + 1L),
         strsplit(s, "")[[1]], accumulate = FALSE, init = 0L)
}

MESES_ABREV <- c(Ene = 1L, Feb = 2L, Mar = 3L, Abr = 4L, May = 5L, Jun = 6L,
                  Jul = 7L, Ago = 8L, Sep = 9L, Oct = 10L, Nov = 11L, Dic = 12L)

extraer_serie_mensual <- function(path, hoja, fila_dato, col_inicio, periodo_max,
                           fila_anios, fila_trimestres, serie_id) {
  raw <- read_excel(path, sheet = hoja, col_names = FALSE, .name_repair = "minimal")
  ci <- col_to_idx(col_inicio)
  # Fin de lectura (F6-19, 2026-10-20): la columna cuyo encabezado es el periodo_referencia_max
  # del vintage leido (08_vintages.csv), no col_fin de 03, que es la del vintage de registro.
  cf <- columna_fin_lectura(raw, col_inicio, fila_anios, fila_trimestres, fila_dato,
                            periodo_max, "M", MESES_ABREV, serie_id, path)

  anios_raw <- as.character(unlist(raw[fila_anios, ci:cf]))
  for (i in seq_along(anios_raw)) {
    if (i > 1 && is.na(anios_raw[i])) anios_raw[i] <- anios_raw[i - 1]
  }
  anios <- suppressWarnings(as.integer(anios_raw))

  meses_raw <- as.character(unlist(raw[fila_trimestres, ci:cf]))
  mes_etiqueta <- trimws(sub("\\s*\\(.\\)$", "", meses_raw))
  mes_num <- unname(MESES_ABREV[mes_etiqueta])
  provisional <- grepl("\\(p\\)|\\(e\\)", meses_raw)

  vals_raw <- as.character(unlist(raw[fila_dato, ci:cf]))
  vals <- suppressWarnings(as.numeric(vals_raw))

  if (any(is.na(anios))) {
    stop("FALLO VISIBLE [", serie_id, "]: año no parseable en ", path,
         " hoja ", hoja, ", fila ", fila_anios)
  }
  if (any(is.na(mes_num))) {
    stop("FALLO VISIBLE [", serie_id, "]: mes no parseable en ", path,
         " hoja ", hoja, ", fila ", fila_trimestres, " (valores: ",
         paste(unique(meses_raw), collapse = ", "), ")")
  }
  faltantes_reales <- is.na(vals) & !is.na(vals_raw) & trimws(vals_raw) != ""
  if (any(faltantes_reales)) {
    stop("FALLO VISIBLE [", serie_id, "]: valor no numérico en ", path,
         " hoja ", hoja, ", fila ", fila_dato)
  }

  data.frame(
    serie_id = serie_id,
    periodo = sprintf("%d-M%02d", anios, mes_num),
    valor = vals,
    provisional = provisional,
    stringsAsFactors = FALSE
  )
}

# Nota de extraer_onec_ipc.R, que usa esta misma variante: forward-fill sobre la fila de años COMPLETA
# (desde la columna 2, la primera con datos; la 1 es la etiqueta de fila), no solo sobre el rango ci:cf: a
# diferencia de extraer_bcr_ivae.R/extraer_bcr_remesas.R, acá col_inicio (M) no coincide con la primera
# columna del bloque de su año (B) -- el rango de extracción mecánica arranca en diciembre-2009 (primer
# valor real, ver 03_series.csv), no en enero. Sin este forward-fill ampliado, la celda de año en M quedaría
# NA (el año solo está escrito explícitamente en enero de cada año) y el primer valor fallaría como "año no
# parseable".
extraer_serie_mensual_anio_completo <- function(path, hoja, fila_dato, col_inicio, periodo_max,
                           fila_anios, fila_trimestres, serie_id) {
  raw <- read_excel(path, sheet = hoja, col_names = FALSE, .name_repair = "minimal")
  ci <- col_to_idx(col_inicio)
  # Fin de lectura (F6-19, 2026-10-20): la columna cuyo encabezado es el periodo_referencia_max
  # del vintage leido (08_vintages.csv), no col_fin de 03, que es la del vintage de registro.
  cf <- columna_fin_lectura(raw, col_inicio, fila_anios, fila_trimestres, fila_dato,
                            periodo_max, "M", MESES_ABREV, serie_id, path)

  # Forward-fill sobre la fila de años COMPLETA (desde la columna 2, la primera con datos; la 1
  # es la etiqueta de fila), no solo sobre el rango ci:cf -- ver nota de cabecera (mismo ajuste
  # que extraer_onec_ipc.R, necesario porque col_inicio (M) no coincide con la primera columna
  # del bloque de su año (B)).
  anios_raw_completo <- as.character(unlist(raw[fila_anios, 2:cf]))
  for (i in seq_along(anios_raw_completo)) {
    if (i > 1 && is.na(anios_raw_completo[i])) anios_raw_completo[i] <- anios_raw_completo[i - 1]
  }
  anios_raw <- anios_raw_completo[(ci - 1):(cf - 1)]
  anios <- suppressWarnings(as.integer(anios_raw))

  meses_raw <- as.character(unlist(raw[fila_trimestres, ci:cf]))
  mes_etiqueta <- trimws(sub("\\s*\\(.\\)$", "", meses_raw))
  mes_num <- unname(MESES_ABREV[mes_etiqueta])
  provisional <- grepl("\\(p\\)|\\(e\\)", meses_raw)

  vals_raw <- as.character(unlist(raw[fila_dato, ci:cf]))
  vals <- suppressWarnings(as.numeric(vals_raw))

  if (any(is.na(anios))) {
    stop("FALLO VISIBLE [", serie_id, "]: año no parseable en ", path,
         " hoja ", hoja, ", fila ", fila_anios)
  }
  if (any(is.na(mes_num))) {
    stop("FALLO VISIBLE [", serie_id, "]: mes no parseable en ", path,
         " hoja ", hoja, ", fila ", fila_trimestres, " (valores: ",
         paste(unique(meses_raw), collapse = ", "), ")")
  }
  faltantes_reales <- is.na(vals) & !is.na(vals_raw) & trimws(vals_raw) != ""
  if (any(faltantes_reales)) {
    stop("FALLO VISIBLE [", serie_id, "]: valor no numérico en ", path,
         " hoja ", hoja, ", fila ", fila_dato)
  }

  data.frame(
    serie_id = serie_id,
    periodo = sprintf("%d-M%02d", anios, mes_num),
    valor = vals,
    provisional = provisional,
    stringsAsFactors = FALSE
  )
}

extraer_serie_pib <- function(path, hoja, fila_dato, col_inicio, periodo_max,
                           fila_anios, fila_trimestres, serie_id) {
  raw <- read_excel(path, sheet = hoja, col_names = FALSE, .name_repair = "minimal")
  ci <- col_to_idx(col_inicio)
  # Fin de lectura (F6-19, 2026-10-20): la columna cuyo encabezado es el periodo_referencia_max
  # del vintage leido (08_vintages.csv), no col_fin de 03, que es la del vintage de registro.
  cf <- columna_fin_lectura(raw, col_inicio, fila_anios, fila_trimestres, fila_dato,
                            periodo_max, "T", TRIM_ROMANO, serie_id, path)

  anios_raw <- as.character(unlist(raw[fila_anios, ci:cf]))
  for (i in seq_along(anios_raw)) {
    if (i > 1 && is.na(anios_raw[i])) anios_raw[i] <- anios_raw[i - 1]
  }
  anios <- suppressWarnings(as.integer(anios_raw))

  trims_raw <- as.character(unlist(raw[fila_trimestres, ci:cf]))
  trim_etiqueta <- trimws(sub("\\s*\\(.\\)$", "", trims_raw))
  trim_num <- unname(TRIM_ROMANO[trim_etiqueta])
  provisional <- grepl("\\(p\\)|\\(e\\)", trims_raw)

  vals_raw <- as.character(unlist(raw[fila_dato, ci:cf]))
  vals <- suppressWarnings(as.numeric(vals_raw))

  if (any(is.na(anios))) {
    stop("FALLO VISIBLE [", serie_id, "]: año no parseable en ", path,
         " hoja ", hoja, ", fila ", fila_anios)
  }
  if (any(is.na(trim_num))) {
    stop("FALLO VISIBLE [", serie_id, "]: trimestre no parseable en ", path,
         " hoja ", hoja, ", fila ", fila_trimestres, " (valores: ",
         paste(unique(trims_raw), collapse = ", "), ")")
  }
  faltantes_reales <- is.na(vals) & !is.na(vals_raw) & trimws(vals_raw) != ""
  if (any(faltantes_reales)) {
    stop("FALLO VISIBLE [", serie_id, "]: valor no numérico en ", path,
         " hoja ", hoja, ", fila ", fila_dato)
  }

  data.frame(
    serie_id = serie_id,
    periodo = sprintf("%d-Q%d", anios, trim_num),
    valor = vals,
    provisional = provisional,
    stringsAsFactors = FALSE
  )
}
