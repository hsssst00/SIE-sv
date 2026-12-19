# Fase 1 de SIE-sv — registro de decisiones

Decisiones de Harold para la Fase 1 de SIE-sv (núcleo `siesv`; criterio en `doc/senda_sie_sv.md`). Se tomaron en el
chat, con el agente. Este archivo es su registro en el repositorio. Las fichas de la forma del paquete (SV1-xx) se
agregan cuando Harold las decida.

## Salida de UT (Harold, 2026-11-25, en el chat)

La demanda eléctrica de la UT no se puede capturar de forma automática: la fuente es un formulario web, y su
`robots.txt` y la regla 9 de `CLAUDE.md` obligan a capturarla a mano. El cliente `siesv` no podría reconstruirla.
Harold decidió:

1. La salida se hace después del cierre de la Fase 0, como primer cambio de la Fase 1.
2. Las 26 filas de UT de `data/L0_raw/manifiesto.csv` y de `catalogos/08_vintages.csv` se borran, como en B2
   (ADR-011). Es una excepción explícita a la inmutabilidad del registro de ADR-007 y se anota en ADR-007. Los archivos
   siguen en el almacén privado y en el historial de git.
3. Todo el código y las pruebas de UT salen de SIE-sv; siguen en `SIE-el-salvador`. La lista está en el bloque B de
   `doc/checklist_sv_fase1.md`.
4. Se registra como enmienda dentro de ADR-012, no como un ADR nuevo, con notas fechadas en SV0-02 (familias de la v1)
   y en la senda (criterios de las Fases 1 y 4).

Esta sección se escribe el 2026-12-11, al abrir la Fase 1. Hasta entonces la decisión solo constaba en el chat.

## Apertura (Harold, 2026-12-11, en el chat)

1. **Orden de la fase:** A apertura, B salida de UT, C referencia de sha256, D traslado del código a `siesv`, E cierre.
2. **Criterio de cierre sin UT.** «`make master` sigue dando los mismos sha256 que al cierre de la Fase 0» se lee
   así: los 17 CSV de L3 que quedan sin UT tienen el mismo «sha256 sin CR» que en la tabla de
   `doc/evidencia_verificacion_sv_fase0.md`. Salen de la comparación `UT_DEMANDA_ELEC_GWH_NSA_M.csv` y
   `UT_DEMANDA_ELEC_GWH_NSA_Q.csv`. Es un cambio a la senda adoptada: entra como nota fechada en
   `doc/senda_sie_sv.md`, en el bloque B.
3. **Referencia.** La huella se fija sobre un conjunto declarado de *vintages* sin UT, derivado de
   `data/conjuntos/bloque_d.csv` con `scripts/armar_conjunto.R`, y sobre el «sha256 sin CR». No sobre la L3 vigente,
   que cambia con cada importación.
4. **PR #117 de `SIE-el-salvador`** (IVAE, remesas y balanza comercial de `v2026-11`). Si se fusiona, SIE-sv lo importa
   (manual, sección 7.3) después de fijar la referencia.
5. **Delegación.** Los detalles de ejecución de los bloques A y B; los del bloque D, solo después de que Harold vea
   redactadas las fichas SV1 y se registre en `CLAUDE.md` con sus códigos. C y E no se delegan. Registrada en
   `CLAUDE.md` (regla 4) en el primer commit del PR de apertura, antes de usarla.
6. **Forma de trabajo.** Como en la remediación de la Fase 0: el agente hace los commits, los PR, los merges (con el CI
   en verde) y los tags. El nombre del tag de cierre lo elige Harold.

## Alcance de la salida de UT (Harold, 2026-12-11, en el chat)

Al preparar el bloque B aparecieron dos puntos que la decisión del 2026-11-25 no cubría:

1. **Mecanismos que solo usaba UT.** Los *vintages* «uno por año», el estado `MANUAL_PENDIENTE` de `make raw` y la
   rama «CSV por año» de `verificar_fuente_celda.R` existían solo para UT; su política está en las notas de ADR-007
   del 2026-09-30 y del 2026-10-02. **Salen junto con UT**, con nota fechada en ADR-007. Motivo: no llevar código
   muerto a `siesv`, el mismo criterio de la limpieza de la etapa de escenario. Siguen en `SIE-el-salvador` y en el
   historial de git.
2. **`polite`.** Solo lo usaba `verificar_robots_ut.R`. **Sale ahora**, en el bloque B, de `DESCRIPTION`,
   `scripts/bootstrap_renv.R` y `renv.lock` (`renv::snapshot()`), con nota en ADR-009.

## Referencia (Harold, 2026-12-11, en el chat)

1. **Dónde se conserva el conjunto.** Se versiona fuera de `data/`, en `doc/referencia/conjunto_fase1.csv`: solo tiene
   ids de *vintages*, ningún dato, y `data/conjuntos/` sigue fuera de git.
2. **Cómo se arma.** Con `scripts/armar_conjunto.R` sobre la L3 de la verificación del bloque B, comprobando que da las
   mismas 11 filas que `data/conjuntos/bloque_d.csv` sin las de UT.

Resultado en `doc/evidencia_referencia_sv_fase1.md`.

## Forma del paquete: fichas SV1 (Harold, 2026-12-12, en el chat)

Harold vio el borrador `doc/metodologia/fichas_sv1.md` (PR #18) y aceptó todas sus recomendaciones:

| Ficha | Decisión |
|---|---|
| SV1-01 | `siesv.Rproj`; `Version: 0.1.0.9000`, que sube con cada tag de cierre; licencia con la convención de R (texto completo en `LICENSE.md`, `LICENSE` de dos líneas, `License: MIT + file LICENSE`); `Title`, `Description` y `Authors@R` los redacta el agente desde `README.md`. |
| SV1-02 | Todo `src/` pasa a `R/` con `git mv`, con el mismo nombre de archivo; `src/` desaparece. `scripts/` se queda y carga el paquete. |
| SV1-03 | Una función por script de entrada, con el nombre del archivo; el `Makefile` conserva sus pasos. |
| SV1-04 | Colisiones de nombres resueltas de forma mecánica, sin cambiar la lógica: una sola copia de las idénticas, las tres variantes de `extraer_serie()` renombradas y un solo `leer_manifiesto(dir_l0 = "data/L0_raw")`. |
| SV1-05 | El pipeline carga el paquete con `pkgload::load_all()`; no se instala y `renv.lock` no cambia por esto. |
| SV1-06 | Las rutas (`here::here()` y relativas a la raíz) se quedan como están; la raíz explícita es de la Fase 2. |
| SV1-07 | `NAMESPACE` a mano, con `import()` de los paquetes que hoy se cargan con `library()` y sin exportar nada; sin `roxygen2`. `dplyr`, `xml2` y `duckdb` salen de `Imports` y de `bootstrap_renv.R` (notas en ADR-009 y ADR-005); `testthat` pasa a `Suggests`. |
| SV1-08 | `tests/` sigue plano; un `tests/helper-siesv.R` carga el paquete y las pruebas dejan los `source()`. |
| SV1-09 | `libgit2-dev` sale de `ci.yml`; sin `R CMD check` en la Fase 1. |

**Corrección del agente a SV1-07 (2026-12-12).** La ficha decía que esos cambios no movían `renv.lock`. Es cierto para
`dplyr` (lo traen `pointblank` y otros) y para `xml2` (lo trae `gt`), pero no para `duckdb`, que ningún otro paquete
requiere: `renv::snapshot()` lo saca del lock. Harold decidió, el mismo día, que **`duckdb` sale también de `renv.lock`**,
con nota en ADR-005.

## Cierre y guarda de `codetools` (Harold, 2026-12-12, en el chat)

1. **Cierre.** Con los bloques A a D hechos, el agente prepara el registro de cierre y crea el tag **`v0.2.0-fase1`**
   cuando el CI de ese commit quede en verde. `CITATION.cff` y la `Version` de `DESCRIPTION` pasan a 0.2.0 (SV1-01). La
   revisión independiente va después, como en la Fase 0.
2. **PR #117 de `SIE-el-salvador`.** Sigue abierto. Su importación entra al cierre como pendiente declarado, sin
   bloquearlo: el criterio de la Fase 1 no depende de ella.
3. **`codetools`.** Entra en `Suggests`, en `bootstrap_renv.R` y en `renv.lock`, con una guarda en `tests/` que comprueba
   que toda variable libre de las funciones del paquete se resuelve (es lo que habría detectado `TRIM_ROMANO`).

## Revisión independiente de la Fase 1 (Harold, 2026-12-19, en el chat)

La auditoría independiente del cierre (`doc/auditorias/auditoria_independiente_fase1_SIE-sv.md`, commit auditado
`3df1502`) encontró M1–M4, sin críticos ni importantes. Harold decidió:

1. **M2, dependencia de `R/` hacia `scripts/`.** `planear_d3()` y `capturar_d3()` siguen ejecutando
   `scripts/verificar_l0_rapido.R` y `scripts/verificar_l0_fisico.R`. Queda declarada como abierta para la Fase 2, con lo
   que el cliente necesite de `scripts/` (SV1-02). La guarda de `tests/test-paquete.R` no cambia.
2. **M3, licencia de `doc/adquisicion.md`.** CC BY 4.0, como el resto de `doc/`. `LICENSE-docs` deja de excluir los
   `.md` de `src/`, que ya no existe.
3. **Remediación.** El agente abre el PR, lo fusiona con el CI en verde y crea el tag **`v0.2.1-fase1`** sobre ese merge.
   No sustituye a `v0.2.0-fase1`; `CITATION.cff` sigue en 0.2.0, como `v0.1.1-fase0` dejó la 0.1.0.
