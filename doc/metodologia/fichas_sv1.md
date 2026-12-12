# Fichas SV1 — forma del paquete `siesv` (Fase 1 de SIE-sv, bloque D)

Borrador del agente, 2026-12-12. **Decide Harold.** Cada ficha da hechos verificados sobre `main` = `e0016e9`, las
opciones y una recomendación. Las decisiones se registran en `doc/metodologia/decisiones_sv_fase1.md`; esta propuesta se
conserva sin editar. Cuando Harold haya visto las fichas y decidido, la delegación del bloque D se registra en `CLAUDE.md`
nombrando sus códigos (regla 4).

Fijo de antes: SV0-01 (un paquete núcleo, `siesv`, que **mueve**, no copia, desde `src/` la captura, la curación L1→L3 y
la validación; el pipeline llama al paquete) y el criterio de la Fase 1 (los 17 CSV del conjunto
`doc/referencia/conjunto_fase1.csv` con el mismo «sha256 sin CR» que en `doc/evidencia_referencia_sv_fase1.md`). Esa
comparación es la red de seguridad de todo el bloque: cualquier cambio de lógica que se cuele la rompe.

## SV1-01 — Identidad del paquete

**Hechos.** `DESCRIPTION` dice `Package: SIEElSalvador`, `Version: 0.0.0.9000`, y no tiene `Title`, `Description`,
`Authors@R` ni `License`. El proyecto de RStudio es `SIE-el-salvador.Rproj`. `make audit` imprime «FACTSHEET SIE El
Salvador». `LICENSE` trae el texto completo de MIT (Harold Montano, 2026); `LICENSE-docs`, CC BY 4.0 para la
documentación. El nombre `siesv` ya está fijado.

**A decidir.**
1. Nombre del `.Rproj`: (a) `siesv.Rproj`, como el paquete; (b) `SIE-sv.Rproj`, como el repositorio.
2. `Version` del paquete: (a) `0.1.0.9000`, desarrollo después de `v0.1.x-fase0`, y sube con cada tag de cierre; (b) se
   queda en `0.0.0.9000` hasta la v1.0.0.
3. Licencia: (a) convención de R: el texto completo pasa a `LICENSE.md` y `LICENSE` queda con las dos líneas de R
   (`YEAR`, `COPYRIGHT HOLDER`), con `License: MIT + file LICENSE`; (b) `LICENSE` no cambia y se acepta la nota de
   `R CMD check`.
4. `Title`, `Description` y `Authors@R` (Harold, `cre` y `aut`): los redacta el agente con el texto de `README.md`.

**Recomendación.** 1a, 2a, 3a, 4 como se propone.

## SV1-02 — Qué entra en `R/`

**Hechos.** `src/` tiene 34 archivos `.R`: 10 en `adquisicion/`, 16 en `transformacion/` y 8 en `validacion/`, sin
nombres repetidos entre carpetas. `R/` de un paquete es plano. `scripts/` tiene 13 archivos: operación del almacén de L0
(`materializar_l0.R`, `sincronizar_l0.R`, `restaurar_l0_perdido.R`, `check_l0_integrity.R`), monitores de `make raw`
(`verificar_l0.R`, `verificar_l0_rapido.R`, `verificar_l0_fisico.R`), `auditoria_mecanica.R`, `bootstrap_renv.R`,
`importar_registro_l0.R`, `armar_conjunto.R` y dos migraciones de un solo uso ya corridas.

**Opciones.**
- (a) Todo `src/` pasa a `R/` con `git mv` (se conserva la historia) y con el mismo nombre de archivo. `src/` desaparece.
  `scripts/` se queda: son herramientas del repositorio, no del cliente, y cargan el paquete en vez de hacer `source()`.
- (b) Como (a), pero además pasa a `R/` la lógica de los monitores de `make raw` (`verificar_l0*.R`, `check_l0_integrity.R`),
  pensando en `sie_actualizar()` de la Fase 2.
- (c) Como (a), con prefijos por carpeta (`adq_`, `trf_`, `val_`).

**Recomendación.** (a). Lo que el cliente necesite de `scripts/` se decide en la Fase 2, cuando se diseñe su API.

## SV1-03 — Scripts que corren al cargarse

**Hechos.** 16 archivos de `src/` hacen su trabajo al ejecutarse con `Rscript`. Son los 8 extractores,
`validar_conjunto.R`, `validar_l2_pib.R`, `validar_l2_predictores.R`, `l3_pib_objetivo.R`, `l3_predictores.R`,
`validate_catalogs.R`, `validar_integridad_catalogos.R` y `verificar_fuente_celda.R`. En un paquete, el código de nivel
superior de `R/` corre al construirlo o cargarlo, así que cada uno tiene que volverse una función. Los `source()` entre
archivos desaparecen en todos, porque `R/` se carga entero. Hoy los 13 pasos de
`make master` son 13 `Rscript` separados, y cada uno falla por su cuenta.

**Opciones.**
- (a) Una función por script, con el nombre del archivo (`extraer_bcr_ipp()`, `l3_predictores()`, `validar_l2_pib()`…).
  El `Makefile` conserva sus pasos y llama a cada función.
- (b) Además de (a), una función `master()` que corre la cadena entera; el `Makefile` la llama una vez.

**Recomendación.** (a). Los pasos y los mensajes de fallo quedan como hoy (SV0-04), y `make master` se puede seguir paso
por paso.

## SV1-04 — Nombres que chocan en un solo espacio de nombres

**Hechos.** Hoy cada script carga solo lo que necesita, así que los nombres repetidos no chocan. En `R/` sí chocarían:
- `extraer_serie()`: 8 definiciones en 3 variantes. 5 extractores mensuales comparten una (balanza comercial, IPM,
  ITCER, IVAE y remesas); IPP e IPC de la ONEC, otra (rellenan la fila de años completa); el PIB, la tercera.
- `col_to_idx()` (8 definiciones), `MESES_ABREV` (7), `PUBLICACIONES_PIB` (2) y `ruta_manifiesto` (2): copias idénticas.
- `leer_manifiesto()`: 2 versiones distintas. La de `lib_adquisicion.R` no tiene argumentos y comprueba que el archivo
  exista; la de `vintage_lib.R` recibe `dir_l0 = "data/L0_raw"`. Cuál gana depende hoy del orden de los `source()`.

**Opciones.**
- (a) Mecánica, sin cambiar la lógica. Las copias idénticas quedan una sola vez. Las variantes de `extraer_serie()` se
  renombran (`extraer_serie_mensual()`, `extraer_serie_mensual_anio_completo()`, `extraer_serie_pib()`). Queda un solo
  `leer_manifiesto(dir_l0 = "data/L0_raw")`, con la comprobación de existencia, que sirve a las dos llamadas.
- (b) Unificar los 8 extractores en uno parametrizado por publicación. Hay menos código, pero cambia la lógica.

**Recomendación.** (a). El bloque D mueve; (b) se puede proponer después, con los 17 sha256 como prueba.

## SV1-05 — Cómo llama el pipeline al paquete

**Hechos.** `pkgload` 1.5.3 ya está en `renv.lock`, porque lo trae `testthat`. `roxygen2`, `devtools` y `rcmdcheck` no
están.

**Opciones.**
- (a) `pkgload::load_all()`. El `Makefile` y `scripts/` cargan el paquete desde el repositorio y llaman a sus funciones;
  no se instala nada y `renv.lock` no cambia. En contra: no prueba que el paquete se instale; eso llega en la Fase 4,
  con `pak`.
- (b) Instalar `siesv` en la biblioteca de `renv` (`R CMD INSTALL .`) y llamar `siesv::f()`. Se parece más al cliente.
  En contra: hay que reinstalar después de cada edición, y las funciones del pipeline se tienen que exportar.

**Recomendación.** (a) en la Fase 1.

## SV1-06 — Rutas

**Hechos.** En `src/` hay 46 líneas con `here::here()`. Algunas lecturas usan rutas relativas a la raíz (por ejemplo
`"catalogos/03_series.csv"` en los extractores y `"data/L0_raw/manifiesto.csv"` en `lib_adquisicion.R`).

**Opciones.**
- (a) Se quedan como están. En la Fase 1 el paquete corre dentro del repositorio, y `here` encuentra la raíz. La raíz
  explícita llega con el cliente en la Fase 2, que es cuando el paquete corre fuera del repositorio.
- (b) Un argumento de raíz en cada función desde ahora.

**Recomendación.** (a). Cambiar las rutas ahora no lo pide el criterio de la Fase 1 y pone en riesgo los 17 sha256 sin
ganar nada todavía.

## SV1-07 — `NAMESPACE`, dependencias y documentación

**Hechos.** `R/` no puede tener `library()` de nivel superior. Hoy hay 18 en `src/`: `readxl` (10), `pointblank` (3),
`jsonlite` (2), `chromote`, `digest` y `stringr`. `DESCRIPTION` declara 12 paquetes. Cuatro no los usa ningún código:
- `dplyr`: su último usuario, `ut_demanda_serie.R`, salió con UT; en `renv.lock` se queda igual, porque lo importan
  `pointblank` y otros.
- `xml2`: declarado en ADR-009.
- `duckdb`: declarado para el almacén consolidado de ADR-005.
- `testthat`: solo lo usan las pruebas; en un paquete va en `Suggests`.

**A decidir.**
1. `NAMESPACE`: (a) escrito a mano, con `import()` de los paquetes que hoy se cargan con `library()`, sin exportar nada
   (con `load_all()` todo queda visible), y sin `roxygen2`; (b) `roxygen2` entra en `renv.lock` y `NAMESPACE` y `man/`
   se generan.
2. `dplyr` sale de `DESCRIPTION` y de `bootstrap_renv.R`: (a) sí; (b) no.
3. `testthat` pasa a `Suggests`: (a) sí; (b) no.
4. `xml2` y `duckdb`, que vienen de decisiones de ADR-009 y ADR-005: (a) salen de `Imports`, con nota en esos ADR;
   (b) se quedan hasta que se decida su uso.

**Recomendación.** 1a (la documentación de usuario es de la Fase 3), 2a, 3a y 4a. Los tres no cambian `renv.lock`, si
`pointblank` sigue trayendo `dplyr`; eso se comprueba con el *snapshot*.

## SV1-08 — Pruebas y guardas

**Hechos.** `tests/` tiene 17 archivos, planos, y `make test` y el CI corren `testthat::test_dir("tests")`. 13 hacen
`source()` a `src/`. Tres son guardas del repositorio, no del paquete: `test-adr-indice.R`,
`test-integridad-referencial.R` y `test-renviron-plantilla.R`.

**Opciones.**
- (a) `tests/` sigue plano. Un `tests/helper-siesv.R` hace `pkgload::load_all()`, las pruebas dejan los `source()`, y
  `make test` y el CI no cambian.
- (b) Convención de paquete: las pruebas del paquete van a `tests/testthat/` (con `tests/testthat.R`) y las guardas del
  repositorio, a otra carpeta. El CI corre las dos.

**Recomendación.** (a) en la Fase 1. (b) tiene sentido cuando el paquete se pruebe instalado (Fase 4).

## SV1-09 — CI

**Hechos.** El CI instala `libgit2-dev` y `libnode-dev`. `libgit2-dev` se agregó por `gert`, que salió con `polite`
(nota del 2026-12-11 en ADR-009); ningún paquete de `renv.lock` lo pide hoy en `SystemRequirements`. El CI no corre
`R CMD check`.

**A decidir.**
1. `libgit2-dev` sale de `ci.yml`: (a) sí; (b) no.
2. `R CMD check` en el CI: (a) no en la Fase 1; (b) sí, desde ya.

**Recomendación.** 1a y 2a. Con (b), habría que resolver antes las notas de `R CMD check`, como la carpeta `tests/` plana
(SV1-08) y las carpetas del repositorio que no son del paquete.

## Lo que no es ficha

Del checklist de la Fase 0 vienen dos tareas ya decididas: limpiar la etapa de escenario de `conjunto_lib.R` y cambiar
el nombre heredado (`Package:`, `.Rproj` y la cabecera de `make audit`). Se hacen dentro del bloque D, sin nueva
decisión.
