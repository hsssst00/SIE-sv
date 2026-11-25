## Auditoría independiente — cierre de la Fase 0 de SIE-sv (separación)

**Repositorio auditado:** `github.com/hsssst00/SIE-sv` (clon fresco de `origin/main`, no tarball ni árbol de trabajo). Para comparar: clon fresco de `github.com/hsssst00/SIE-el-salvador`.
**HEAD real de `main`:** `f7bd698` — *"Merge pull request #9 from hsssst00/docs/cierre-sv-fase0"* (2026-11-22 20:39:51 -0600). 556 commits en total: 536 heredados y 20 propios.
**Commit auditado:** `f7bd698`. Contiene «## Cierre de Fase 0 de SIE-sv (2026-11-22)» en `doc/adr/README.md`, línea 45.
**Rango:** toda la historia propia, `7cbca83..f7bd698`: 20 commits (9 merges de los PR #1 a #9, 11 no-merge), 366 archivos (216 borrados, 89 renombrados, 46 modificados, 15 agregados), +2 865 / −24 204 líneas. `7cbca83` es el mismo objeto en los dos repositorios.
**Tags:** ninguno en SIE-sv (`git ls-remote --tags`: 0). **`v0.1.0-fase0` no existe todavía**: el registro lo deja propuesto y a cargo de Harold (ítem E2 del checklist).
**Encargada por:** Harold, 2026-11-22 (ítem E2 de `doc/checklist_sv_fase0.md`).
**Ejecutada por:** Claude, modelo configurado `claude-opus-5-5` (Claude Opus 5.5), en una sesión separada de las que produjeron la fase. Ningún commit del rango lleva trailer de modelo: los 11 no-merge son de `Harold <harold@proyecto-pib-sv.local>`, y los documentos dicen «el agente» sin nombrarlo. La historia heredada sí nombra a Claude Opus 5.5 como coautor en 28 commits. No se puede afirmar independencia de modelo: **la independencia de esta revisión es de sesión y de método.**

**Método.** El de la serie (sección siguiente), tomado de `doc/historico/auditorias/auditoria_independiente_fase6_SIE-el-salvador.md` del propio clon. Se instaló R 4.6.1 en Ubuntu 24.04.5, con BLAS/LAPACK de referencia 3.12.0 y las dependencias de sistema del CI (`libgit2-dev`, `libnode-dev`). `renv::restore()` instaló los 125 paquetes de `renv.lock` desde los binarios de Posit Package Manager, como `setup-renv` del CI; `renv::status()` quedó sin problemas. Locale `C.UTF-8` (ver M8). Sobre `f7bd698` se corrieron la batería `testthat`, `make validate`, `make audit` y `scripts/check_l0_integrity.R`. Todo lo recalculable se recalculó en Python sobre el contenido commiteado. El estado de CI se leyó en las páginas públicas de GitHub: la API de GitHub respondió 403 en esta sesión. Con acceso de lectura a `hsssst00/SIE-sv-L0` se materializó la L0 y se corrió `make master` en SIE-sv y, con el conjunto declarado, en `SIE-el-salvador@7cbca83`. Los controles se corrieron en copias descartables; los clones auditados quedaron sin cambios. Los archivos crudos no salieron del espacio de trabajo (ADR-008); este informe solo cita conteos y sha256 que ya están en el repositorio. Nada sale del chat ni de la memoria del proyecto.

---

### Metodología heredada de las revisiones anteriores

Se aplica el protocolo asentado en las revisiones de `SIE-el-salvador` (Fases 0 a 6), hoy en `doc/historico/auditorias/`:

1. **Fuente única de verdad:** clon fresco de `origin/main`. Nunca resúmenes de sesión, mensajes de commit ni autorreportes.
2. **Nada se rellena desde el chat.** Lo que solo se explicaría por contexto de conversación es hallazgo.
3. **Lectura del contenido, no del diff** (`git show <rev>:<ruta>`).
4. **Recálculo independiente** de toda cifra recalculable.
5. **Ejecución de los controles del propio proyecto.**
6. **Severidad en tres niveles** (`C#`, `I#`, `M#`), con los criterios y precedentes de las revisiones de las Fases 4 a 6.
7. **Estructura fija del informe.** La nota de remediación la agrega quien remedia.
8. **Sin autoridad decisoria.** Las decisiones son de Harold (regla 4 de `CLAUDE.md`).

**Batería de verificaciones recurrentes** y resultado en este cierre:

| # | Verificación | Origen | Resultado ahora |
|---|---|---|---|
| 1 | Estado de fase propagado a `CLAUDE.md` y `README.md` | F0 C2, F1v C1, F2 C1 | Limpio en el estado. Los dos nombran el tag como si existiera (M7) |
| 2 | Celda del índice de ADR = línea `**Estado:**` | F0 C3, F1v C1 | Limpio: 12/12; el guard pasa; `make audit` da 12/12 OK |
| 3 | El tag apunta al commit de cierre | F0 C2 | Tag pendiente; ver pendiente 1 |
| 4 | CI en verde sobre el commit certificado | F0 C2; límite 3 de F2 | Limpio: #32 sobre `f7bd698`, #29 sobre `af35530` (el que cita el registro) y #24 sobre `405b1a4` (el que cita el checklist D) |
| 5 | `CITATION.cff` al día | F0 M4, F2 M1, F4 M1 | Limpio (0.1.0, 2026-11-22) |
| 6 | Dependencias usadas = declaradas | F2 M1, F3 I3, F4 M2/M6 | **Reincide, leve (M5):** `yaml` queda en `Imports` sin ningún uso desde B1 |
| 7 | Conteos transcritos a mano | F3 M5, F4 M2, F5 M2 | Limpio: todos los conteos que pide el encargo dan igual. Una precisión en los 90 documentos (M6) |
| 8 | Nombres o comentarios que prometen otra cosa | F2 M2, F4 M3, F5 M2, F6 M5 | **Reincide (M2, M3, M4)** |
| 9 | Evidencia que un tercero no puede re-derivar | F1 I3, F2 I2, F5 I3 | Mejoró: esta revisión rehízo el bloque D en otra plataforma. La L0 sigue privada (límite 2) |
| 10 | Independencia de quien decide y de quien revisa | F2 I2, F4 M5, F5 I2, F6 I2 | **Reincide: I1** |
| 11 | Fallo silencioso en transformación o validación | F3 C1 | Limpio. En locale POSIX la L3 se detiene de forma visible, pero con un diagnóstico equivocado (M8) |
| 12 | Cifras de la certificación recalculadas | todas | Limpio en todo lo recalculable |
| 13 | Reglas antes que resultados | F4 I1, F5 I1, F6 I1 | Limpio: el criterio está en `aa8089f`, ancestro del commit de la corrida (`38521e0`). Las tres lecturas del registro describen el procedimiento A, que la evidencia presenta como elegido para la corrida |
| 14 | Reproducibilidad entre entornos | F5 I4 | **Mejoró:** 19/19 «sha256 sin CR» iguales en Linux. Aparece una dependencia del locale (M8) |
| 15 | Fechas verificables | F5, F6 M1 | **M1** |
| 16 | Lo que decide un ADR cerrado se cumple o se enmienda | F6 I3 | Leve: ADR-007 sin nota de la excepción B2 (M2); ADR-011 dice que los históricos no se editan y el PR #5 editó dos (M6) |

---

### Resumen para orientarse

**En el fondo, el criterio de cierre de la Fase 0 se cumple, y esta revisión lo reprodujo en otra plataforma.** SIE-sv no tiene código de pronósticos: `src/` quedó en `adquisicion/`, `transformacion/` y `validacion/`, el `Makefile` pasó de 28 a 14 objetivos y el CI no corre nada de modelos. La copia es fiel por construcción: `7cbca83` es el mismo commit, con el mismo árbol, en los dos repositorios. Los 90 documentos heredados son, blob a blob, los de `7cbca83`, y ningún PR posterior al #5 los tocó. Todos los conteos de B2, de ADR-012 y de `renv.lock` dan igual.

**Ejecución en una máquina Linux:**
- Batería: **565 PASS / 0 FAIL / 0 SKIP / 0 ERROR / 0 WARN** en 199 bloques `test_that` de 20 archivos. `tests/test-sincronizacion-l0.R` corrió fuera de CI.
- `make validate`, `scripts/check_l0_integrity.R` (79 vintages) y `make audit`: salida 0.
- `make materializar-l0` desde `SIE-sv-L0@23a5ca3`: 79 copiados, 79 PASS. `make master` sin `CONJUNTO`: salida 0, 19 CSV.
- **19/19 «sha256 sin CR» iguales a la tabla de la evidencia.** Los sha256 de bytes difieren, como la evidencia anticipa: Linux escribe LF.
- `SIE-el-salvador@7cbca83` con los mismos 36 *vintages*: salida 0, y sus 19 CSV son **byte a byte iguales** a los de SIE-sv en la misma máquina.

**No hay hallazgos críticos.** Hay un IMPORTANTE:

- **I1:** el criterio de cierre vive en `doc/senda_sie_sv.md`, rotulado *«Propuesta del agente […]. Se puede reabrir»*, y figura entre los «Detalles fijados por el agente». Ningún documento registra que Harold lo adoptara. Además, la delegación de la Fase 0 se usó en los PR #1 a #3 antes de quedar escrita en `CLAUDE.md` (PR #5), y seis de los ocho detalles rotulados son de la apertura, fuera de los «bloques B y C» que nombra. Las fichas F8-01..F8-09, base declarada de las SV0, no están en ningún repositorio. Ninguna decisión parece mal tomada; el problema es quién firma el criterio.

**Nada pide volver a correr el pipeline.** I1 se resuelve con una nota fechada de Harold, **antes de crear el tag**. Hay ocho MENORES. Uno es nuevo y conviene atenderlo antes de la prueba externa de la Fase 4: con locale POSIX, la batería falla y `make master` se detiene en la deflactación de remesas con un mensaje que culpa al catálogo (M8).

---

### Hallazgos — CRÍTICO

Ninguno.

---

### Hallazgos — IMPORTANTE

#### I1. El criterio de cierre sigue rotulado «propuesta del agente; se puede reabrir», y la delegación se usó antes de registrarse y fuera de su alcance escrito

La regla 4 de `CLAUDE.md` viene de la remediación de I2 de Fase 6 y ya estaba en `aa8089f`, el primer commit propio. Dice que una delegación *«se registra aquí antes de usarse y nombra por código las fichas que cubre»*. Dice también que *«nunca cubre las lecturas de un criterio de cierre […] ni las fichas que Harold no haya visto redactadas»*.

**Lo que prueba el repositorio:**

1. **El criterio es un texto del agente que se puede reabrir.** `doc/senda_sie_sv.md` tiene un solo commit, `aa8089f`. Su encabezado dice: *«Propuesta del agente sobre las decisiones de Harold del 2026-11-22 (ADR-011). **Se puede reabrir.**»*. `decisiones_sv_fase0.md` pone *«Fases de la senda (`doc/senda_sie_sv.md`): propuesta del agente»* bajo el título *«Detalles fijados por el agente (2026-11-22; delegada al agente; se puede reabrir)»*. ADR-011, de Harold, dice que SIE-sv empieza *«con su propia senda»* y la cita, pero no fija su contenido. Ningún documento registra que Harold adoptara el texto de la senda ni su criterio. El registro de cierre atribuye a Harold las tres lecturas, pero no el criterio que esas lecturas interpretan.
2. **Se usó antes de registrarse.** La delegación de la Fase 0 entra a `CLAUDE.md` en `723a443` (PR #5, 2026-11-22 12:11). Antes ya había detalles rotulados como delegados:

   | Commit | PR | Rótulo |
   |---|---|---|
   | `aa8089f` (2026-11-21 22:53) | #1 | Sección «Detalles fijados por el agente (…; delegada al agente; se puede reabrir)» |
   | `d2add61` (10:35) | #2 | B1 del checklist: «Detalle delegado al agente; se puede reabrir» |
   | `69912f9` (11:19) | #3 | El mismo rótulo |
   | `723a443` (12:11) | #5 | Primera vez que `CLAUDE.md` registra la delegación |

3. **No nombra fichas, y lo rotulado cae fuera de lo que nombra.** El texto dice *«bloques B y C de `doc/checklist_sv_fase0.md`»*. La sección «Detalles fijados por el agente» tiene ocho puntos:
   - seis son de la apertura (bloque A): nombre del repositorio y del paquete, momento de la copia, copia sin tags, visibilidad, fases de la senda y `libnode-dev` en el CI;
   - uno es de C2: predecesoras en `02_metodologias`, recorte de `series_afectadas` en seis rupturas y nombre del almacén. C2 es un bloque aparte del checklist, y el texto de la delegación no cambió al agregarlo (PR #7);
   - uno solo es de C: la regla de importación.

   El registro de cierre dice que esa sección guarda *«los detalles de ejecución de los bloques B y C»*. No es así. Tres de los puntos llevan además «(Harold…)» dentro de un título que los atribuye al agente.
4. **La base de las SV0 no está escrita.** `decisiones_sv_fase0.md` dice que las SV0 se decidieron *«en el chat sobre las fichas F8-01..F8-09 de `SIE-el-salvador`»*. Esas fichas no existen en `SIE-el-salvador@7cbca83`, en ninguna de sus 11 ramas remotas ni en el PR #116, abierto. La tabla de SV0 da la decisión, sin las opciones. Qué vio Harold antes de decidir solo se explica con el chat.

**Lo que se cumple:**
- ADR-011 y ADR-012 llevan «Decide: Harold». El borrado de B2, la regla de transición y el procedimiento A del bloque D también están atribuidos a él.
- Las tres lecturas del criterio están atribuidas a Harold, no al agente. Es el remedio que pidieron I2 de Fase 5 y de Fase 6.
- La delegación terminó con el cierre, y así lo dicen `CLAUDE.md` y el registro.
- El criterio es verificable, y esta revisión lo reprodujo.

Ninguna de estas decisiones parece mal tomada. El problema es quién las firma. Es la misma familia que I2 de Fase 5 y de Fase 6: un cierre cuyo criterio «se puede reabrir» no es todavía el cierre que la senda pide declarar. Y la regla que se incumplió, registrar antes de usar, existía justamente por I2 de Fase 6.

*Remediación posible:*
1. Antes del tag, una nota fechada de Harold que **adopte** la senda v0.1 (al menos el criterio de la Fase 0), con los cambios que quiera, y los detalles de A y C2, o que reabra los que quiera.
2. En la misma nota o en el registro, corregir la frase sobre la sección «Detalles fijados por el agente».
3. Versionar las fichas F8-01..F8-09, o dejar escrito que no existen por escrito y que las SV0 son el único registro.
4. Para la próxima delegación: registrarla antes de usarla y nombrar los bloques o fichas que cubre, incluido cualquier bloque nuevo.

---

### Hallazgos — MENOR

**M1. Tres textos fechan el 2026-11-22 hechos que git ubica el 2026-11-21 (hora -0600).**
- `aa8089f` (2026-11-21 22:53:27 -0600) introduce ADR-011 con *«Fecha: 2026-11-22»* y el registro de *«Decisiones de Harold del 2026-11-22»*.
- `d172a53` (2026-11-21 22:59:58 -0600) escribe en `ci.yml` que la primera corrida falló *«(2026-11-22)»*. Esa corrida (#1, sobre `7cbca83`) es anterior al commit.
- ADR-011 y la cabecera de `doc/historico/cierres_SIE-el-salvador.md` dicen *«`7cbca83` (2026-11-22)»*. El commit es del 2026-11-21 21:59:43 -0600.

En UTC los tres caen el 22: todo es consistente con fechas escritas en UTC. El contenido no se afecta. Pero la convención de la serie, desde la remediación de Fase 5, es que *la fecha verificable es la del commit*. Basta una nota fechada en ADR-011 y en el registro de decisiones.

**M2. El índice de ADR y dos ADR vigentes no siguieron a la separación.**
- «Estado general» dice *«nueve de diez ADR cerrados»*. Hay doce, y once cerrados. Más abajo dice *«Los diez siguen con el mismo estado»*.
- El mismo párrafo narra los tramos de FMI, FRED, Banco Mundial, BID, CBO, ISSS, MH, SECMCA y CEPAL. Todas esas fuentes salieron de SIE-sv (B2 y ADR-012). El párrafo siguiente habla de clientes de API externa en ADR-009, *«antes del primer script […] que consuma una API»*: desde ADR-012, SIE-sv no consume APIs.
- El encabezado enumera D1 a D10 y cita «senda metodológica §2» sin decir que es la heredada. No menciona ADR-011 ni ADR-012.
- ADR-008 dice de sí mismo que *«sigue "Parcial" solo por la condición sobre obras derivadas»* de CEPAL. CEPAL salió con ADR-012. El registro lo llama *«estado heredado»*, que es cierto. Si ADR-008 puede cerrarse para SIE-sv es decisión de Harold.
- La nota de ADR-008 del 2026-10-23 dice que el `README.md` lleva el aviso de no-aval de FRED. El `README.md` nuevo no lo lleva, con razón, y el ADR no tiene nota.
- ADR-007 (Cerrado, vigente) no tiene nota de la excepción B2. Esa excepción está en ADR-011, que dice: *«Es una excepción explícita a la inmutabilidad del registro de L0 de ADR-007»*. El índice dice que un ADR *«se enmienda, no se reescribe, cuando una decisión posterior lo afecta»*. ADR-009 sí lleva su nota de SIE-sv.

**M3. Otros textos y nombres vigentes siguen describiendo `SIE-el-salvador`.**
- `CLAUDE.md` conserva «Consideraciones sobre fuentes de datos», entera sobre el Ministerio de Hacienda, que salió en ADR-012.
- `catalogos/README.md`:
  - sección `04`: dice que la recorre también `l3_escenarios.R`;
  - sección `05`: *«Una fila por serie que entra a la matriz de modelado (Fase 4+)»*, identificador *«que usará el motor de evaluación»*;
  - la nota de B2 declara histórica *«la nota siguiente»*, pero hay dos, y la segunda dice *«Hoy es una: `FMI.PIB_SLV_VAR.PCT.NSA.A`»*.
- `catalogos/datapackage.json`: título *«Catálogos del Sistema de Información Estadística — PIB El Salvador»*; la descripción cita `07`, que salió.
- `DESCRIPTION` sigue como `Package: SIEElSalvador`, el proyecto como `SIE-el-salvador.Rproj`, y `make audit` se titula *«FACTSHEET SIE El Salvador»*.
- La cabecera del `Makefile` dice que *«muchos objetivos aún no tienen script real detrás»*. Los 14 lo tienen.
- `scripts/bootstrap_renv.R` habla de *«estos 16 paquetes»*. La lista tiene 14.
- Las 18 fichas del BCR dicen en `condiciones_uso` *«En gestión […] fecha de corte 2026-10-12»*; ADR-008 dice que el corte venció sin pronunciamiento. La de UT dice *«No verificado — pendiente relevamiento»*; ADR-008 la resolvió el 2026-09-16. Es heredado; `make audit` lo cuenta (18 «En gestión», 1 «No verificado»).

Es la familia de M5 de Fase 6 y de M2 de Fase 2.

**M4. Referencias colgantes en código, pruebas y documentos vigentes.** El registro dice que buscar `pronostic|forecast|bvar|arimax` da un solo comentario. Es cierto para esos cuatro términos. Buscar los archivos borrados da más:
- **Pruebas y código:**
  - `tests/test-integridad-referencial.R:21` cita `tests/test-catalogo-modelos.R`;
  - `scripts/bootstrap_renv.R:44` justifica `yaml` con `motor_backtesting.R` y `test-catalogo-modelos.R` (ver M5).
- **Catálogos:**
  - `catalogos/README.md`, líneas 75, 98 y 107: `l3_escenarios.R` y `extraer_escenarios.R`;
  - la ficha `BCR.IPP` dice *«ver BCR.IPRI.BASE_1990»*; `BCR.IPI.VIGENTE`, `ONEC.IPC.BASE_2009` y `BCR.SPNF_VIGENTE` nombran predecesoras que salieron. Están listadas en `doc/pendientes_fuentes.md`, que las fichas no citan.
- **Documentos que quedaron en su lugar:**
  - `doc/calendario_divulgacion_bcr.md:93`: `catalogos/01_publicaciones/BCR.SPNF_SERIE_1994_2025.yaml`;
  - ADR-007, líneas 56, 180 y 448: `FMI.QNEA.yaml`, `FRED.INDICADORES_MENSUALES_EEUU.yaml`, `eval_lib.R` y `tests/test-evaluacion.R`;
  - ADR-008, líneas 143 y 373: `CEPAL.CEPALSTAT.yaml` y `src/adquisicion/fred.R`;
  - ADR-009, líneas 246, 259, 262, 277 y 303: `src/analisis/`, `src/evaluacion/`, `catalogos/06_modelos` y `eval_lib.R`;
  - ADR-010, líneas 143, 154 y 164: `src/analisis/estacionariedad.R`, `estacionariedad_reglas.R`, `hegy.R` y `hegy_reglas.R`. ADR-011 declara ADR-010 vigente.

Casi todas las menciones de los ADR están dentro de notas fechadas, y es razonable no reescribirlas. Lo que falta es una línea en cada ADR vigente que diga que ese código salió con la Fase 0, como ya hace ADR-009. Las bitácoras y el backlog quedan fuera de este conteo: el checklist C los exceptúa por ser registros fechados.

**M5. `yaml` queda en `Imports` sin ningún uso.** En `7cbca83`, sus únicos usuarios eran código de pronósticos: `motor_backtesting.R`, `correr_fase6.R`, `tablas_informe_fase6.R` y `test-catalogo-modelos.R`. B1 los borró y dejó `yaml` en `DESCRIPTION` y en `bootstrap_renv.R`, justificado por esos archivos. Fuera de esas dos declaraciones, la única aparición en `src/`, `scripts/` y `tests/` es un comentario de `tests/test-integridad-referencial.R`. `duckdb` y `xml2` tampoco se usan, pero eso es heredado: ya no se usaban en `7cbca83`. El comentario de `xml2` en `bootstrap_renv.R` dice que lo usa `verificar_fuente_celda.R`, y no es así. Los 14 `Imports` coinciden con la lista de `bootstrap_renv.R` y están en `renv.lock`. Qué hacer con `yaml` es decisión de Harold (regla de ADR-009).

**M6. Historia heredada: tres precisiones.**
- **«El README y el CLAUDE.md viejos se guardan completos».** `doc/historico/README_SIE-el-salvador.md` y `CLAUDE_SIE-el-salvador.md` son los de `aa8089f` (PR #1), no los de `7cbca83`. El de `CLAUDE.md` conserva todo y agrega un aviso. El del `README.md` perdió su título original (*«Sistema de Información Estadística y modelos de proyección del PIB trimestral de El Salvador»*), reemplazado por el de SIE-sv. Los dos avisos dicen *«Fase 0 de SIE-sv abierta»* y que el archivo *«se reescribe en la Fase 0»*: ya no es cierto, en un archivo que no se edita.
- **«Los ADR históricos no se editan»** (ADR-011, PR #1). El PR #5 reescribió rutas en ADR-002, que ADR-011 declara histórico (tres líneas), y en ADR-004 (una línea), sin nota fechada. El checklist C declara el cambio de rutas en los ADR, pero no la excepción a ADR-011.
- **«90 documentos […] como renombres al 100 %».** Los 90 blobs son idénticos a los de `7cbca83`. Git registra 89 renombres al 100 % y una copia: `doc/historico/auditorias/README.md`, cuyo original se reescribió en su lugar para SIE-sv.

**M7. Propagación: tres textos dicen más que el registro.**
- `README.md` y `CLAUDE.md` dicen *«Fase 0 de SIE-sv cerrada el 2026-11-22 (separación; tag `v0.1.0-fase0`)»*. El tag no existe; el registro y el checklist lo dejan propuesto. En Fase 6, la propagación limpia decía «tag propuesto».
- `README.md` llama al manual *«un borrador heredado de la Fase 7 de `SIE-el-salvador`»*. El manual se presenta como *«borrador de la Fase 0 de SIE-sv»*, reescrito.
- El checklist C dice *«reglas 1–9 intactas, más la excepción B2 en la regla 1 y la delegación vigente en la regla 4»*. La regla 3 también cambió: de `L1`–`L4` a `L1`–`L3`. El cambio es coherente, pero no está declarado. La regla 7 solo cambió la ruta de la senda.

**M8. La batería y la L3 dependen de un locale UTF-8 que nadie declara.** `es_unidad_indice()` usa la expresión `"^[[:space:]]*[íi]ndice"`. Con locale POSIX, R la rechaza como inválida. Lo medido aquí:
- `testthat::test_dir("tests")` en POSIX: 9 FAIL y 3 ERROR en los primeros 12 archivos, y `testthat` se detiene por el tope de fallos.
- `make master` en POSIX (con el conjunto del bloque D, en una salida aparte): se detiene tras escribir 6 CSV, con *«FALLO VISIBLE [BCR.REMESAS.REAL.NSA.M]: el segundo insumo de deflactar_serie() debe ser el indice de precios, y su `unit_measure` […] es 'índice de precios'»*. El mensaje culpa al orden del catálogo, que está bien.
- Con `C.UTF-8`, todo pasa.

El fallo es visible, como piden las reglas 6 y 7. Pero el diagnóstico apunta al lugar equivocado. Ni el `README.md`, ni el manual, ni el CI declaran el locale. Los *runners* de GitHub traen UTF-8, y Windows en español también, por eso no había aparecido. Es heredado: la función es la misma en `7cbca83`. Importa para SIE-sv porque la Fase 4 pide que *un usuario externo, en una máquina limpia*, reconstruya las series (SV0-09).

---

### Verificaciones que resultaron limpias (con las cifras)

| Verificación | Resultado |
|---|---|
| Commit auditado | `origin/main` = `f7bd698`. Contiene «## Cierre de Fase 0 de SIE-sv (2026-11-22)» (`doc/adr/README.md:45`) |
| Fidelidad de la copia | `7cbca83ebd17…` es el mismo commit en los dos repositorios: árbol `023787bcba76…`, 536 commits y la misma raíz `160e4a0d9d49…`. `main` de `SIE-el-salvador` sigue en `7cbca83`: nada entró allí después de la copia. Sin tags en SIE-sv |
| Sin código de pronósticos | `src/` tiene 3 directorios: `adquisicion` (13 `.R`), `transformacion` (18) y `validacion` (8). B1 borró 139 archivos: `src/analisis`, `src/analisis_posterior`, `src/evaluacion`, `src/modelos`, `src/proyeccion` y `src/reportes`, 34 pruebas, 5 scripts, 58 YAML de `06_modelos` y `07_experimentos.csv`. B2 borró 30: 22 fichas, `fred.R`, `fmi.R`, `bm.R`, `cbo.R`, los tres de escenarios y su prueba. `Makefile`: de 28 a 14 objetivos, iguales a los que lista `CLAUDE.md`. CI: dos trabajos, sin el paso del motor sintético. Ningún archivo vigente tiene en el nombre modelo, evaluación, proyección, escenario, pronóstico, *backtest* ni BVAR. En el contenido, lo de «escenario» que queda es la lógica de `conjunto_lib.R` que el registro declara |
| `DESCRIPTION`, `bootstrap_renv.R` y `renv.lock` | 14 `Imports`, iguales a los 14 de `bootstrap_renv.R`, y 0 `Suggests` (antes `MCS` y `scoringRules`). Salieron los 13 paquetes de modelos: `BVAR`, `MCS`, `fable`, `fabletools`, `glmnet`, `lightgbm`, `midasr`, `ranger`, `scoringRules`, `tsDyn`, `tsibble`, `urca` y `vars`. B2 sacó `httr2` y `tempdisagg` de `DESCRIPTION`. `renv.lock`: 189 → 176 (B1) → 175 (B2, `tempdisagg`) → **125** (PR #4: 50 bajas, 0 altas, 0 cambios de versión y 26 registros completados) |
| Conteos de B2 (`d2add61` → `69912f9`) | Manifiesto 97 → 79 y `08` 97 → 79 (18 filas: FRED 7, FMI 8, BM 2, CBO 1). Fichas: 22 (FRED 7, FMI 9, BM 5, CBO 1). `03`: 117 → 106 (11). `05`: 30 → 19 (11: diez `escenario` y una `referencia`). `04`: 20 → 11 (9). `00`: 12 → 8 (FMI, FRED, BM y CBO). Solo bajas, sin filas modificadas |
| Conteos de ADR-012 (`b8bbcbf` → `405b1a4`) | Fichas 65 → **20** (45 bajas: BCR 23, MH 7, ISSS 5, SECMCA 5, ONEC 2, BID 2, CEPAL 1). `doc/pendientes_fuentes.md` lista exactamente esas 45, y ninguna tenía fila en el manifiesto. `02`: 15 → 13 (las 2 de deuda). `09`: 14 → 11 (R007, R012 y R014), y en R006, R008, R009, R010, R011 y R013 solo cambió `series_afectadas`. `00`: 8 → 3 (salen BID, CEPAL, ISSS, MH y SECMCA). Almacén: 79 archivos, 79/79 sha256 iguales al manifiesto, sin sobrantes |
| Coherencia del registro | Manifiesto y `08`: 79 y 79, los mismos `vintage_id`, con `archivo`, `sha256`, `sha256_norm` y `publicacion_id` iguales. Todo `publicacion_id` de manifiesto, `08` y `03` resuelve contra las 20 fichas, y los 20 nombres de archivo son su `publicacion_id`. 20/20 publicaciones con *vintage*; 12 con series y 8 sin series, las mismas del anexo E del manual. `03`: 106 filas (103 con `metodologia_id`, 3 vacías). `05`: 19 filas, 23 tokens de insumo que resuelven. `09`: 14 tokens que resuelven. Las cadenas `predecesor_id`/`sucesor_id` de `02` resuelven. Las 79 líneas de manifiesto y de `08` son byte a byte líneas de `SIE-el-salvador`. `validate_catalogs.R`, `validar_integridad_catalogos.R` y `check_l0_integrity.R`: salida 0 |
| Evidencia del bloque D, por dentro | Los 36 *vintages* existen en `08` y son de 12 publicaciones. Once son el último *vintage* de su publicación. Los 25 de UT son `v2002-12` a `v2025-12` más `v2026-08`; `v2026-07` queda fuera porque `v2026-08` lo reemplaza en 2026. Los 19 archivos son las 18 series de `05` que escriben los scripts L3 (16 `predictor` y los dos PIB SA; `PIB.NSA.CONCAT.Q` es `intermediate` y no se escribe) más `PIB_SA_PROPIO_Q_outliers.csv` |
| Filas de la tabla contra el catálogo | Las 18 series van desde el `inicio` de `05` hasta el `periodo_referencia_max` de su *vintage*: el mes en las mensuales y el último trimestre completo en las trimestrales (p. ej., `BCR_EXPORT_FOB_NOM_NSA_M`: 1994-M01 a 2026-M09, 393; `PIB_SA_PROPIO_Q`: 1990-Q1 a 2026-Q2, 146). El `fin` de `05` va de 0 a 3 períodos atrás. Es así por diseño: según la nota F6-19 de `catalogos/README.md`, `fin` es el del *vintage* en que se registró la serie |
| Commits citados | `fccea38`, `6825482`, `a08ebf1`, `2d80137`, `b66df79`, `b8bbcbf`, `405b1a4` y `af35530` son los merges de los PR #1 a #8, como dice el registro. `7cbca83` es el merge del PR #115. `23a5ca3` es el HEAD del almacén (2026-11-22 13:08 -0600) |
| Código del pipeline frente a `7cbca83` | En `src/transformacion/` y `src/validacion/`, entre `7cbca83` y `405b1a4`: 5 archivos modificados, solo en comentarios, y 3 borrados (escenarios). `405b1a4..f7bd698` solo toca documentos y `CITATION.cff`. Filas de catálogo en común: `03` difiere en una `notas`, `04` en una `justificacion`, `05` en una `notas` y `08` en nada. `09` difiere en 6 `series_afectadas`, que el pipeline no lee |
| **Bloque D en Linux (SIE-sv)** | `make materializar-l0`: 79 copiados, 79 PASS. `make master` sin `CONJUNTO`: salida 0 en 87 s, 19 CSV, cada uno con las filas de la tabla. **19/19 «sha256 sin CR» iguales.** 0/19 sha256 de bytes iguales: cero CRLF en Linux, como la evidencia anticipa. `armar_conjunto.R` sobre esa L3: *«36 vintages de 12 publicaciones»*. Con CRLF, su sha256 es `31ff0e20efc0…`, el que cita la evidencia |
| **Bloque D en Linux (`SIE-el-salvador@7cbca83`)** | `renv::restore()` de sus 189 entradas. En su L0, solo los 36 archivos del conjunto, tomados del almacén de SIE-sv y verificados contra el sha256 de su propio manifiesto. `make master CONJUNTO=… SALIDA=…`: salida 0 en 150 s. La etapa de escenario se omite y nombra las 5 publicaciones de FRED y FMI que cita la evidencia. **19/19 CSV byte a byte iguales a los de SIE-sv** |
| Controles del proyecto | `testthat::test_dir("tests")` sobre `f7bd698` (Ubuntu 24.04.5, R 4.6.1, BLAS/LAPACK de referencia 3.12.0, `C.UTF-8`): **565 PASS / 0 FAIL / 0 SKIP / 0 ERROR / 0 WARN**, 199 bloques, 20 archivos, 14 s. `tests/test-sincronizacion-l0.R` corrió (3 bloques, 14 expectativas, con un almacén y su remoto falsos en `tempdir()`). `make validate`: salida 0. `make audit`: salida 0, ADR 12/12 OK, integridad N/N. Árbol limpio después |
| CI (páginas públicas) | 32 *runs*. Los #1 a #3 fallaron (`7cbca83`, `aa8089f` y el PR #1, antes de `libnode-dev`); del #4 en adelante, todos en verde. #32 (45101494842) sobre `f7bd698`, #30 sobre `56f9479`, #29 (45099077983) sobre `af35530` y #24 (45083384498) sobre `405b1a4`: verdes |
| Regla de transición | `planear_importacion()` deja pasar una fila si su `publicacion_id` tiene ficha en `catalogos/01_publicaciones/` y su `vintage_id` no está en SIE-sv. Falla visible si un `vintage_id` existe con otro sha256 o si el origen no cuadra entre manifiesto y `08`. `scripts/importar_registro_l0.R` exige el almacén de origen, y la sección 7.3 del manual describe lo mismo. Simulación en modo plan contra `SIE-el-salvador@7cbca83`: **0 filas nuevas y 18 ignoradas**, las de B2. Pruebas: 5 bloques, 14 expectativas |
| Índice de ADR | 12/12 celdas iguales a su línea `**Estado:**` |
| Pendientes del registro | Los seis están escritos en un documento vigente: `conjunto_lib.R` en el checklist B; transición en el manual 7.3, en ADR-012 §4 y en las decisiones; terceros en la senda (Fase 3) y en SV0-06; plataforma en la evidencia; ADR-008 en su línea `**Estado:**`; PR #116 en el registro. Ítems sin marcar en el checklist: 2, los dos declarados. `TODO`/`FIXME` vigentes: 0. PR abiertos en SIE-sv: 0 (las 9 ramas `refs/pull/*` no tienen `merge` y las 9 son ancestros de `main`). PR #116 de `SIE-el-salvador`: abierto (tiene `refs/pull/116/merge`); toca 4 documentos y nada de lo que verifica el cierre |
| Propagación | `CITATION.cff`: 0.1.0, 2026-11-22. El guard de `tests/test-adr-indice.R` pasa. `README.md` y `CLAUDE.md` declaran cerrada la Fase 0 y el fin de la delegación. El checklist E marca el registro y deja abiertos la revisión y el tag. Salvo M7 |
| Historia heredada | `doc/historico/` tiene 94 archivos: 90 con blob idéntico a una ruta de `7cbca83` y 4 nuevos (`README.md`, `README_SIE-el-salvador.md`, `CLAUDE_SIE-el-salvador.md` y `cierres_SIE-el-salvador.md`). Ningún commit posterior a `b66df79` toca `doc/historico/`. `cierres_SIE-el-salvador.md` reproduce literalmente las 13 secciones de `7cbca83` (8 cierres, 1 sprint y 4 remediaciones). El PR #5 solo cambió rutas en catálogos y código, sin tocar datos |

---

### Límites de esta revisión

1. **Windows no se reprodujo.** El «sha256» de bytes de la tabla (CRLF) solo vale en Windows. Aquí se comprobó el «sha256 sin CR» en Linux, y la igualdad byte a byte entre los dos repositorios en Linux.
2. **La L0 es privada.** Esta sesión tuvo lectura sobre `hsssst00/SIE-sv-L0` en `23a5ca3`. Un tercero sin ese acceso sigue sin poder rehacer el bloque D. No se leyó `hsssst00/SIE-el-salvador-L0`: los 36 archivos de la corrida de `SIE-el-salvador` salieron del almacén de SIE-sv, y su sha256 se comprobó contra el manifiesto de `SIE-el-salvador`.
3. **`SIE-el-salvador` solo se corrió en `make master` con el conjunto declarado.** No se corrió su batería ni su verificación sintética.
4. **GitHub.** La API respondió 403. Las páginas públicas dan la conclusión de cada *run*, pero no la de cada trabajo ni quién fusionó cada PR. La lista de PR no se pudo leer (robots), y la página del PR #116 quedó sin leer por límite de tasa. El estado de los PR se dedujo de `refs/pull/*/merge`.
5. **Lo que solo consta en el chat.** Las SV0, las tres lecturas, el borrado de B2, la regla de transición, el procedimiento A y la delegación constan en texto escrito dentro del mismo flujo. Todos los commits son de la identidad de Harold y ninguno tiene trailer de modelo. Esta revisión no puede saber quién escribió cada texto ni qué alcance les dio Harold.
6. **Decisiones como dadas.** Se revisó si el código y los registros hacen lo decidido y quién lo decidió. No se juzgó si el alcance de ADR-012 es el correcto, ni si alguna de las 45 fuentes pendientes tiene API.
7. **Locale.** Los resultados de arriba son con `C.UTF-8`. Con POSIX, ver M8.
8. **Documentos históricos.** De los 90 se comprobó la identidad de blob, no el contenido.

---

### Pendientes consolidados

| # | Pendiente | Fuente | Naturaleza |
|---|---|---|---|
| 1 | Tag `v0.1.0-fase0`: Harold decide si va sobre `f7bd698` (CI #32 en verde), con la remediación en un `v0.1.1-fase0`, o sobre el commit que ya contenga la nota de I1, como en Fase 5. En los dos casos, citando el *run* de CI del commit tageado | registro | Decisión de Harold |
| 2 | Nota fechada de Harold que adopte la senda v0.1 (al menos el criterio de la Fase 0), con los cambios que quiera, y los detalles de los bloques A y C2, o que reabra los que quiera. Corregir en el registro la frase sobre la sección «Detalles fijados por el agente» | I1 | Decisión de Harold; antes del tag |
| 3 | Fichas F8-01..F8-09: versionarlas, o dejar escrito que no existen por escrito | I1 | Decisión de Harold y registro |
| 4 | Para la próxima delegación: registrarla antes de usarla y nombrar los bloques o fichas, incluidos los que se agreguen | I1 | Recomendación |
| 5 | Nota sobre las fechas de `aa8089f`, `d172a53` y `7cbca83` en ADR-011 y en el registro de decisiones | M1 | Registro |
| 6 | «Estado general» y encabezado del índice de ADR. Si ADR-008 sigue «Parcial» en SIE-sv, ahora que su único tramo abierto es CEPAL. Nota en ADR-007 sobre la excepción B2; nota en ADR-008 sobre el aviso de FRED | M2 | Decisión de Harold (ADR-008) y registro |
| 7 | `CLAUDE.md` (MH), `catalogos/README.md` (`04`, `05`), `datapackage.json`, cabecera del `Makefile`, «16 paquetes», título de `make audit`, `condiciones_uso` del BCR. `Package:` y `.Rproj` probablemente en la Fase 1 | M3 | Cosmético |
| 8 | Las referencias colgantes de M4; en ADR-007, ADR-008 y ADR-010, una línea que diga que ese código salió, como en ADR-009 | M4 | Registro |
| 9 | Si `yaml` se queda en `Imports`; corregir el comentario de `xml2` | M5 | Decisión de Harold (ADR-009) |
| 10 | Nota en los dos archivos heredados (son la versión del PR #1; título original del README), nota en ADR-011 o en ADR-002 y ADR-004 sobre las rutas, y la precisión 89 + 1 en el checklist C | M6 | Registro |
| 11 | «Tag propuesto» en `README.md` y `CLAUDE.md`; descripción del manual en el `README.md`; regla 3 declarada en el checklist C | M7 | Cosmético |
| 12 | Locale: declararlo (README, manual, CI) o hacer `es_unidad_indice()` independiente del locale, y que el diagnóstico de `deflactar_serie()` no culpe al catálogo cuando falla la expresión. En qué fase se hace | M8 | Decisión de Harold |
| — | *Abiertos por diseño, ya declarados:* lógica de escenario en `conjunto_lib.R` (Fase 1); captura en `SIE-el-salvador` mientras no cierre su Fase 7; reproducción por terceros (Fase 3, SV0-06); ADR-008 «Parcial»; PR #116 de `SIE-el-salvador`. El de plataforma queda en parte resuelto por esta revisión: Linux da los mismos «sha256 sin CR» | registro | Declarados |

**Fila sugerida para `doc/auditorias/README.md`** (la deposita Harold; el índice todavía no tiene tabla):

`| auditoria_independiente_fase0_SIE-sv.md | 2026-11-22 | f7bd698 (cierre de la Fase 0 de SIE-sv; tag v0.1.0-fase0 propuesto) | I1, M1–M8 | — |`

---

### Veredicto

**¿Está genuinamente cerrada la Fase 0 de SIE-sv, y bien certificado el cierre? En el fondo, sí, y con más evidencia de la que el registro reclama. En la certificación, falta la firma del criterio.**

La fase hizo lo que su criterio pide:
- retiró el código de pronósticos, sus pruebas, sus objetivos de `make`, su paso de CI y sus paquetes;
- conservó intacta la historia heredada, blob a blob, y la copia de partida es el mismo commit;
- recortó el registro con conteos que se recalculan exactos y que se mantienen coherentes entre sí;
- dejó un CI en verde sobre el commit auditado.

Esta revisión rehízo el bloque D en Linux. SIE-sv da los 19 «sha256 sin CR» de la evidencia, y `SIE-el-salvador@7cbca83` da, sobre los mismos 36 *vintages*, los mismos 19 archivos byte a byte. Es la primera prueba de que la L3 sale igual en otra plataforma, que el registro dejaba abierta.

El IMPORTANTE delimita quién certifica:
- **I1** es la tercera vez seguida que el cierre descansa en algo que «se puede reabrir». Esta vez no son las lecturas, que el registro atribuye a Harold, sino el criterio mismo. Y la regla de registrar una delegación antes de usarla, escrita por I2 de Fase 6, no se cumplió.

Nada de esto exige volver a correr el pipeline. Con una nota fechada de Harold que adopte el criterio antes del tag, «Fase 0 de SIE-sv cerrada» significa lo que la senda quiere que signifique. Los ocho MENORES son de registro. M8 conviene resolverlo antes de que un usuario externo pruebe `siesv`.

---

### Adenda del auditor (2026-11-22, antes de depositar el informe)

Al probar las remediaciones, el auditor volvió a correr la batería y encontró una cosa que el informe no dice. Se agrega aquí, sin editar el texto de arriba. No cambia I1 ni la severidad de ningún hallazgo.

**M9. Dos pruebas de X-13 se saltan solas al azar.** En `tests/test-l3-pib-objetivo.R`, las dos pruebas de `ajustar_estacional_propio()` comprueban primero si X-13 está disponible con `seasonal::seas()` sobre `rnorm(40, 100, 1)`, sin semilla. Con algunas series al azar, X-13 falla (por ejemplo, *«Model used in SEATS is different»*), la sonda devuelve `FALSE` y `skip_if_not()` salta la prueba. Medido aquí: 4 de 30 semillas fallan. En esta sesión, el archivo dio 1 SKIP en 3 de las 5 corridas que lo ejecutaron. Por eso la cifra de «565 PASS / 0 SKIP» es la de una corrida: cuando la sonda falla, la batería da 561 PASS / 1 SKIP, porque la prueba saltada tiene 4 expectativas. Con `set.seed(42)` dentro de la sonda, el archivo dio 28 PASS / 0 SKIP en tres corridas seguidas. Es heredado (la sonda es la misma en `7cbca83`). Es la familia de la verificación 11: una prueba que deja de probar sin que nadie lo decida.

---

### Nota de remediación (2026-11-25)

Agregada por quien remedió; el informe de arriba se conserva sin editar.

| Hallazgo | Resolución | Commit (merge) |
|---|---|---|
| I1 | Adopción por Harold del criterio (senda v0.2, A1 = a) y de los detalles de A y C2 (A2 = a); nota sobre las fichas F8 (A3 = a); nota de corrección en el registro; bloques nuevos en la regla 4 (A4 = a) | `2aa3327` (PR #10) |
| M1 | Notas de fechas en ADR-011, en el registro de decisiones y en el registro de cierre | `2aa3327` (PR #10) |
| M2 | Encabezado y «Estado general» del índice; notas en ADR-007 y ADR-008 (A5 = b: ADR-008 cerrado para SIE-sv) | `d32f49b` (PR #11) |
| M3 | Notas en `CLAUDE.md` y `catalogos/README.md`; cabecera del `Makefile`; conteo de `bootstrap_renv.R`. `Package:` y `.Rproj` quedan para la Fase 1 | `d32f49b` (PR #11) |
| M4 | Notas en ADR-007, ADR-008, ADR-009, ADR-010, `catalogos/README.md` y el calendario; comentario de la prueba | `d32f49b` (PR #11) |
| M5 | `yaml` fuera de `DESCRIPTION` y `bootstrap_renv.R` (A6 = a); comentario de `xml2` | `d32f49b` (PR #11) |
| M6 | Notas en ADR-011 y en el checklist C | `d32f49b` (PR #11) |
| M7 | Tag marcado «propuesto» en `README.md` y `CLAUDE.md` mientras no existía (PR #11) y propagado al crearse (este PR); descripción del manual; regla 3 en el checklist C | `d32f49b` (PR #11) |
| M8 | Guarda de locale al comenzar `make master` y en `es_unidad_indice()`, con prueba; `LANG` en el CI; `README.md` y manual (A7 = a) | `26f7c25` (PR #12) |
| M9 | Sonda de X-13 con semilla fija en las dos pruebas | `26f7c25` (PR #12) |

CI verde: run 45709356546 (#41) sobre `26f7c25`, el último merge antes de este depósito; en el PR #12 la batería de
Linux dio `[ FAIL 0 | WARN 0 | SKIP 0 | PASS 568 ]`. Tags: `v0.1.0-fase0` → `2aa3327` (anotado, run 45189776662,
#35); `v0.1.1-fase0` va sobre el merge de este depósito, cuando se cree.

**Desvíos respecto del prompt de remediación.**
- No la ejecutó Claude Code: la ejecutó el agente en una sesión de Claude Science, sobre el clon de Harold. A pedido de
  Harold («hace las remediaciones vos», «hace merge con main»), el agente también hizo los commits, abrió los PR #10 a
  #12 y los fusionó con CI verde, y creó `v0.1.0-fase0` por instrucción de Harold. El prompt reservaba esos pasos a
  Harold.
- Harold respondió el bloque A en el chat (2026-11-22); las marcas `[x]` del prompt depositado las transcribió el
  agente de esas respuestas. El resto del prompt está tal como se entregó.
- Las notas del PR #10 llevan fecha 2026-11-23, la de su commit; las de los PR #11 y #12, 2026-11-25.
- El parche del Anexo B se aplicó con `git apply`, sin ajustes (sha256 con LF igual al del prompt).
- La verificación opcional con L0 (3.5) no se completó: X-13 no corre en el entorno de la remediación y
  `l3_pib_objetivo.R` se detuvo en X-13. La guarda de locale no detuvo la corrida. La L3 no se verificó con L0.
- La batería en Windows corrió en un entorno aislado: 548 PASS / 0 FAIL / 4 SKIP / 1 ERROR. El ERROR es de
  `tests/test-sincronizacion-l0.R`, que no puede hacer `git init` en ese entorno, y aparece igual sobre `f7bd698`.
