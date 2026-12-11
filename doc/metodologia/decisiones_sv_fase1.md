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
