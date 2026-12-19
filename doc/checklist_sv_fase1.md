# Checklist de la Fase 1 de SIE-sv — Núcleo `siesv`

Criterio de cierre (senda de SIE-sv): la captura, la curación (L1→L3) y la validación viven en `R/` del paquete. El
pipeline del repositorio llama al paquete, sin copias de la lógica (SV0-01). `make master` sigue dando los mismos
sha256 que al cierre de la Fase 0.

Orden de los bloques y lectura del criterio sin UT: `doc/metodologia/decisiones_sv_fase1.md`, «Apertura», puntos 1 y 2.

## A. Apertura
- [x] Delegación de los detalles de ejecución de los bloques A y B registrada en `CLAUDE.md` (regla 4), en un commit
  propio, antes de usarla.
- [x] Este checklist, `doc/metodologia/decisiones_sv_fase1.md` y el estado «Fase 1 de SIE-sv abierta el 2026-12-11» en
  `README.md` y `CLAUDE.md`. Estructura de los dos archivos: delegado al agente; se puede reabrir.
- [x] PR de apertura fusionado con el CI en verde (#15, `7857183`, 2026-12-11).

## B. Salida de UT (decisión de Harold del 2026-11-25)

Va en un solo cambio. Comprobado en memoria el 2026-12-11, sin escribir en el repositorio: si se borran las filas de
UT de `08_vintages.csv` y `03_series.csv` sigue citando la publicación de UT, `validar_conjunto()` se detiene porque
falta un *vintage* que el pipeline necesita.
- [x] Se borran las 26 filas de UT de `data/L0_raw/manifiesto.csv` y de `catalogos/08_vintages.csv`. Nota en ADR-007.
- [x] Salen `src/adquisicion/ut.R`, `verificar_robots_ut.R`, `src/transformacion/ut_demanda_lib.R`,
  `ut_demanda_serie.R` (y su línea en `make master`), `tests/test-ut-captura.R` y `tests/test-ut-serie.R`.
- [x] Catálogos: T011 de `04_transformaciones.csv`, las 2 filas de `05_series_master.csv`, la serie de `03_series.csv`,
  la ficha `UT.DEMANDA_TOTAL_MENSUAL.yaml` y UT en `00_instituciones.csv` si queda sin publicaciones.
- [x] Salen las partes de UT de `l3_predictores.R`, `validar_l2_predictores.R`, `vintage_lib.R`,
  `manual_pendiente.R`, `test-conjunto.R` y `test-vintage-lib.R`.
- [x] Se revisan los documentos vigentes (manual, calendario, backlog, bitácoras). Los registros fechados reciben notas,
  no ediciones. `doc/historico/` no se toca.
- [x] Enmienda dentro de ADR-012; notas fechadas en SV0-02 (`doc/metodologia/decisiones_sv_fase0.md`) y en la senda
  (criterios de las Fases 1 y 4, con la lectura del punto 2 de «Apertura»). El registro dice que la decisión se tomó
  en el chat el 2026-11-25.
- [x] Verificación: `testthat` sin FAIL, `src/validacion/validate_catalogs.R`, `validar_integridad_catalogos.R` y
  `scripts/auditoria_mecanica.R`.

**Nota (2026-12-11, alcance de la salida de UT).** Al preparar el bloque, UT apareció también en mecanismos que solo
ella usaba y en una dependencia. Harold decidió (`doc/metodologia/decisiones_sv_fase1.md`, «Alcance de la salida de
UT»), y el bloque suma:
- [x] Salen los mecanismos que solo usaba UT: los *vintages* «uno por año» (`PUBLICACIONES_POR_ANIO` de
  `conjunto_lib.R`, `VINTAGE_POR_ANIO` de `l3_predictores.R`, `agregar_vintage_por_anio()` y `mapa_vintage_por_anio()`
  de `vintage_lib.R`), el estado `MANUAL_PENDIENTE` de `make raw` (`manual_pendiente.R`, su parte de
  `scripts/verificar_l0.R` y `tests/test-manual-pendiente.R`) y la rama «CSV por año» de
  `src/validacion/verificar_fuente_celda.R`. Nota en ADR-007.
- [x] `polite` sale de `DESCRIPTION`, `scripts/bootstrap_renv.R` y `renv.lock` (`renv::snapshot()`). Nota en ADR-009.
- [x] Las menciones de UT en comentarios y documentos de los archivos que se quedan (`estructurar_fuente_celda.R`,
  `restaurar_l0_perdido.R`, extractores y validadores del BCR, `src/adquisicion/README.md`, `catalogos/README.md`,
  `README.md`) se corrigen donde describen el estado actual. `scripts/estructurar_fuente_celda.R` (migración de un
  solo uso, ya corrida) y el `estado_esquema` de `catalogos/datapackage.json` (historial del esquema) no se tocan: describen
  su fecha, no el estado actual. La sección 6.4 del manual queda como aviso, para no cambiar la numeración. Delegado al
  agente; se puede reabrir.
- [x] Verificación de la curación: `make master` con `CONJUNTO=`/`SALIDA=` sobre el conjunto sin UT. Los 17 CSV que
  quedan tienen el mismo «sha256 sin CR» que en la evidencia de la Fase 0.

**Evidencia (2026-12-11, PC de Harold `malo`, R 4.6.1, por SSH y sin *sandbox*; rama `salida-ut-sv-f1` en `4a9c419`).**
- `testthat`: 439 PASS / 0 FAIL / 1 SKIP / 0 ERROR (el SKIP es la prueba de locale fuera de UTF-8 de
  `test-l3-predictores.R`, que depende del entorno). Antes del bloque: 566 PASS; la diferencia son las pruebas de UT y de
  los mecanismos que salieron. `validate_catalogs.R`, `validar_integridad_catalogos.R` y `verificar_l0_fisico.R`
  (53/53) con código 0; `auditoria_mecanica.R`: ADR 12/12, auditorías citadas 3/3.
- `make master`, sus pasos uno por uno con `Rscript` y `SIE_CONJUNTO`/`SIE_SALIDA`, sobre un conjunto de 11 *vintages*
  de 11 publicaciones. Es `data/conjuntos/bloque_d.csv` (sha256 `31ff0e20…0a74`) sin sus 25 filas de UT, filtrado con
  código (`bloque_d_sin_ut.csv`, sha256 `ca8d69b3…34d1`). Sirve solo para verificar este bloque; la referencia es del
  bloque C. Resultado: 17 CSV en L3, **17/17 con el mismo «sha256 sin CR»** que la tabla de
  `doc/evidencia_verificacion_sv_fase0.md`, y también 17/17 con el mismo sha256 de bytes y las mismas filas. Faltan solo
  `UT_DEMANDA_ELEC_GWH_NSA_M.csv` y `UT_DEMANDA_ELEC_GWH_NSA_Q.csv`.
- `verificar_fuente_celda.R`: 105 PASS / 0 FAIL (entrada del 2026-12-11 en `doc/bitacora_verificaciones.md`).
- `renv::snapshot()`: salen `polite` y 21 dependencias huérfanas (125 → 103), sin altas ni cambios de versión.

## C. Referencia de sha256

Comprobado en memoria el 2026-12-11: con el registro sin UT, `data/conjuntos/bloque_d.csv` (36 *vintages*, 25 de UT) se
detiene en `validar_conjunto()`; un conjunto derivado sin UT (11 *vintages* de 11 publicaciones) pasa.
- [x] Conjunto declarado sin UT, derivado de `bloque_d.csv` con `scripts/armar_conjunto.R`. Cómo se conserva, si
  `data/conjuntos/` está en `.gitignore`: se pregunta. Harold decidió el 2026-12-11 (`decisiones_sv_fase1.md`,
  «Referencia»): `doc/referencia/conjunto_fase1.csv`, 11 *vintages*, «sha256 sin CR» `b9075926…b2a0`.
- [x] `make master` con `CONJUNTO=`/`SALIDA=` sobre ese conjunto: los 17 CSV tienen el mismo «sha256 sin CR» que la
  evidencia de la Fase 0. Evidencia nueva en `doc/`: `doc/evidencia_referencia_sv_fase1.md` (17/17, 2026-12-11).
- [ ] Después de fijar la referencia: importar el PR #117 de `SIE-el-salvador` si ya se fusionó (punto 4 de «Apertura»).
  Al 2026-12-11 sigue abierto. Nota (2026-12-19): sigue abierto; la importación pasa a la Fase 2 (pendiente 6 de la
  auditoría independiente de la Fase 1).

## D. Traslado del código a `siesv` (SV0-01)
- [x] Fichas SV1-xx sobre la forma del paquete: nombre en `DESCRIPTION` y en el `.Rproj`, estructura de `R/`, cómo
  llama el `Makefile` al paquete, dónde viven las pruebas, qué pasa con las guardas actuales y efecto en `renv.lock`.
  Las decide Harold. Borrador del agente: `doc/metodologia/fichas_sv1.md` (SV1-01 a SV1-09, 2026-12-12). Harold
  aceptó todas las recomendaciones el 2026-12-12, con la corrección de `duckdb` (`decisiones_sv_fase1.md`).
- [x] Delegación del bloque D registrada en `CLAUDE.md`, con los códigos de las fichas, antes de usarla.
- [x] Se mueven (no se copian) desde `src/` la captura, la curación L1→L3 y la validación.
- [x] Heredado de la Fase 0 (checklist, bloque B): limpiar en `conjunto_lib.R` la etapa de escenario
  (`publicaciones_de_escenario()` y `etapa_escenario_activa()`).
- [x] Heredado de la Fase 0 (checklist, bloque B): `Package: SIEElSalvador`, `SIE-el-salvador.Rproj` y la cabecera
  «FACTSHEET SIE El Salvador» de `make audit` pasan a `siesv`.
- [x] `make master` con el conjunto del bloque C da los mismos 17 «sha256 sin CR».

**Nota (2026-12-11, restos de la salida de UT).** Dos cosas quedaron fuera del bloque B y se preguntan aquí: `dplyr`
sigue en `DESCRIPTION` y en `bootstrap_renv.R` aunque ningún script lo usa (su último usuario, `ut_demanda_serie.R`,
salió con UT), y `.github/workflows/ci.yml` sigue instalando `libgit2-dev`, que se agregó por `gert`, que salió con
`polite` (nota del 2026-12-11 en ADR-009).
Resueltos por SV1-07 y SV1-09: `dplyr` sale de `DESCRIPTION` y `libgit2-dev` sale de `ci.yml`.

**Detalles de ejecución (2026-12-12; delegados al agente; se pueden reabrir).**
- Las 16 funciones de paso llevan el prefijo `paso_` (`paso_extraer_bcr_ipp()`…). Dos nombres de archivo chocaban con
  funciones existentes (`validar_conjunto()` y `validar_integridad_catalogos()`), y el prefijo vale para todas.
- `scripts/paso.R <paso>` carga el paquete y corre el paso; el `Makefile` y el CI lo llaman. Los `scripts/` cargan el
  paquete con `pkgload::load_all()` si no está cargado.
- Lo que los extractores repetían está en `R/extraccion_lib.R` (`col_to_idx()`, `MESES_ABREV` y las tres variantes de
  lectura); la nota de la ONEC sobre la fila de años completa pasó a ese archivo. `PUBLICACIONES_PIB` y `TRIM_ROMANO`
  quedan en `R/extraer_bcr_pib.R`; `ruta_manifiesto` y la única `leer_manifiesto()`, en `R/lib_adquisicion.R`.
- `src/adquisicion/README.md` pasó a `doc/adquisicion.md`, con una nota al principio.
- `catalogos/04_transformaciones.csv`: en las 10 filas, `script_path` pasa de `src/transformacion/…` a `R/…`, porque
  `paso_l3_predictores()` filtra por ese valor. No cambia nada más del catálogo.
- `capturar_d3()` busca las funciones de `bcr.R` en el paquete (`topenv()`) en vez de cargarlas con `source()`. El
  plan del día (`.estado_d3`) ya no sobrevive a recargar el paquete; antes sobrevivía a volver a cargar el archivo.
- Pruebas: `tests/helper-siesv.R` carga el paquete; `test-fin-lectura.R` comprueba el fin de lectura en las tres
  variantes de `extraccion_lib.R` y que cada extractor use una; nuevo `tests/test-paquete.R` (cada paso del `Makefile`
  existe; `R/` sin `source()` ni `library()`).
- `make audit` imprime «FACTSHEET SIE-sv (siesv)». `LICENSE.md` lleva el texto MIT completo y `LICENSE`, las dos
  líneas de R.

**Evidencia (2026-12-12, PC de Harold `malo`, R 4.6.1, por SSH y sin *sandbox*; rama `nucleo-sv-f1` en `1c4f8d4`).**
- `pkgload::load_all()`: carga sin avisos; 16 funciones `paso_*()`. `codetools::findGlobals()` sobre todas las
  funciones del paquete: la única variable sin resolver era `TRIM_ROMANO`, que había quedado dentro de
  `paso_extraer_bcr_pib()` y se corrigió. Quedan sin resolver solo nombres de columna que `pointblank` evalúa por su
  cuenta.
- `make master CONJUNTO=doc/referencia/conjunto_fase1.csv SALIDA=data/conjuntos/nucleo_fase1`, con el `make` de Rtools
  y el `Makefile` real, termina con código 0. **Los 17 CSV tienen el mismo «sha256 sin CR»** (y el mismo sha256 de bytes
  y las mismas filas) **que `doc/evidencia_referencia_sv_fase1.md`**: se cumple el criterio de la Fase 1.
- `armar_conjunto.R` sobre esa L3 reproduce byte a byte `doc/referencia/conjunto_fase1.csv`.
- `testthat`: 451 PASS / 0 FAIL / 1 SKIP (locale) / 0 ERROR. `make validate`, `make audit`, `make raw-fisico` (53/53)
  y `make raw-calendario`, con código 0. `make trace`: 105 PASS / 0 FAIL (entrada del 2026-12-12 en
  `doc/bitacora_verificaciones.md`).
- `renv::snapshot()`: sale solo `duckdb` (103 → 102), sin altas ni cambios de versión. `renv::status()`: «No issues
  found».

**Pregunta abierta (2026-12-12).** Una guarda de CI con `codetools::findGlobals()` habría detectado lo de
`TRIM_ROMANO` sin correr el pipeline, pero `codetools` no está en `renv.lock`, y agregarlo es un cambio de dependencias
que las fichas no cubren. Se pregunta.
**Resuelta (2026-12-12, Harold):** `codetools` entra en `Suggests`, `bootstrap_renv.R` y `renv.lock`, y la guarda está en
`tests/test-paquete.R` (`decisiones_sv_fase1.md`, «Cierre y guarda de `codetools`»).

## E. Cierre
- [x] Registro de cierre en el índice de ADR, con su fecha, y `CITATION.cff` con la versión y la fecha del cierre
  («Cierre de Fase 1 de SIE-sv (2026-12-12)»; `CITATION.cff` y `DESCRIPTION` en 0.2.0).
- [x] Revisión independiente depositada en `doc/auditorias/`. Nota (2026-12-19): `auditoria_independiente_fase1_SIE-sv.md`,
  commit auditado `3df1502`, M1–M4 sin críticos ni importantes, con su nota de remediación al final.
- [x] Tag de cierre, con el nombre que elija Harold, sobre un commit con el CI en verde. Harold eligió `v0.2.0-fase1`
  (2026-12-12); se crea sobre el commit que contiene el registro de cierre, cuando su CI quede en verde. Nota
  (2026-12-19, auditoría independiente de la Fase 1, M1): el tag se creó el 2026-12-12 17:19:58 -0600 sobre `3df1502`,
  después del run 49039187675 (#70) en verde.
