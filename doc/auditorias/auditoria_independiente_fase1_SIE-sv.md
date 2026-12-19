## Auditoría independiente — cierre de la Fase 1 de SIE-sv (núcleo `siesv`)

**Repositorio auditado:** `github.com/hsssst00/SIE-sv` (clon fresco de `origin/main`, 2026-12-19, no el árbol de trabajo).
**HEAD real de `main`:** `3df1502` — *"Merge pull request #21 from hsssst00/cierre-sv-f1"* (2026-12-12 17:16:43 -0600). 596 commits en total.
**Commit auditado:** `3df1502`. Contiene «## Cierre de Fase 1 de SIE-sv (2026-12-12)» (línea 151 de `doc/adr/README.md`).
**Rango:** `v0.1.1-fase0..3df1502` (`1b91260`, el merge del PR #14, es el cierre de la remediación de la Fase 0): 28 commits (7 merges, PR #15 a #21), 128 archivos (27 agregados, 28 borrados, 53 modificados, 20 renombrados), +2 783 / −4 869 líneas.
**Tags:** `v0.2.0-fase1` existe. Es anotado (`23cf6cb`), del 2026-12-12 17:19:58 -0600, y apunta a `3df1502`. El CI de `main` sobre ese commit terminó en verde a las 17:18:16 -0600 (run 49039187675), antes del tag. El encargo no pedía revisar antes del tag y esta revisión no lo hizo.
**Encargada por:** Harold, 2026-12-19 («Revisa el repo, comenzando con las auditorías históricas. Luego replica esa auditoría al cierre de la Fase 1»; bloque E de `doc/checklist_sv_fase1.md`.
**Ejecutada por:** Claude, modelo configurado `claude-sonnet-5-5`, en una sesión nueva que no participó en la Fase 1. Ningún commit del rango lleva *trailer* de modelo: 21 son de la identidad `proyecto-pib-sv.local` de Harold y 7 (los merges) de su identidad de GitHub; los documentos dicen «el agente» sin nombrarlo. No se puede saber qué modelo produjo el rango: **la independencia de esta revisión es de sesión y de método.**

**Método.** El de la serie (sección siguiente), tomado de `doc/auditorias/auditoria_independiente_fase0_SIE-sv.md` y `revision_independiente_fase0_SIE-sv.md`. Máquina: Windows 11, R 4.6.1, `make` de Rtools45, biblioteca de `renv` de la copia de Harold enlazada al clon (`renv::status()`: «No issues found»). Sobre el clon se corrieron: `verificar_l0_fisico.R`, `check_l0_integrity.R`, `validate_catalogs`, `validar_integridad_catalogos`, la batería `testthat`, `make master` con el conjunto de referencia, `make master` sin `CONJUNTO`, `armar_conjunto.R` y `scripts/auditoria_mecanica.R`. Todo lo recalculable se recalculó con Python sobre `git show` y sobre los CSV escritos. El estado del CI se leyó con `gh` (lectura). Los controles corrieron en el clon descartable; el árbol de trabajo de Harold no cambió (solo se agrega este informe). Los archivos crudos no salieron del espacio de trabajo (ADR-008): el informe cita conteos y sha256 que ya están en el repositorio.

---

### Metodología heredada de las revisiones anteriores

1. **Fuente única de verdad:** clon fresco de `origin/main`. Nunca resúmenes de sesión, mensajes de commit ni autorreportes.
2. **Nada se rellena desde el chat.** Lo que solo se explicaría por contexto de conversación es hallazgo o límite.
3. **Lectura del contenido, no del diff** (`git show <rev>:<ruta>`).
4. **Recálculo independiente** de toda cifra recalculable.
5. **Ejecución de los controles del propio proyecto.**
6. **Severidad en tres niveles** (`C#`, `I#`, `M#`), con los precedentes de las revisiones de las Fases 4 a 6 de `SIE-el-salvador` y de la Fase 0 de SIE-sv.
7. **Estructura fija del informe.** La nota de remediación la agrega quien remedia.
8. **Sin autoridad decisoria.** Las decisiones son de Harold (regla 4 de `CLAUDE.md`).

**Batería de verificaciones recurrentes** y resultado en este cierre:

| # | Verificación | Origen | Resultado ahora |
|---|---|---|---|
| 1 | Estado de fase propagado a `CLAUDE.md` y `README.md` | F0 C2, F1v C1, F2 C1 | Limpio: los dos dicen «Fase 1 […] cerrada el 2026-12-12 (tag `v0.2.0-fase1`)» y que la Fase 2 no se abre. El tag existe. El registro y el checklist hablan del tag en futuro (M1) |
| 2 | Celda del índice de ADR = línea `**Estado:**` | F0 C3, F1v C1 | Limpio: 12/12 (guard y `scripts/auditoria_mecanica.R`) |
| 3 | El tag apunta al commit de cierre | F0 C2 | Limpio: `v0.2.0-fase1` → `3df1502`, que contiene el registro de cierre |
| 4 | CI en verde sobre el commit certificado | F0 C2; límite 3 de F2 | Limpio: `3df1502` (push, 49039187675) y su tag (49039502792) en verde; `5fa7da1` (el que cita el registro, 49034760278) en verde. Los 12 runs más recientes, todos `success` |
| 5 | `CITATION.cff` al día | F0 M4, F2 M1, F4 M1 | Limpio: 0.2.0, 2026-12-12; `DESCRIPTION` 0.2.0 |
| 6 | Dependencias usadas = declaradas | F2 M1, F3 I3, F4 M2/M6 | Limpio: 8 `Imports` (`DESCRIPTION`) = 8 de `bootstrap_renv.R`; 3 `Suggests` = los 3 restantes. Todo `pkg::` y `import()` está declarado, salvo `renv` y los paquetes base. Un comentario obsoleto (M4) |
| 7 | Conteos transcritos a mano | F3 M5, F4 M2, F5 M2 | Limpio: todas las cifras recalculables dan igual (ver la tabla de abajo) |
| 8 | Nombres o comentarios que prometen otra cosa | F2 M2, F4 M3, F5 M2, F6 M5 | **Reincide (M2, M3, M4)** |
| 9 | Evidencia que un tercero no puede re-derivar | F1 I3, F2 I2, F5 I3 | Mejoró: esta revisión rehízo el bloque D en otra máquina. La L0 sigue privada (límite 2) |
| 10 | Independencia de quien decide y de quien revisa | F2 I2, F4 M5, F5 I2, F6 I2 | **Limpio.** La senda y el criterio los adoptó Harold en la Fase 0. La lectura sin UT, las fichas SV1-01 a SV1-09, la referencia, `duckdb` y `codetools` están atribuidas a Harold, con fecha. La delegación se registró antes de usarse y nombra bloques y fichas (verificación 16) |
| 11 | Fallo silencioso en transformación o validación | F3 C1 | Limpio: 454 PASS en la batería; una sola prueba saltada, la de locale fuera de UTF-8, que Windows no puede correr y el CI de Linux sí (0 SKIP). `make master` se detiene de forma visible si el conjunto no cubre lo que el pipeline necesita |
| 12 | Cifras de la certificación recalculadas | todas | Limpio en todo lo recalculable |
| 13 | Reglas antes que resultados | F4 I1, F5 I1, F6 I1 | **Limpio.** La lectura del criterio está en `decisiones_sv_fase1.md` en `5556b18` (2026-12-11 14:30) y en la senda en `4a9c419` (14:52); la primera evidencia (17/17 del bloque B) es `885c32c` (15:00) |
| 14 | Reproducibilidad entre entornos | F5 I4 | Parcial, declarado: Windows reproducido (otra máquina distinta de la del registro). Linux: el CI corre la batería (454 PASS) pero no `make master`; la L0 es privada (límite 1) |
| 15 | Fechas verificables | F5, F6 M1 | Limpio: todas las fechas del registro coinciden con las de los commits. La decisión de UT del 2026-11-25 se registró con fecha de escritura explícita (2026-12-11) |
| 16 | Lo que decide un ADR cerrado se cumple o se enmienda; delegaciones | `CLAUDE.md` regla 4 | Limpio. Delegación de A y B: `2653f70` (14:27), antes de la apertura `5556b18` (14:30). Delegación de D: `15b0ffc` (2026-12-12 15:42), antecesor del primer commit de código `7a3ced6`. C y E no se delegaron. Enmiendas en ADR-005, 007, 008, 009, 010 y 012 |
| 17 | Todo documento que se cita existe en el repositorio | Revisión F0 I1 | Limpio: `fichas_sv1.md`, `decisiones_sv_fase1.md`, `evidencia_referencia_sv_fase1.md`, `doc/referencia/conjunto_fase1.csv`, las entradas de la bitácora y las enmiendas existen |
| 18 | *Nueva:* regla 8 (bitácora de `make trace`) | `CLAUDE.md` regla 8 | Limpio: entradas del 2026-12-11 (`4a9c419`, 105 PASS) y del 2026-12-12 (`1c4f8d4`, 105 PASS). Esta revisión **no** corrió `make trace` (límite 4) |

---

### Resumen para orientarse

**En el fondo, el criterio de cierre de la Fase 1 se cumple, y esta revisión lo reprodujo por su cuenta en otra máquina.**

- **El código vive en `R/` del paquete.** `src/` ya no existe. Sus 34 archivos pasaron a `R/` con `git mv` en un commit propio (`7a3ced6`): 34 renombres al 100 % más el `README.md` de `src/adquisicion/`, que pasó a `doc/adquisicion.md` (otro renombre al 100 %); solo se borraron los tres `.gitkeep`. `R/` tiene hoy 35 archivos (los 34 y `extraccion_lib.R`) y 4 865 líneas. `DESCRIPTION` dice `Package: siesv`.
- **El pipeline llama al paquete.** Las 16 funciones `paso_*()` son exactamente los 16 pasos que nombran el `Makefile` y el CI (`scripts/paso.R paso_*`). Ninguna función está definida dos veces en `R/`, ni objeto de nivel superior en mayúsculas. Ningún `scripts/`, prueba ni flujo del CI hace `source()` de código del paquete.
- **`make master` da los mismos sha256.** Con el `Makefile` real y `CONJUNTO=doc/referencia/conjunto_fase1.csv`: código de salida 0 y **17/17 CSV con el mismo sha256 de bytes, el mismo «sha256 sin CR» y las mismas filas** que `doc/evidencia_referencia_sv_fase1.md`. Esa tabla es, fila por fila, la de la Fase 0 sin los dos CSV de UT (comprobado por código). Además, `make master` **sin** `CONJUNTO`, sobre la L0 vigente (53 *vintages*), sale con código 0 y sus 17 CSV tienen también el «sha256 sin CR» y las filas de la tabla de la Fase 0.
- **El código no cambió después de la verificación.** Entre `1c4f8d4` (donde el registro midió 17/17) y `3df1502`, `R/`, `scripts/`, `Makefile`, `NAMESPACE`, `catalogos/` y `data/` no cambiaron; solo `DESCRIPTION`, `bootstrap_renv.R`, `renv.lock`, `tests/test-paquete.R` y documentos.
- **Batería (Windows 11, R 4.6.1):** **454 PASS / 0 FAIL / 1 SKIP / 0 ERROR / 0 WARN**, 147 bloques `test_that`, 18 archivos. En el CI de Linux (run 49034760278 sobre `5fa7da1`): `[ FAIL 0 | WARN 0 | SKIP 0 | PASS 454 ]`. El SKIP de Windows es la prueba de `exigir_locale_utf8` fuera de UTF-8.
- **Controles del proyecto:** `verificar_l0_fisico.R` 53/53 PASS; `check_l0_integrity.R` 53 *vintages*, manifiesto ↔ `08_vintages` consistentes; `validate_catalogs` y `validar_integridad_catalogos` con salida 0; `scripts/auditoria_mecanica.R`: ADR 12/12, auditorías citadas 3/3, 19/19 fichas con las claves canónicas, 19 publicaciones «resueltas», 0 sin *vintage*.
- **La referencia se reconstruye.** `armar_conjunto.R` sobre la L3 recién escrita da 11 *vintages* de 11 publicaciones, con «sha256 sin CR» `b9075926…b2a0`, el mismo del archivo versionado.

**No hay hallazgos críticos ni importantes.** Hay **cuatro MENORES**, todos de registro o de comentarios, salvo M2, que es una dependencia del paquete hacia `scripts/` que conviene declarar antes de la Fase 2:

- **M1:** el tag existe y el checklist y el registro lo siguen contando como pendiente.
- **M2:** `planear_d3()` y `capturar_d3()` (en `R/`) ejecutan archivos de `scripts/`; la guarda de `test-paquete.R` no lo ve y el registro no lo lista como abierto.
- **M3:** referencias a `src/` en documentos y ADR vigentes, y la licencia de `doc/adquisicion.md`.
- **M4:** un comentario de `bootstrap_renv.R` y otro de `NAMESPACE` quedaron atrás.

**Nada pide volver a correr el pipeline.**

---

### Hallazgos — CRÍTICO

Ninguno.

---

### Hallazgos — IMPORTANTE

Ninguno.

A diferencia de las dos revisiones de la Fase 0, el cierre no descansa en un criterio «que se puede reabrir» ni en un documento ausente. La lectura del criterio sin UT, las nueve fichas y la referencia están firmadas por Harold y fechadas antes de la evidencia.

---

### Hallazgos — MENOR

**M1. El tag existe y los registros lo siguen en futuro o sin marcar.**
- `doc/checklist_sv_fase1.md`, bloque E: *«[ ] Tag de cierre […] se crea sobre el commit que contiene el registro de cierre, cuando su CI quede en verde»*. El tag es del 2026-12-12 17:19:58 -0600. El ítem de la revisión también queda sin marcar, como corresponde hasta depositar este informe.
- `doc/adr/README.md`, cierre de la Fase 1: *«**Tag: `v0.2.0-fase1`** […] sobre el commit que contiene este registro, cuando su CI quede en verde»* y *«La revisión independiente […] queda a cargo de Harold»*. El mensaje del tag cita el run 49039187675 (#70), que es verde.
- En la Fase 0 fue M1 de la revisión del 2026-12-08 (`README.md` y `CLAUDE.md` decían «propuesto»). Aquí `README.md` y `CLAUDE.md` están bien; falta el checklist y la frase del registro. Se resuelve con una nota fechada, sin editar el texto.

**M2. Dos funciones de `R/` ejecutan archivos de `scripts/`, y nada lo vigila ni lo declara.**
- `R/captura_d3.R:25`: `planear_d3()` hace `source("scripts/verificar_l0_rapido.R", local = env)` y lee `env$trabajo`. `R/captura_d3.R:69`: `capturar_d3()` corre `scripts/verificar_l0_fisico.R` con `system2()`. La lógica de la pasada de `raw-rapido` (99 líneas) y la de la verificación física de L0 (121) viven en `scripts/`, no en `R/`.
- La cabecera del mismo archivo (línea 7) sigue indicando `source("R/captura_d3.R")`, que ya no es la forma de usarlo desde que es parte del paquete; la nota de las líneas 18 y 19 dice que el archivo ya no se vuelve a cargar con `source()`.
- `tests/test-paquete.R` («R/ no tiene source() ni library() de nivel superior») busca `^(source|library|require)\(` en columna 0, y el `source()` anidado dentro de una función no lo ve. El registro de cierre afirma que «`scripts/`, el CI y las pruebas también cargan el paquete; ninguno hace `source()` de código del paquete». Es cierto en esa dirección; la inversa (el paquete depende de `scripts/`) no está dicha.
- La decisión SV1-02 dejó `scripts/` como «herramientas del repositorio, no del cliente» y difirió a la Fase 2 «lo que el cliente necesite de `scripts/`». Por eso no es un incumplimiento del criterio. Pero la captura es uno de los tres componentes que el criterio dice que viven en `R/`, y un paquete instalado (Fase 4) no encontrará esas rutas relativas. «Lo que queda abierto» lista el paquete sin instalar, no esta dependencia.
- No se probó `planear_d3()`: es captura en red y la regla 9 limita su uso.

**M3. Referencias a `src/` en documentos vigentes, notas de ADR que faltan y el alcance de `LICENSE-docs`.**
- **Documentos y código que describen el estado actual:**
  - `doc/backlog_captura_vintages.md`, líneas 17, 133 y 135: pasos de procedimiento que mandan a `src/adquisicion/`. Su nota del 2026-12-11 cubre UT, no la mudanza.
  - `doc/bitacora_verificaciones.md`, línea 3: *«verificador de trazabilidad (`src/validacion/verificar_fuente_celda.R`)»*. La entrada del 2026-12-12 explica el cambio, pero el encabezado no.
  - `doc/manual_actualizacion.md`, línea 342: «código de `src/transformacion/`».
  - `NAMESPACE`, línea 3: «el codigo de src/».
  - `catalogos/README.md`, líneas 91, 124 y 133: `l3_escenarios.R`, `extraer_escenarios.R` y `publicaciones_de_escenario()`, que salieron en la Fase 0 y en la Fase 1 (esta última lo limpió de `conjunto_lib.R`). Tienen la nota de la Fase 0 (M4 de la primera auditoría), pero no una que diga que la función ya no existe.
- **ADR vigentes que citan rutas de `src/`:** ADR-007, ADR-008 y ADR-010 (y ADR-002, histórico) no llevan una línea que diga que el código pasó a `R/`; ADR-009 y ADR-005 sí. Es la misma familia que M4 de la primera auditoría de la Fase 0, que se remedió con una línea por ADR.
- **`LICENSE-docs`** dice que cubre *«todo lo contenido en doc/, README.md y archivos .md fuera de src/»*. `src/` ya no existe, y `src/adquisicion/README.md` (que quedaba fuera de la licencia de documentación) pasó a `doc/adquisicion.md`, que ahora queda dentro de CC BY 4.0. Qué licencia debe tener ese texto es decisión de Harold (ADR-008); hoy la mudanza la cambió sin decirlo.
- **Fichas de `01_publicaciones/`** (`BCR.REMESAS_FAMILIARES_MENSUAL`, `ONEC.IPC.BASE_2009`) citan `src/adquisicion/bcr.R` dentro de notas fechadas. Son historia y no pide cambio.

**M4. Comentarios que quedaron atrás.**
- `scripts/bootstrap_renv.R` (cabecera de los comentarios finales): *«yaml […] Sigue en renv.lock como dependencia de htmlwidgets y usethis»*. `usethis` salió del lock con `polite` (la nota del 2026-12-11 de ADR-009 lo dice: salen «`usethis`, `gh`, `gert` y `httr2`»). `renv.lock` no tiene `usethis`. `yaml` sigue por `htmlwidgets`.
- `NAMESPACE` (ver M3) y el comentario de `tests/helper-siesv.R` línea 4 (*«source() a src/»*) describen un estado anterior; el segundo es histórico y explícito, el primero no.
- `renv::` se usa en 7 lugares y no está en `DESCRIPTION`. Es heredado y ya estaba declarado en la Fase 0 («salvo `renv`»); se anota solo para que no reaparezca como hallazgo.

---

### Verificaciones que resultaron limpias (con las cifras)

| Verificación | Resultado |
|---|---|
| Commit auditado | `origin/main` = `3df1502` = `v0.2.0-fase1` (tag anotado `23cf6cb`). Contiene «## Cierre de Fase 1 de SIE-sv (2026-12-12)» |
| El código se movió, no se copió | `7a3ced6` (un solo commit): 34 renombres al 100 % de `src/*` a `R/` con el mismo nombre, el `README.md` de `src/adquisicion/` a `doc/adquisicion.md` (100 %) y el borrado de los 3 `.gitkeep`; 0 inserciones y 0 borrados de líneas. `src/` no existe. `R/` = 34 + `extraccion_lib.R` = 35 archivos |
| Sin copias de la lógica | 16 funciones `paso_*()` = 16 pasos del `Makefile` y del CI. 0 funciones definidas dos veces en `R/`; 0 objetos de nivel superior en mayúsculas repetidos. `leer_manifiesto()`, `PUBLICACIONES_PIB` y `ruta_manifiesto` tienen una sola definición (SV1-04). `scripts/` define solo auxiliares propios (formato de la auditoría, `fallar()`, `verificar_fila()` de la verificación física) |
| `source()` / `library()` | En `R/`: 0 de nivel superior; el único `source()` anidado es el de M2. En `scripts/` y `tests/`: ninguno carga código del paquete (`pkgload::load_all()` si no está cargado). `R/` sin `library()` |
| Paquetes | `DESCRIPTION`: `Imports` = `pointblank`, `seasonal`, `chromote`, `jsonlite`, `digest`, `readxl`, `here`, `stringr`; `Suggests` = `testthat`, `pkgload`, `codetools`. Igual a `bootstrap_renv.R`. `NAMESPACE` a mano, sin exportar nada (SV1-07) y con `import()` de los seis que se llaman sin `::`; `here` y `seasonal` se usan con `::` |
| `renv.lock` | 103 paquetes (125 → 103 con `polite`, → 102 con `duckdb`, → 103 con `codetools` 0.2-20), R 4.6.1. Todos los registros tienen campos descriptivos. `polite`, `duckdb`, `usethis`, `gert` ya no están; `dplyr` y `xml2` siguen como dependencias de `pointblank` y `gt`. `renv::status()`: «No issues found» |
| Conteos de la salida de UT (`v0.1.1-fase0` → `3df1502`) | Manifiesto y `08_vintages`: **79 → 53** (−26). `03_series`: 106 → 105. `04_transformaciones`: 11 → 10 (sale T011). `05_series_master`: 19 → 17. `00_instituciones`: 3 → 2. Fichas de `01_publicaciones/`: 20 → 19 (más `_plantilla`). `09_rupturas`: 11, sin cambios. `verificar_l0_fisico.R`: 53/53 PASS |
| Referencia de sha256 | `doc/referencia/conjunto_fase1.csv`: 11 *vintages* de 11 publicaciones. En git (LF) y sin CR: `b907592635ee941e01833b04bf3033b6dd5679e68a7bd50b5c3a50eb3445b2a0`, igual al de la evidencia. Con CRLF (`core.autocrlf` de Windows): `ca8d69b3…34d1`, el que el checklist cita para `bloque_d_sin_ut.csv` |
| `make master` con el conjunto de referencia | Clon fresco, `make` de Rtools, lanzado desde `cmd`: salida 0. «las 11 que el pipeline necesita estan cubiertas». 17 CSV en L3, **17/17 iguales** en sha256 de bytes, «sha256 sin CR» y filas a `doc/evidencia_referencia_sv_fase1.md`. Desde Git Bash, `make` (Rtools) se cae con *Segmentation fault* tras el primer paso; es el defecto ya documentado en `doc/entorno_windows.md` (en su origen, con `make test`), no del proyecto |
| `make master` sin `CONJUNTO` | Salida 0, 17 CSV en `data/L3_master/`, 17/17 con el «sha256 sin CR» y las filas de la tabla de la Fase 0 |
| La referencia es la de la Fase 0 | La tabla de `doc/evidencia_referencia_sv_fase1.md` (17 filas) es, fila por fila y en las tres columnas, un subconjunto de la de `doc/evidencia_verificacion_sv_fase0.md` (19 filas); faltan solo `UT_DEMANDA_ELEC_GWH_NSA_M.csv` y `_Q.csv` |
| Reconstrucción del conjunto | `armar_conjunto.R` sobre la L3 de esta revisión, con `BCR.PIB_T.NOMINAL.v2026-09`: «11 vintages de 11 publicaciones»; sin CR, sha256 igual al de `doc/referencia/conjunto_fase1.csv` |
| Batería | Windows 11, R 4.6.1, `renv`: **454 PASS / 0 FAIL / 1 SKIP / 0 ERROR / 0 WARN**, 147 bloques, 18 archivos (más `helper-siesv.R`). `test-sincronizacion-l0.R` corrió. CI Linux (Ubuntu 24.04, BLAS de referencia 3.12.0): `[ FAIL 0 \| WARN 0 \| SKIP 0 \| PASS 454 ]` |
| Guardas de CI | `tests/test-adr-indice.R` (12/12; `CLAUDE.md`, `README.md` y `CITATION.cff` al día con la Fase 1) y `tests/test-integridad-referencial.R` pasan. `ci.yml`: `libgit2-dev` ya no está (SV1-09); `LANG: C.UTF-8` y BLAS de referencia se conservan; el paso de validación llama a `scripts/paso.R paso_validate_catalogs` |
| Guarda de variables libres | `tests/test-paquete.R` con `codetools::findGlobals()` pasa, en Windows y en Linux. Habría detectado `TRIM_ROMANO` |
| CI | Los 12 runs más recientes (de `91334f0` a `3df1502`): todos `success`. `3df1502`: 49039187675 (push a `main`, completado 17:18:16 -0600) y 49039502792 (el tag). `5fa7da1`: 49034760278. `9b30e2e`: 49035744441 y 49035749389. No hay PR abiertos en SIE-sv |
| Delegaciones (regla 4) | `2653f70` (2026-12-11 14:27) registra la delegación de A y B; la apertura es `5556b18` (14:30). `15b0ffc` (2026-12-12 15:42) registra las decisiones SV1-01..SV1-09 y la delegación de D, y es antecesor de `7a3ced6` (el primer commit de código del bloque D). Los bloques C y E no se delegaron: las decisiones de C (dónde y cómo se versiona el conjunto) y el nombre del tag constan como de Harold. `CLAUDE.md` dice que la delegación terminó con el cierre |
| Detalles delegados | Los rótulos «delegado al agente; se puede reabrir» del bloque D (prefijo `paso_`, `scripts/paso.R`, `extraccion_lib.R`, `doc/adquisicion.md`, `script_path` de `04_transformaciones.csv`, `capturar_d3()` por `topenv()`, pruebas, `make audit`, licencias) caen dentro de lo que las fichas SV1 cubren. Ninguno es una lectura del criterio de cierre. Siguen siendo los únicos detalles «que se pueden reabrir» (los de la Fase 0 los adoptó Harold) |
| Preguntas del agente | Dos veces el agente detuvo el trabajo y preguntó (regla 4): la guarda de `codetools` (`1c4f8d4`, resuelta por Harold el 2026-12-12) y la corrección de SV1-07 sobre `duckdb` (también resuelta por Harold). Ambas constan en `decisiones_sv_fase1.md` |
| Bitácora (regla 8) | Entradas del 2026-12-11 (`4a9c419`: 105 PASS / 0 FAIL) y del 2026-12-12 (`1c4f8d4`: 105 PASS / 0 FAIL), cada una con su commit y su máquina. El `make trace` del cierre se corrió con el código final de `R/` (verificado: sin cambios en `R/` desde `1c4f8d4`) |
| Índice de ADR | 12/12 celdas Estado = línea `**Estado:**`. Las enmiendas de la Fase 1 están en ADR-005 (`duckdb`), ADR-007, ADR-008, ADR-009, ADR-010 y ADR-012 |
| Propagación | `CITATION.cff` 0.2.0 / 2026-12-12; `DESCRIPTION` 0.2.0; `README.md` y `CLAUDE.md` declaran cerrada la Fase 1 y el fin de la delegación. La tabla de fases de la senda se conserva sin editar, con una nota fechada de la lectura sin UT |
| Pendientes del registro | «Lo que queda abierto» lista 5 puntos y todos están escritos en un documento vigente: PR #117 (checklist C, última casilla), plataforma, reproducción por terceros (SV0-06, Fase 3), paquete sin instalar (SV1-05 y SV1-09) y captura en transición (manual 7.3). El PR #117 de `SIE-el-salvador` sigue abierto (consulta de hoy), con última actualización del 2026-12-02. Ítems sin marcar en el checklist de la Fase 1: 3 (importación del PR #117, la revisión y el tag) |

---

### Límites de esta revisión

1. **Una sola plataforma.** Todo lo ejecutado corrió en Windows 11. El «sha256 sin CR» de la L3 en Linux con el código de la Fase 1 no se reprodujo aquí. Lo que hay en Linux es la batería del CI (454 PASS) y, para la L3 de la Fase 0, la reproducción de las dos revisiones anteriores (19/19, que contiene estos 17).
2. **La L0 es privada.** Esta sesión no leyó `hsssst00/SIE-sv-L0`. La L0 del clon se copió desde el árbol de trabajo de Harold (`data/L0_raw/`, 80 entradas: 53 archivos, `manifiesto.csv` y los demás) y se verificó contra el manifiesto con `verificar_l0_fisico.R` (53/53) y `check_l0_integrity.R`. Un tercero sin esa copia no puede rehacer la comparación (SV0-06, Fase 3).
3. **`make` y Git Bash.** `make` de Rtools lanzado desde Git Bash terminó en *Segmentation fault*. Desde `cmd` corrió completo. Es el comportamiento que `doc/entorno_windows.md` describe para Windows; se anota para quien repita este control.
4. **`make trace` no se corrió.** La regla 8 exige que cada corrida real se asiente en la bitácora en el mismo commit en que se usa su resultado, y esta revisión no es un commit del proyecto. Se comprobaron las dos entradas existentes, no su resultado. El verificador de celda no está en la batería de CI (los `.xlsx` están en `.gitignore`).
5. **Lo que consta solo en el chat.** La decisión de Harold del 2026-11-25 sobre UT, la aceptación de las recomendaciones de SV1-01 a SV1-09 (2026-12-12), `duckdb`, `codetools`, el nombre del tag y la lectura del criterio constan en texto escrito en el repositorio, dentro del mismo flujo de trabajo, con fecha. Todos los commits son de la identidad de Harold y ninguno lleva *trailer* de modelo: esta revisión no puede saber quién escribió cada texto ni si Harold vio la redacción final antes del merge.
6. **GitHub.** Esta vez la API respondió (autenticada con la cuenta de Harold, solo lectura); la conclusión de cada *run* se leyó completa, no la de cada trabajo individual.
7. **`SIE-el-salvador`.** Solo se consultó el estado del PR #117 (abierto). No se leyó su historia ni se corrió nada allá.
8. **Decisiones como dadas.** Se revisó si el código y los registros hacen lo decidido y quién lo decidió. No se juzgó si salir de UT, quedarse con `scripts/` fuera de `R/` (SV1-02) o no instalar el paquete en la Fase 1 (SV1-05) es lo correcto.
9. **No se probó la captura.** `planear_d3()`, `capturar_d3()` y los extractores de captura salen a la red; la regla 9 limita su uso. Se revisaron por lectura.

---

### Pendientes consolidados

| # | Pendiente | Fuente | Naturaleza |
|---|---|---|---|
| 1 | Nota fechada que marque el tag como creado (checklist E, frase del registro de cierre) y, al depositar este informe, el ítem de la revisión. Fila en `doc/auditorias/README.md` | M1 | Registro |
| 2 | Declarar en «Lo que queda abierto» (o en una nota) que `planear_d3()` y `capturar_d3()` dependen de `scripts/`, y dónde se resuelve: Fase 2, cuando se decida «lo que el cliente necesite de `scripts/`» (SV1-02). Corregir la cabecera de `captura_d3.R` (`source("R/captura_d3.R")`). Decidir si la guarda de `test-paquete.R` debe ver también los `source()` anidados | M2 | Decisión de Harold (cuándo) y registro |
| 3 | Notas de una línea sobre `src/` → `R/` en ADR-007, ADR-008 y ADR-010; nota en `catalogos/README.md` sobre `publicaciones_de_escenario()`; rutas de `doc/backlog_captura_vintages.md`, del encabezado de `doc/bitacora_verificaciones.md` y de `NAMESPACE` | M3 | Registro |
| 4 | `LICENSE-docs` («fuera de `src/`») y la licencia de `doc/adquisicion.md`, que pasó de `src/` a `doc/` | M3 | Decisión de Harold (ADR-008) |
| 5 | Comentario de `bootstrap_renv.R` sobre `usethis` | M4 | Cosmético |
| 6 | Importar el PR #117 de `SIE-el-salvador` cuando se fusione (manual 7.3). Desde ese momento la L3 vigente cambia y la referencia de sha256 sigue siendo `doc/referencia/conjunto_fase1.csv` | checklist C | Para la Fase 2 |
| — | *Abiertos por diseño, ya declarados:* Linux sin `make master` en CI; reproducción por terceros (Fase 3, SV0-06); paquete sin instalar ni `R CMD check` (Fase 4); rutas con `here::here()` (SV1-06, Fase 2); captura en `SIE-el-salvador` mientras no cierre su Fase 7 | registro | Declarados |

**Fila sugerida para `doc/auditorias/README.md`** (la deposita Harold):

`| auditoria_independiente_fase1_SIE-sv.md | 2026-12-19 | 3df1502 (cierre de la Fase 1 de SIE-sv; tag v0.2.0-fase1 en 3df1502) | M1–M4 | — |`

---

### Veredicto

**¿Está genuinamente cerrada la Fase 1 de SIE-sv, y bien certificado el cierre? Sí, en el fondo y en la certificación. Quedan cuatro menores de registro, y uno de ellos (M2) conviene dejarlo escrito antes de diseñar el cliente.**

La fase hizo lo que su criterio pide:
- movió el código a `R/` con `git mv` y sin editar, y lo dejó sin copias de la lógica ni funciones repetidas;
- hizo que el pipeline, el `Makefile` y el CI llamen al paquete por 16 funciones que coinciden con los 16 pasos;
- salió de UT con conteos que se recalculan exactos (79 → 53, 106 → 105, 11 → 10, 19 → 17);
- mantuvo los mismos sha256: los 17 CSV salen igual, con el `Makefile` real, en otra máquina, tanto desde el conjunto de referencia como desde la L0 vigente.

A diferencia de la Fase 0, esta vez las decisiones están firmadas por Harold y fechadas antes de la evidencia, la delegación se registró antes de usarse y nombra bloques y fichas, y el agente se detuvo a preguntar en los dos puntos que las fichas no cubrían.

Lo que esta revisión no certifica: que la L3 de la Fase 1 sale igual en Linux (el CI corre la batería, no `make master`) ni que un tercero pueda reproducirla (la L0 es privada). Los dos están declarados en el registro y en la senda. M2 apunta a la Fase 2: el criterio dice que la captura vive en `R/`, y dos de sus funciones todavía necesitan el repositorio para ejecutarse.

---

### Nota de remediación (2026-12-19)

Agregada por quien remedió; el informe de arriba se conserva sin editar.

| Hallazgo | Resolución | Commit |
|---|---|---|
| M1 | Ítems de revisión y de tag del checklist de la Fase 1, bloque E, marcados con nota fechada (tag del 2026-12-12 17:19:58 -0600 sobre `3df1502`, después del run 49039187675). Sección «Revisión independiente de la Fase 1 de SIE-sv (2026-12-19)» en el índice de ADR, sin editar el registro de cierre. Fila en `doc/auditorias/README.md` | `cd0c158` y este depósito |
| M2 | Harold decidió (2026-12-19) dejar abierta para la Fase 2 la dependencia de `planear_d3()` y `capturar_d3()` hacia `scripts/`, con lo que el cliente necesite de `scripts/` (SV1-02). Queda en `decisiones_sv_fase1.md`, en la sección nueva del índice y en la cabecera de `R/captura_d3.R`, que ahora indica `pkgload::load_all()` en vez de `source("R/captura_d3.R")`. La guarda de `tests/test-paquete.R` no cambia | `cd0c158` |
| M3 | Nota de una línea sobre `src/` → `R/` en ADR-007, ADR-008 y ADR-010; nota en `catalogos/README.md` sobre `publicaciones_de_escenario()` (salió en `6d23086`); rutas de `R/` en `doc/backlog_captura_vintages.md` y en el encabezado de `doc/bitacora_verificaciones.md`; nota en el Anexo E del manual; `NAMESPACE`. `LICENSE-docs` ya no excluye los `.md` de `src/`: `doc/adquisicion.md` queda bajo CC BY 4.0 (decisión de Harold, 2026-12-19). Las notas fechadas de las fichas de `01_publicaciones/` no se tocaron, como pide el informe | `cd0c158` |
| M4 | Comentario de `scripts/bootstrap_renv.R`: `usethis` salió del lock; `yaml` sigue por `htmlwidgets`, `knitr`, `pointblank` y `rmarkdown`. `NAMESPACE`, en M3. `tests/helper-siesv.R` no se tocó: el informe lo da por histórico y explícito | `cd0c158` |

**Fuera de los hallazgos.** Los dos ítems de la Fase 0 que hizo la Fase 1 en `6d23086` (la etapa de escenario de
`conjunto_lib.R`; `Package:`, `.Rproj` y la cabecera de `make audit`) quedan marcados en `doc/checklist_sv_fase0.md`,
con nota fechada.

**Pendientes del informe.** El 6 (importar el PR #117 de `SIE-el-salvador` cuando se fusione) pasa a la Fase 2; al
2026-12-19 sigue abierto. Los abiertos por diseño no cambian. Tag de la remediación: `v0.2.1-fase1`, sobre el merge de
este PR, cuando su CI quede en verde. No sustituye a `v0.2.0-fase1`; `CITATION.cff` sigue en 0.2.0.

**Desvíos y límites.** Remedió el agente (Claude, modelo `claude-opus-5-5`) en una sesión distinta de la que auditó, y,
a pedido de Harold, hizo los commits, el merge y el tag. Batería en Linux (Ubuntu 24.04, R 4.6.1, `renv::restore()`,
`LANG=C.UTF-8`) sobre `cd0c158` con este informe: 456 PASS / 0 FAIL / 0 SKIP / 0 ERROR en 147 bloques; `make validate`
salió con 0. No se volvió a correr `make master` con L0: ningún cambio toca código de transformación, catálogos de datos
ni `data/`. El único archivo de `R/` que cambió es `captura_d3.R`, y solo en comentarios.
