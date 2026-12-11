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
- [ ] Se borran las 26 filas de UT de `data/L0_raw/manifiesto.csv` y de `catalogos/08_vintages.csv`. Nota en ADR-007.
- [ ] Salen `src/adquisicion/ut.R`, `verificar_robots_ut.R`, `src/transformacion/ut_demanda_lib.R`,
  `ut_demanda_serie.R` (y su línea en `make master`), `tests/test-ut-captura.R` y `tests/test-ut-serie.R`.
- [ ] Catálogos: T011 de `04_transformaciones.csv`, las 2 filas de `05_series_master.csv`, la serie de `03_series.csv`,
  la ficha `UT.DEMANDA_TOTAL_MENSUAL.yaml` y UT en `00_instituciones.csv` si queda sin publicaciones.
- [ ] Salen las partes de UT de `l3_predictores.R`, `validar_l2_predictores.R`, `vintage_lib.R`,
  `manual_pendiente.R`, `test-conjunto.R` y `test-vintage-lib.R`.
- [ ] Se revisan los documentos vigentes (manual, calendario, backlog, bitácoras). Los registros fechados reciben notas,
  no ediciones. `doc/historico/` no se toca.
- [ ] Enmienda dentro de ADR-012; notas fechadas en SV0-02 (`doc/metodologia/decisiones_sv_fase0.md`) y en la senda
  (criterios de las Fases 1 y 4, con la lectura del punto 2 de «Apertura»). El registro dice que la decisión se tomó
  en el chat el 2026-11-25.
- [ ] Verificación: `testthat` sin FAIL, `src/validacion/validate_catalogs.R`, `validar_integridad_catalogos.R` y
  `scripts/auditoria_mecanica.R`.

**Nota (2026-12-11, alcance de la salida de UT).** Al preparar el bloque, UT apareció también en mecanismos que solo
ella usaba y en una dependencia. Harold decidió (`doc/metodologia/decisiones_sv_fase1.md`, «Alcance de la salida de
UT»), y el bloque suma:
- [ ] Salen los mecanismos que solo usaba UT: los *vintages* «uno por año» (`PUBLICACIONES_POR_ANIO` de
  `conjunto_lib.R`, `VINTAGE_POR_ANIO` de `l3_predictores.R`, `agregar_vintage_por_anio()` y `mapa_vintage_por_anio()`
  de `vintage_lib.R`), el estado `MANUAL_PENDIENTE` de `make raw` (`manual_pendiente.R`, su parte de
  `scripts/verificar_l0.R` y `tests/test-manual-pendiente.R`) y la rama «CSV por año» de
  `src/validacion/verificar_fuente_celda.R`. Nota en ADR-007.
- [ ] `polite` sale de `DESCRIPTION`, `scripts/bootstrap_renv.R` y `renv.lock` (`renv::snapshot()`). Nota en ADR-009.
- [ ] Las menciones de UT en comentarios y documentos de los archivos que se quedan (`estructurar_fuente_celda.R`,
  `restaurar_l0_perdido.R`, extractores y validadores del BCR, `src/adquisicion/README.md`, `catalogos/README.md`,
  `README.md`) se corrigen donde describen el estado actual.
- [ ] Verificación de la curación: `make master` con `CONJUNTO=`/`SALIDA=` sobre el conjunto sin UT. Los 17 CSV que
  quedan tienen el mismo «sha256 sin CR» que en la evidencia de la Fase 0.

## C. Referencia de sha256

Comprobado en memoria el 2026-12-11: con el registro sin UT, `data/conjuntos/bloque_d.csv` (36 *vintages*, 25 de UT) se
detiene en `validar_conjunto()`; un conjunto derivado sin UT (11 *vintages* de 11 publicaciones) pasa.
- [ ] Conjunto declarado sin UT, derivado de `bloque_d.csv` con `scripts/armar_conjunto.R`. Cómo se conserva, si
  `data/conjuntos/` está en `.gitignore`: se pregunta.
- [ ] `make master` con `CONJUNTO=`/`SALIDA=` sobre ese conjunto: los 17 CSV tienen el mismo «sha256 sin CR» que la
  evidencia de la Fase 0. Evidencia nueva en `doc/`.
- [ ] Después de fijar la referencia: importar el PR #117 de `SIE-el-salvador` si ya se fusionó (punto 4 de «Apertura»).

## D. Traslado del código a `siesv` (SV0-01)
- [ ] Fichas SV1-xx sobre la forma del paquete: nombre en `DESCRIPTION` y en el `.Rproj`, estructura de `R/`, cómo
  llama el `Makefile` al paquete, dónde viven las pruebas, qué pasa con las guardas actuales y efecto en `renv.lock`.
  Las decide Harold.
- [ ] Delegación del bloque D registrada en `CLAUDE.md`, con los códigos de las fichas, antes de usarla.
- [ ] Se mueven (no se copian) desde `src/` la captura, la curación L1→L3 y la validación.
- [ ] Heredado de la Fase 0 (checklist, bloque B): limpiar en `conjunto_lib.R` la etapa de escenario
  (`publicaciones_de_escenario()` y `etapa_escenario_activa()`).
- [ ] Heredado de la Fase 0 (checklist, bloque B): `Package: SIEElSalvador`, `SIE-el-salvador.Rproj` y la cabecera
  «FACTSHEET SIE El Salvador» de `make audit` pasan a `siesv`.
- [ ] `make master` con el conjunto del bloque C da los mismos 17 «sha256 sin CR».

**Nota (2026-12-11, restos de la salida de UT).** Dos cosas quedaron fuera del bloque B y se preguntan aquí: `dplyr`
sigue en `DESCRIPTION` y en `bootstrap_renv.R` aunque ningún script lo usa (su último usuario, `ut_demanda_serie.R`,
salió con UT), y `.github/workflows/ci.yml` sigue instalando `libgit2-dev`, que se agregó por `gert`, que salió con
`polite` (nota del 2026-12-11 en ADR-009).

## E. Cierre
- [ ] Registro de cierre en el índice de ADR, con su fecha, y `CITATION.cff` con la versión y la fecha del cierre.
- [ ] Revisión independiente depositada en `doc/auditorias/`.
- [ ] Tag de cierre, con el nombre que elija Harold, sobre un commit con el CI en verde.
