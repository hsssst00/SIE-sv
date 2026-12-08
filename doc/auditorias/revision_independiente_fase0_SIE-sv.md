## Revisión independiente — cierre de la Fase 0 de SIE-sv (separación)

**Repositorio auditado:** `github.com/hsssst00/SIE-sv` (clon fresco de `origin/main`, 2026-12-08).
**HEAD real de `main`:** `26f7c25` — *"Merge pull request #12 from hsssst00/remediacion-sv-f0/locale"* (2026-11-25 15:59 -0600). 562 commits en total.
**Commit auditado:** `26f7c25`. Contiene «## Cierre de Fase 0 de SIE-sv (2026-11-22)» (línea 51 de `doc/adr/README.md`) y, debajo, cuatro notas fechadas del 2026-11-23 y del 2026-11-25.
**Rango:** `7cbca83..26f7c25`: 26 commits (12 merges), 371 archivos, +3 045 / −24 207 líneas. Son los PR #1 a #8 (la fase), el #9 (registro de cierre) y los #10 a #12 (remediación de una revisión anterior, ver I1). `7cbca83` es el mismo objeto en los dos repositorios.
**Tags:** `v0.1.0-fase0` **ya existe**. Es anotado, del 2026-11-25 16:00:52 -0600, y apunta a `2aa3327` (merge del PR #10). Los PR #11 y #12 quedan fuera de todo tag. El encargo preveía esta revisión antes del tag (límite 1).
**Encargada por:** Harold, 2026-12-08 («Encargo — revisión independiente del cierre de la Fase 0 de SIE-sv»).
**Ejecutada por:** Claude (modelo configurado `claude-opus-5-5`), en una sesión nueva que no participó en la Fase 0. Ningún commit del rango lleva *trailer* de modelo; los registros dicen «el agente». En la historia heredada, 28 commits llevan `Claude Opus 5.5`. No se puede saber qué modelo produjo el rango: la independencia es de sesión y de método, y no se puede afirmar que sea de modelo.

**Método.** El de la serie (sección siguiente). Se instaló R 4.6.1 (CRAN `4.6.1-9.2404.0`) en Ubuntu 24.04.5, con BLAS/LAPACK de referencia 3.12.0 y `LANG=C.UTF-8`, como el CI. `renv::restore()` instaló los 125 paquetes de `renv.lock` (binarios de P3M para *noble*); `renv::status()` sin problemas. Los controles corrieron en una copia descartable del clon. Todo lo recalculable se recalculó en Python sobre `git show`. El estado del CI se leyó en la página pública de Actions; la API de GitHub no estuvo disponible.

Hubo acceso de lectura a `hsssst00/SIE-sv-L0` (clon superficial, HEAD `23a5ca3`). Con él se materializó la L0 en la copia descartable y se corrió `make master`. Además, en otra copia descartable de `SIE-el-salvador@7cbca83` (`renv::restore()` de sus 189 paquetes), se corrió `make master` con el conjunto declarado. Los archivos crudos no salieron del espacio de trabajo y no aparecen en este informe (ADR-008). La memoria del proyecto se consultó solo para ubicar el repositorio; ningún hecho de este informe sale de ahí ni de documentos fuera del clon.

---

### Metodología heredada de las revisiones anteriores

Se aplica el protocolo de `doc/historico/auditorias/auditoria_independiente_fase6_SIE-el-salvador.md`:

1. **Fuente única de verdad:** clon fresco de `origin/main`. Nunca resúmenes de sesión, mensajes de commit ni autorreportes.
2. **Nada se rellena desde el chat.** Lo que solo se explicaría por contexto de conversación es hallazgo.
3. **Lectura del contenido, no del diff** (`git show <rev>:<ruta>`).
4. **Recálculo independiente** de toda cifra recalculable.
5. **Ejecución de los controles del propio proyecto.**
6. **Severidad en tres niveles** (`C#`, `I#`, `M#`), con los criterios y precedentes de las revisiones de las Fases 4 a 6 de `SIE-el-salvador`.
7. **Estructura fija del informe.** La nota de remediación la agrega quien remedia.
8. **Sin autoridad decisoria.** Las decisiones son de Harold (regla 4 de `CLAUDE.md`).

**Batería de verificaciones recurrentes** y resultado en este cierre:

| # | Verificación | Origen | Resultado ahora |
|---|---|---|---|
| 1 | Estado de fase propagado a `CLAUDE.md` y `README.md` | F0 C2, F1v C1, F2 C1 | Limpio en «Fase 0 de SIE-sv cerrada el 2026-11-22». Los dos dicen todavía «tag propuesto» (M1) |
| 2 | Celda del índice de ADR = línea `**Estado:**` | F0 C3, F1v C1 | Limpio: 12/12 (recálculo propio, guard y `make audit`) |
| 3 | El tag apunta al commit de cierre | F0 C2 | El tag existe y apunta a `2aa3327`, que contiene el registro y la adopción de I1 anterior. Se creó sin la revisión depositada (I1). Los PR #11 y #12 no tienen tag (pendiente 2) |
| 4 | CI en verde sobre el commit certificado | F0 C2; límite 3 de F2 | Limpio: #41 sobre `26f7c25`, #35 sobre `2aa3327` (el del tag), #29 sobre `af35530` (el que cita el registro) |
| 5 | `CITATION.cff` al día | F0 M4, F2 M1, F4 M1 | Limpio (0.1.0, 2026-11-22) |
| 6 | Dependencias usadas = declaradas | F2 M1, F3 I3, F4 M2/M6 | Limpio: 13 `Imports` = 13 de `bootstrap_renv.R`, sin `Suggests`. Todo `pkg::` y `library()` está declarado, salvo `renv` y los paquetes base. `duckdb` y `xml2` están declarados y no se usan; `xml2` lo anota, `duckdb` lo fija ADR-005 |
| 7 | Conteos transcritos a mano | F3 M5, F4 M2, F5 M2 | **Reincide (M2)**: dos cifras no se reproducen; las demás recalculables, sí |
| 8 | Nombres o comentarios que prometen otra cosa | F2 M2, F4 M3, F5 M2 | **Reincide (M5)** |
| 9 | Evidencia que un tercero no puede re-derivar | F1 I3, F2 I2, F5 I3 | Mejoró en lo técnico: el bloque D se reprodujo aquí en Linux (19/19). **Empeoró en el registro: la revisión que cita la remediación no está en el repositorio (I1)** |
| 10 | Independencia de quien decide y de quien revisa | F2 I2, F4 M5, F5 I2, F6 I2 | Mejoró: Harold adoptó la senda y los detalles de A y C2. Queda un detalle de B1 (M4) |
| 11 | Fallo silencioso en transformación o validación | F3 C1 | Limpio: con `LC_ALL=C`, `validar_conjunto.R` se detiene con «FALLO VISIBLE [locale]». Las pruebas de X-13 no se saltaron (0 SKIP) |
| 12 | Cifras de la certificación recalculadas | todas | Limpio en todo lo recalculable, salvo M2 |
| 13 | Reglas antes que resultados | F4 I1, F5 I1, F6 I1 | No verificable: las lecturas del criterio y la corrida del bloque D tienen la misma fecha, y el registro se escribió después (límite 4) |
| 14 | Reproducibilidad entre entornos | F5 I4 | **Limpio y nuevo:** la L3 sale igual en Linux que en Windows (19/19 «sha256 sin CR») |
| 15 | Fechas verificables | F6 M1 | Limpio: ningún commit del rango es anterior a su padre. Las notas de fechas del 2026-11-23 están |
| 16 | Lo que decide un ADR cerrado se cumple o se enmienda | `CLAUDE.md`; índice de ADR | Limpio en lo sustantivo (excepción B2 anotada en ADR-007 y ADR-011). ADR-011 quedó atrás respecto de ADR-008 (M1) y el catálogo respecto de ADR-008 (M3) |
| 17 | *Nueva:* todo documento que se cita existe en el repositorio | método, regla 2 | **I1** |

---

### Resumen para orientarse

**En el fondo, el criterio de cierre de la Fase 0 se cumple, y esta revisión lo comprobó por su cuenta.**

- SIE-sv no tiene código de pronósticos. `src/` tiene solo `adquisicion/`, `transformacion/` y `validacion/`. El `Makefile` tiene los 14 objetivos que lista `CLAUDE.md`. B1 sacó de `renv.lock` exactamente los 13 paquetes de modelos.
- La copia es fiel: `7cbca83` es el mismo objeto en los dos repositorios. Los 90 documentos de `doc/historico/` tienen blob idéntico al de `7cbca83`, y ningún commit posterior al PR #5 los tocó.
- Con la L0 privada materializada en esta máquina (79/79 PASS), `make master` sobre `26f7c25` escribe los 19 CSV de la tabla de la evidencia. Los 19 tienen el «sha256 sin CR» de la tabla y el mismo número de filas. Es la primera prueba de que la L3 sale igual en Linux.
- `SIE-el-salvador@7cbca83`, corrido aquí con el conjunto declarado, da los mismos 19 archivos byte a byte que SIE-sv (19/19).
- Los conteos de B2, de ADR-012 y de `renv.lock` se reproducen todos: 18, 22, 11, 11, 9, 4; 20, 45, 3, 5, 79; 125.

**Controles del proyecto en una tercera máquina:**
- Batería: **568 PASS / 0 FAIL / 0 SKIP / 0 ERROR / 0 WARN** en 200 bloques `test_that` (20 archivos, 14 s). `test-sincronizacion-l0.R` corrió fuera de CI.
- `make validate`, `make audit` y `scripts/check_l0_integrity.R`: salida 0 los tres.

**No hay hallazgos críticos.** Hay un IMPORTANTE:

- **I1:** la remediación de los PR #10 a #12 cita en 28 lugares de 16 archivos una «auditoría independiente de la Fase 0 de SIE-sv» que no está en el repositorio. El tag se creó el 2026-11-25 sin esa revisión depositada, y su mensaje cita además una «A8» de un documento de remediación que tampoco está. Un tercero no puede saber qué decía cada hallazgo ni si alguno quedó sin remediar.

**Hay cinco MENORES:**
- M1: registros que no siguieron al tag;
- M2: dos conteos transcritos que no se reproducen;
- M3: `condiciones_uso` del catálogo que contradice a ADR-008;
- M4: un detalle delegado de B1 anterior al registro de la delegación;
- M5: comentarios y nombres heredados.

**Nada pide volver a correr nada.** I1 se resuelve depositando lo que falta o declarando dónde está. Los menores son registro.

---

### Hallazgos — CRÍTICO

Ninguno.

---

### Hallazgos — IMPORTANTE

#### I1. La revisión independiente que cita la remediación no está en el repositorio, y el tag se creó sin ella

**Qué dice el repositorio.**
- La senda adoptada (`doc/senda_sie_sv.md`) dice que cada fase cierra con «sección "Cierre de Fase N de SIE-sv" en el índice de ADR, revisión independiente y tag».
- El registro de cierre dice: *«La revisión independiente en `doc/auditorias/` y el tag quedan a cargo de Harold.»*
- El checklist, bloque E, tiene sin marcar: *«[ ] Revisión independiente en `doc/auditorias/` y tag `v0.1.0-fase0` (Harold).»*

**Qué hay.**
- `doc/auditorias/` contiene solo `README.md`. Su índice no tiene filas. `make audit` informa «Documentos en doc/auditorias/ 0».
- El tag `v0.1.0-fase0` existe desde el 2026-11-25. Su mensaje dice: *«Incluye la adopción de I1 de la auditoría independiente»* y *«según A8 = (a) de la remediación de la auditoría independiente de la Fase 0»*. Ningún archivo del repositorio define «A8».
- La frase «independiente de la Fase 0 de SIE-sv» aparece 28 veces en 16 archivos vigentes: `.github/workflows/ci.yml`, `CLAUDE.md`, `catalogos/README.md`, ADR-007 a ADR-011, el índice de ADR, `doc/calendario_divulgacion_bcr.md`, el checklist, `decisiones_sv_fase0.md`, la senda, `scripts/bootstrap_renv.R`, `src/transformacion/l3_predictores_reglas.R` y `tests/test-l3-pib-objetivo.R`.
- Las notas citan los hallazgos I1 y M1 a M8. M9 aparece solo en el mensaje del commit `10793c7`. Las pruebas que ese commit cambia la llaman «adenda».

**Por qué es IMPORTANTE.** Las notas cambian el estado de lo certificado. Hay tres casos:
- convierten en decisiones de Harold el criterio y los detalles que eran propuestas del agente;
- cierran ADR-008 para SIE-sv;
- corrigen el registro de cierre.

Todas descansan en un documento que el repositorio no tiene. Un tercero no puede comprobar tres cosas:
- qué decía cada hallazgo;
- si M9 y la «adenda» son lo mismo;
- si algún hallazgo quedó sin remediar.

Tampoco puede comprobar qué opciones ofrecía A8. Es la familia de la verificación 9 (F1 I3, F2 I2, F5 I3) y cae bajo la regla 2 del método. El orden también importa: el tag se creó antes de depositar la revisión, al revés de lo que fija el checklist.

**Lo que esta revisión sí pudo comprobar.** Verificó el estado actual por su cuenta, y lo que las notas afirman sobre el repositorio es cierto donde se puede recalcular:
- 90 blobs idénticos y una copia (M6 de las notas);
- fechas de `aa8089f` y `7cbca83` (M1 de las notas);
- guarda de locale (M8 de las notas);
- semilla de X-13 (la «adenda»).

No puede decir si la remediación fue completa respecto de lo que se pidió.

**Remedio sugerido (decisión de Harold).** Depositar en `doc/auditorias/` la revisión anterior, con su nota de remediación y el documento que define A8, y la fila del índice. O bien declarar en el registro dónde están y por qué no se versionan. Después, decidir cómo se relaciona esta revisión con aquella. No hace falta volver a correr nada.

---

### Hallazgos — MENOR

**M1. Registros que no siguieron al tag ni a la remediación.**
- `README.md` y `CLAUDE.md` dicen *«tag `v0.1.0-fase0` propuesto»*. El tag existe desde el 2026-11-25. El guard no lo detecta, porque solo exige «Fase 0 de SIE-sv […] cerrada».
- El ítem E del checklist sigue sin marcar (ver I1).
- ADR-011, tabla «Herencia»: *«008 Licencias | **Vigente**, sin cambios»*. Desde el 2026-11-25, ADR-008 tiene una nota de SIE-sv que cambió su línea **Estado:**. ADR-011 no tiene nota de eso.
- Índice de ADR, «Regla de este índice»: *«Se verifica con un `grep`; en Fase 3 corresponde un `test_that()` que lo compruebe automáticamente»*. Esa prueba existe (`tests/test-adr-indice.R`) y corre en CI.
- La tabla del índice no distingue los ADR que ADR-011 declara históricos en SIE-sv (001, 002 y la parte de modelos de 004). Sus descripciones son las heredadas: *«Horizonte y diseño de los dos ejercicios»* y *«matriz de predictores»* (ADR-010). El primer párrafo del índice no remite a la tabla «Herencia» de ADR-011.

Es la familia de M5 de Fase 6, M2 de Fase 5 y M3 de Fase 4.

**M2. Dos conteos transcritos no se reproducen.**
- Checklist, B1: *«Salen los catálogos `06_modelos` (58 YAML)»*. En `fccea38`, `catalogos/06_modelos/` tiene 57 YAML (56 modelos y `_plantilla.yaml`) y un `.gitkeep`. B1 borró 57 YAML.
- ADR-009, nota de SIE-sv del 2026-11-22: *«el lockfile no registra las dependencias de 66 de sus 189 paquetes»*. En `7cbca83`, 27 registros de `renv.lock` no tienen los campos descriptivos (`Title`, `Description` y los demás), y en `69912f9` son 26, la cifra que usa el checklist para el *snapshot*. 66 es el número de registros sin campo `Imports`. No sirve como medida: 35 de los 125 registros completos de hoy tampoco lo tienen, porque esos paquetes no importan nada.

Ninguna de las dos cambia un resultado. Las demás cifras recalculables de la certificación se reproducen (ver la tabla de verificaciones limpias).

**M3. El campo `condiciones_uso` del catálogo contradice a ADR-008.**
- 18 de los 20 YAML de `01_publicaciones/` (todos los del BCR) dicen: *«En gestión, no por relevamiento pendiente (ADR-008, enmienda 2026-08-12): consulta formal enviada al BCR…»*. ADR-008 resolvió el BCR el 2026-10-14: default conservador y política por fuente.
- `UT.DEMANDA_TOTAL_MENSUAL.yaml` dice: *«No verificado — pendiente relevamiento (ADR-008)»*. ADR-008, enmienda del 2026-09-16: *«Tramo cerrado»*.
- `make audit` informa 1 Resuelto, 18 En gestión, 1 No verificado y *«Total sin resolver: 1»*. La línea **Estado:** de ADR-008 dice *«en SIE-sv no queda ningún tramo abierto»*.

Es heredado: el texto es el mismo en `7cbca83`, y la enmienda del 2026-10-14 dejó dicho que los catálogos no cambiaban «aquí». Pero desde ADR-012 el catálogo de SIE-sv describe lo que el servicio sirve, y ADR-008 se cerró para SIE-sv sin tocarlo.

**M4. Un detalle delegado de B1 se fijó antes de que la delegación se registrara, y la adopción no lo nombra.**
- El checklist, B1, dice: *«El mecanismo `CONJUNTO=`/`SALIDA=` de `make master` **se queda** […]. Detalle delegado al agente; se puede reabrir.»* La línea entró en `d2add61` (PR #2, 2026-11-22 10:35 -0600).
- La delegación de la Fase 0 se registró en `CLAUDE.md` en `723a443` (PR #5, 12:11 -0600). La regla 4 exige que *«la autorización se registra aquí antes de usarse»*.
- La adopción del 2026-11-23 (`decisiones_sv_fase0.md`) cubre los ocho puntos de esa sección (A, C2 y la regla de importación) y la senda. No cubre este detalle de B1.

El detalle cae dentro de lo que la delegación cubría (bloque B), y su peso es bajo: la lectura «la L3 vigente es lo que `make master` sin `CONJUNTO` escribe» lo nombra, pero no depende de él. Queda como el único detalle de la fase que sigue «se puede reabrir». Es el residuo de la familia de la verificación 10.

**M5. Comentarios y nombres heredados que prometen otra cosa.**
- `.github/workflows/ci.yml`: el paso de BLAS de referencia se justifica con *«Con OpenBLAS, V10 y el random forest de V20 dan otros valores»*. V10 y V20 son de la verificación sintética de modelos, que salió en B1.
- `scripts/bootstrap_renv.R`, cabecera: *«este repositorio se creó sin acceso a CRAN, así que este paso no se ha ejecutado todavía»*.
- `src/adquisicion/importar_registro_lib.R` (cabecera) y el manual, sección 7.3: las publicaciones que se ignoran son *«FRED, FMI, BM y CBO»*. Desde ADR-012 también se ignoran las 45 de `doc/pendientes_fuentes.md`. La regla del código es correcta (ver la verificación 12 de la tabla); solo el texto quedó corto.
- `DESCRIPTION` (`Package: SIEElSalvador`), `SIE-el-salvador.Rproj` y la cabecera de `make audit` (*«FACTSHEET SIE El Salvador»*) conservan el nombre del otro producto. Puede ser deliberado hasta que exista `siesv` en la Fase 1, pero ningún documento lo dice.

---

### Verificaciones que resultaron limpias (con las cifras)

| Verificación | Resultado |
|---|---|
| `testthat::test_dir("tests")` sobre `26f7c25` (Ubuntu 24.04.5, R 4.6.1, `renv::restore()`, BLAS/LAPACK de referencia 3.12.0, `LANG=C.UTF-8`) | **568 PASS / 0 FAIL / 0 SKIP / 0 ERROR / 0 WARN**, 200 bloques, 20 archivos, 14 s. `test-sincronizacion-l0.R` corrió (14 expectativas). No escribe nada versionado |
| `make validate`, `make audit`, `Rscript scripts/check_l0_integrity.R` | Salida 0 los tres. Esquemas OK; integridad referencial OK. `check_l0_integrity`: 79 vintages, manifiesto ↔ `08_vintages` consistentes. `make audit`: 20 publicaciones, 13 metodologías, 3 instituciones, 106 series, 11 transformaciones, 19 series maestras, 79 vintages, 11 rupturas; índice de ADR 12/12 |
| 1. Sin código de pronósticos | `src/` = `adquisicion/` (14 archivos, con su `README.md`), `transformacion/` (18) y `validacion/` (8), más los `.gitkeep`. `Makefile`: 14 objetivos, los de `CLAUDE.md`. B1 (`d2add61`) borró 139 archivos, entre ellos 34 pruebas, los 5 scripts que nombra el checklist y 6 directorios de `src/`. `renv.lock`: 189 → 176 en B1 (salen exactamente BVAR, MCS, fable, fabletools, glmnet, lightgbm, midasr, ranger, scoringRules, tsDyn, tsibble, urca y vars), → 175 en B2 (tempdisagg), → 125 en el PR #4 (50 huérfanas; sin altas ni cambios de versión; 26 registros completados). La búsqueda del registro (`pronostic\|forecast\|bvar\|arimax`) da un solo comentario de `bootstrap_renv.R`, en `f7bd698` y en `26f7c25`. Una búsqueda más amplia (escenario, proyección, modelos) solo encuentra lo declarado: la etapa de escenario de `conjunto_lib.R` (pendiente de Fase 1), el vocabulario de `rol` en `datapackage.json` (anotado) y textos con nota en `src/adquisicion/README.md`, `catalogos/README.md`, ADR-007, ADR-008, ADR-009, ADR-010 y `doc/calendario_divulgacion_bcr.md`. CI: el paso de `verificar_motor_sintetico.R` ya no está |
| 2. Fidelidad de la copia | `7cbca83` es el mismo commit en los dos repositorios: mismo hash y mismo árbol (`023787bc…`), 536 commits de historia en ambos |
| 3. Historia heredada sin editar | `doc/historico/` tiene 94 archivos. **90 tienen blob idéntico** a un archivo de `7cbca83` con el mismo nombre. En el PR #5, git registra 89 renombres al 100 % y una copia (`auditorias/README.md`). Los 4 restantes son nuevos: `README.md`, `cierres_SIE-el-salvador.md` y las copias de `README.md` y `CLAUDE.md`, que son las de `aa8089f` (anotado). `cierres_SIE-el-salvador.md` es copia literal de las 8 secciones de cierre del índice de `7cbca83` (47 308 caracteres idénticos). **Ningún commit posterior a `b66df79` toca `doc/historico/`** |
| 4. Conteos de B2 (`6825482` → `a08ebf1`) | Manifiesto y `08_vintages`: 97 → 79 filas (−18: FMI 8, FRED 7, BM 2, CBO 1). `01_publicaciones`: −22 fichas (FMI 9, FRED 7, BM 5, CBO 1). `03_series`: −11. `05_series_master`: −11 (10 `escenario`, 1 `referencia`). `04_transformaciones`: −9. `00_instituciones`: −4 (BM, CBO, FMI, FRED). Ninguna fila que queda cambió. `httr2` y `tempdisagg` salen de `DESCRIPTION` |
| 4. Conteos de ADR-012 (`b8bbcbf` → `405b1a4`) | `01_publicaciones`: 65 → **20** (−45: BCR 23, MH 7, ISSS 5, SECMCA 5, ONEC 2, BID 2, CEPAL 1). Ninguna de las 45 tenía vintage ni serie. `doc/pendientes_fuentes.md` nombra exactamente esas 45. `02_metodologias`: −2 (deuda pública). `09_rupturas`: −3 (R007, R012, R014) y 6 cambiadas (R006, R008, R009, R010, R011, R013). `00_instituciones`: −5 (BID, CEPAL, ISSS, MH, SECMCA); quedan BCR, ONEC y UT. Manifiesto: **79** filas. `renv.lock`: **125** |
| 5. Coherencia del registro | Manifiesto y `08_vintages`: 79 = 79, mismos `vintage_id`, 0 discrepancias en archivo, sha256, `sha256_norm` y publicación, 79 archivos distintos. Las 20 publicaciones tienen vintage; 12 tienen series (las 8 restantes son las «registradas sin L3»). 0 series, vintages o filas del manifiesto sin ficha. Rupturas: 14/14 referencias resuelven. Predecesoras de `02` presentes. Las 79 filas de `08` son idénticas a las de `SIE-el-salvador@7cbca83`; el manifiesto de allá tiene solo las 18 de B2 de más |
| 6. Evidencia del bloque D, por dentro | Los 36 vintages declarados existen en `08_vintages` y son de 12 publicaciones (25 de UT y 11 más). Para las 11 publicaciones del BCR y la ONEC es el último vintage. De UT entran los 25 que cubren cada año; queda fuera `v2026-07`, al que reemplaza `v2026-08`. `scripts/armar_conjunto.R` rehecho aquí da «36 vintages de 12 publicaciones»: con LF, sha256 `8bd541e8…`; con CRLF, **`31ff0e20…`, el de la evidencia**. Los 19 archivos de la tabla son exactamente los que escribe `make master` (las 18 filas de `05_series_master` que no son `intermediate`, más `PIB_SA_PROPIO_Q_outliers.csv`). Filas: el `inicio` de cada serie es el del catálogo; el fin de L3 excede el `fin` del catálogo en 0 a 3 períodos, como corresponde a `fin` = fin del vintage en que se registró la serie (`catalogos/README.md`, nota F6-19). Commits citados: `405b1a4`, `7cbca83` y `23a5ca3` existen. En `405b1a4`, `src/transformacion/` y `src/validacion/` son iguales a `7cbca83` salvo comentarios, como afirma la evidencia |
| 6. Opcional: L3 desde la L0 privada | `SIE-sv-L0` en `23a5ca3` (el de la evidencia). `make materializar-l0`: 79 copiados, **79 PASS / 0 FAIL / 0 AUSENTE**. `make master` sobre `26f7c25`: código 0, 59 s, 19 CSV. **19/19 «sha256 sin CR» iguales a la tabla y 19/19 conteos de filas iguales.** Los archivos de Linux no tienen CR, así que su sha256 de bytes es el «sin CR»; el sha256 de bytes de Windows no se puede comparar aquí. `SIE-el-salvador@7cbca83` con `CONJUNTO=data/conjuntos/bloque_d.csv`: código 0, etapa de escenario omitida (las 5 publicaciones de FRED y FMI) y **19/19 archivos byte a byte iguales a los de SIE-sv**. Las dos corridas no cambiaron ningún archivo versionado |
| 7. CI (página pública) | #41 (45709356546) sobre `26f7c25`: verde. #35 (45189776662) sobre `2aa3327`, el del tag: verde, como dice el mensaje del tag. #29 (45099077983) sobre `af35530`, el que cita el registro: verde. #32 sobre `f7bd698` (merge del registro), #24 (45083384498) sobre `405b1a4`, el del checklist D, y #38 sobre `d32f49b`: verdes. #1 sobre `7cbca83` falló; es el defecto de `libnode` que corrige `d172a53` y que está anotado |
| 8. Propagación del cierre | `README.md` y `CLAUDE.md`: «Fase 0 de SIE-sv cerrada el 2026-11-22». `CLAUDE.md`, regla 4: la delegación de la Fase 0 «terminó con su cierre, el 2026-11-22»; desde ahí la regla rige sin excepciones. `CITATION.cff`: 0.1.0, 2026-11-22. El guard pasa. Lo que no siguió está en M1 |
| 9. Índice de ADR | 12/12 celdas Estado = línea `**Estado:**` (incluida la de ADR-008, larga). La nota M2 del 2026-11-25 cubre los tres párrafos heredados que nombran FMI, FRED, Banco Mundial, CBO, MH, SECMCA, ISSS, CEPAL y BID y el disparador de ADR-009. Lo que queda está en M1 |
| 10. Lo que queda abierto | Cada pendiente del registro está escrito en un documento vigente: `conjunto_lib.R` en el checklist, B; la captura en transición en el manual 7.3, en ADR-012 §4 y en las decisiones; la reproducción por terceros en la senda (Fase 3, SV0-06); la plataforma en la evidencia (y ahora probada aquí); ADR-008 con nota. Ítems sin marcar: 2 en el checklist (el de Fase 1 y el E de I1) y uno recurrente en `doc/metodologia/empalme_cuentas_nacionales.md` («registrar el número de observaciones…»), que no es de la fase. Sin `TODO` ni `FIXME` en archivos vigentes. PR abiertos en SIE-sv: ninguno (los 12 PR están fusionados en `main`). En `SIE-el-salvador`, el #116 sigue abierto y no toca nada de esto. El #117, abierto el 2026-12-01, después del cierre, agrega 3 vintages de publicaciones de SIE-sv (ver pendiente 8) |
| 11. Decisiones delegadas | Rótulos de la Fase 0: checklist B1 (`CONJUNTO=`/`SALIDA=`, ver M4) y C (reparto de documentos); `decisiones_sv_fase0.md`, ocho puntos (seis de A, uno de C2 y la regla de importación de C), adoptados por Harold el 2026-11-23. Ninguno es una lectura del criterio de cierre: las tres lecturas del registro dicen «decididas por Harold el 2026-11-22». Los demás rótulos «delegada» del repositorio (`conjunto_lib.R`, ADR-008, `calendario_bcr_extraer.R`) son de fases de `SIE-el-salvador` |
| 12. Regla de transición | `importar_registro_lib.R`: una fila pasa si su `publicacion_id` tiene YAML en `catalogos/01_publicaciones/` (sin `_plantilla`) y su `vintage_id` no está en SIE-sv. Se detiene si el mismo `vintage_id` tiene otro sha256 o si en el origen manifiesto y `08` no coinciden. El manual 7.3 describe lo mismo. Ensayo en seco aquí: contra `7cbca83`, 0 filas nuevas y 18 ignoradas; contra la cabeza del PR #117, 3 nuevas (IVAE, remesas y balanza comercial, `v2026-11`) y 18 ignoradas. SIE-sv no capturó nada por su cuenta: sus 79 filas están todas en el origen |
| Remediación del rango (PR #10 a #12) | La guarda de locale detiene `make master` con `LC_ALL=C`. Con la semilla fija, las dos pruebas de X-13 corren (0 SKIP). En `26f7c25`, el código de transformación difiere de `7cbca83` solo en `validar_conjunto.R` y `l3_predictores_reglas.R` (la guarda), y la L3 no cambió (19/19) |

---

### Límites de esta revisión

1. **El encargo y el estado real no coinciden.** El encargo pedía revisar después del PR de cierre y antes del tag. Al empezar, el tag existía y `main` tenía además la remediación de otra revisión (PR #10 a #12). Se auditó el HEAD, como dice el encargo, y el rango incluye esa remediación.
2. **La revisión anterior no está en el clon (I1).** Por la regla 1, esta revisión no la buscó ni la usó. No puede decir si sus hallazgos se remediaron todos.
3. **GitHub.** La API no estuvo disponible. La página pública de Actions da la conclusión de cada run, pero no el estado de cada job. La lista de PR no se pudo leer (robots); los PR abiertos se infirieron de las referencias `refs/pull/*`.
4. **Lo que consta solo en el chat.** No están versionados:
   - las fichas F8-01 a F8-09 (lo dice la nota de I1 en `decisiones_sv_fase0.md`);
   - el pedido de delegación;
   - el procedimiento A del bloque D;
   - la decisión de borrar las filas de B2;
   - las tres lecturas del criterio.

   El registro las atribuye a Harold, el 2026-11-22. Esta revisión no puede saber si las lecturas se fijaron antes o después de la corrida del bloque D, que es del mismo día.
5. **Windows.** No se reprodujo el sha256 de bytes de la tabla (CRLF). La igualdad entre plataformas se probó con el «sha256 sin CR», que es la convención que fija la propia evidencia.
6. **Almacén de L0.** El clon de `SIE-sv-L0` es superficial: se comprobó su HEAD (`23a5ca3`), no su historia. Los archivos crudos no se inspeccionaron más allá del sha256 y de la corrida.
7. **`SIE-el-salvador`.** Solo se examinaron `7cbca83` y las cabezas de los PR #116 y #117.
8. **Decisiones como dadas.** Se revisó si el código y los registros cumplen lo decidido y quién lo decidió. No se revisó si conviene, por ejemplo, el criterio de alcance de ADR-012.

---

### Pendientes consolidados

| # | Pendiente | Fuente | Naturaleza |
|---|---|---|---|
| 1 | Depositar en `doc/auditorias/` la revisión anterior, con su nota de remediación, el documento que define A8 y su fila en el índice; o declarar en el registro dónde están. Decidir cómo se relaciona esta revisión con aquella. Si las dos llevan el mismo nombre de archivo, distinguirlas al depositar | I1 | Decisión de Harold |
| 2 | Tag de la remediación: los PR #11 y #12 no tienen tag. ¿Un `v0.1.1-fase0` sobre `26f7c25` (CI #41 en verde), como `v0.8.1-fase5`, o se dejan para el cierre de la Fase 1? | I1; batería 3 | Decisión de Harold |
| 3 | «tag propuesto» en `README.md` y `CLAUDE.md`; ítem E del checklist; nota en ADR-011 sobre ADR-008; párrafo «Regla de este índice»; marca o remisión a ADR-011 para los ADR históricos en el índice | M1 | Registro |
| 4 | «58 YAML» → 57 en el checklist; «66 de sus 189» en ADR-009, con nota fechada | M2 | Registro |
| 5 | `condiciones_uso` de los 20 YAML frente a ADR-008: actualizar o dejar una nota que diga cuál manda | M3 | Decisión de Harold |
| 6 | Adoptar, o reabrir, el detalle de B1 que mantiene `CONJUNTO=`/`SALIDA=` | M4 | Decisión de Harold |
| 7 | Comentarios de `ci.yml` (BLAS), de `bootstrap_renv.R` y de `importar_registro_lib.R` y manual 7.3; nombre del paquete y del `.Rproj` (o una nota que diga que cambian en la Fase 1) | M5 | Cosmético |
| 8 | Si se fusiona el PR #117 de `SIE-el-salvador`, importar los 3 vintages (`BCR.IVAE.VIGENTE`, `BCR.REMESAS_FAMILIARES_MENSUAL` y `BCR.BALANZA_COMERCIAL`, `v2026-11`) según el manual 7.3. Desde ese momento la L3 vigente cambia y la referencia de la tabla de la evidencia deja de ser la de `make master` sin `CONJUNTO` | registro; senda, Fase 1 | Para la Fase 1 |
| — | *Para la Fase 1:* la referencia de L3 ya está probada en Linux y en Windows («sha256 sin CR»). Conviene que la huella que siga la Fase 1 se defina sobre esa columna y sobre el conjunto `bloque_d.csv`, no sobre «la L3 vigente», que cambia con cada importación | límite 5; pendiente 8 | Recomendación |
| — | *Abiertos por diseño, no tocar:* limpieza de la etapa de escenario en `conjunto_lib.R` (Fase 1); captura en `SIE-el-salvador` mientras no cierre su Fase 7; reproducción por terceros sin L0 (Fase 3, SV0-06) | registro de cierre | Declarados |

**Fila sugerida para `doc/auditorias/README.md`** (la deposita Harold):

`| auditoria_independiente_fase0_SIE-sv.md | 2026-12-08 | 26f7c25 (cierre de Fase 0 de SIE-sv y remediación PR #10–#12; tag v0.1.0-fase0 en 2aa3327) | I1, M1–M5 | — |`

---

### Veredicto

**¿Está genuinamente cerrada la Fase 0 de SIE-sv, y bien certificado el cierre? En el fondo, sí, y con más prueba que la que tenía el registro. En la certificación, falta un documento.**

La fase hizo lo que la senda pedía:
- sacó el código de pronósticos sin dejar dependencias ni objetivos colgando;
- trasladó la historia sin editarla (90/90 blobs);
- recortó el registro con conteos exactos;
- dejó un CI en verde en cada commit de `main` desde el PR #1.

Esta revisión rehízo en Linux, desde la L0 privada, la comparación del bloque D. Los 19 CSV salen con el sha256 sin CR de la evidencia, y `SIE-el-salvador` da los mismos bytes. La reserva más fuerte del propio registro («que la L3 sale igual en Linux no está probado») queda resuelta.

**I1** no toca los datos ni el código: toca la cadena de certificación. Una revisión anterior produjo cambios de estado (adopciones, cierre de ADR-008 y el tag), y el repositorio la cita 28 veces sin contenerla. Mientras no se deposite o se declare dónde está, «Fase 0 cerrada, revisada y tageada» se apoya en un documento que un tercero no puede leer. Los cinco menores son registro y no cambian ningún resultado.

---

### Nota de remediación (2026-12-08)

Agregada por quien remedió; el informe de arriba se conserva sin editar. Se deposita como
`revision_independiente_fase0_SIE-sv.md`, no con el nombre de la fila sugerida, porque
`auditoria_independiente_fase0_SIE-sv.md` es la revisión anterior (decisión de Harold, 2026-12-08).

| Hallazgo | Resolución | Commit |
|---|---|---|
| I1 | Depósito de la revisión anterior con su nota de remediación, del prompt que define A1–A8 (con el bloque A marcado) y de sus filas en `doc/auditorias/README.md`; sección de la remediación en el índice de ADR. Esta revisión se deposita con su propio nombre y su fila | `0f7e530` (PR #13) y este depósito |
| M1 | «tag propuesto» quitado de `README.md` y `CLAUDE.md` e ítem E2 marcado (PR #13); nota en ADR-011 sobre ADR-008; nota bajo «Regla de este índice» que remite a `tests/test-adr-indice.R` y a la tabla «Herencia» de ADR-011 | `0f7e530` (PR #13) y `b6585cb` |
| M2 | Notas fechadas: 57 YAML en el checklist, B1; las cifras de `renv.lock` en ADR-009 (66 = sin `Imports`; 27 y 26 incompletos) | `b6585cb` |
| M3 | `condiciones_uso` de las 18 fichas del BCR con el texto vigente de ADR-008 (enmienda 2026-10-14), con nota en `catalogos/README.md`; `make audit`: 19 resueltas, 1 «No verificado» (UT) | `b6585cb` |
| M4 | Harold adopta el detalle de B1 (`CONJUNTO=`/`SALIDA=`): nota en el checklist y sección en `decisiones_sv_fase0.md` | `b6585cb` |
| M5 | Nota en el comentario de BLAS de `ci.yml`; cabecera de `bootstrap_renv.R`; `importar_registro_lib.R` y manual 7.3 nombran también las 45 de `doc/pendientes_fuentes.md`; ítem de Fase 1 en el checklist para `Package:`, `.Rproj` y la cabecera de `make audit` | `b6585cb` |

Pendientes 2 y 8 de la revisión: Harold decidió un solo `v0.1.1-fase0` sobre el merge que cierre la remediación de las
dos revisiones; la importación del PR #117 de `SIE-el-salvador` queda para la Fase 1, como la revisión la clasifica.

**Desvíos y límites.** Igual que en la remediación anterior, la ejecutó el agente en una sesión de Claude Science y, a
pedido de Harold, hizo los commits y los merges. La batería en Windows corrió en un entorno aislado: 548 PASS / 0 FAIL /
4 SKIP / 1 ERROR (el ERROR, de `tests/test-sincronizacion-l0.R`, es del entorno y aparece igual sin estos cambios).
No se volvió a correr `make master` con L0: ningún cambio toca código de transformación ni `data/`.
