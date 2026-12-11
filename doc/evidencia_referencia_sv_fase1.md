# Evidencia de la referencia de sha256 de la Fase 1 de SIE-sv (bloque C)

Fecha de la corrida: 2026-12-11. Máquina: PC de Harold (`malo`), Windows, R 4.6.1, con la biblioteca de `renv` del
proyecto. Corrió el agente por SSH, sin *sandbox*, sobre `main` = `1d01d77` (después del PR #16, salida de UT) con el
archivo del conjunto agregado.

Criterio (senda de SIE-sv, Fase 1, con la lectura del 2026-12-11): `make master` sigue dando los mismos sha256 que al
cierre de la Fase 0. Se lee así: los 17 CSV de L3 que quedan sin UT, construidos desde un conjunto declarado de
*vintages* sin UT, tienen el mismo «sha256 sin CR» que en la tabla de `doc/evidencia_verificacion_sv_fase0.md`
(`doc/metodologia/decisiones_sv_fase1.md`, «Apertura», puntos 2 y 3, y «Referencia»).

**Resultado: 17 de 17 CSV con el mismo «sha256 sin CR» que en la evidencia de la Fase 0. También coinciden el sha256 de
los bytes y el número de filas. Solo faltan los dos CSV de UT, que salieron en el bloque B.**

## El conjunto de referencia

`doc/referencia/conjunto_fase1.csv`: 11 *vintages* de 11 publicaciones, una por cada publicación que el pipeline necesita.
«sha256 sin CR»: `b907592635ee941e01833b04bf3033b6dd5679e68a7bd50b5c3a50eb3445b2a0` (en git se guarda con LF; ese es
también el sha256 del archivo tal como está en el repositorio).

Cómo se armó:
1. `make master` con `CONJUNTO=`/`SALIDA=` sobre `data/conjuntos/bloque_d.csv` sin sus 25 filas de UT (verificación del
   bloque B, en `doc/checklist_sv_fase1.md`), con salida en `data/conjuntos/verif_salida_ut_f1/`.
2. `Rscript scripts/armar_conjunto.R data/conjuntos/conjunto_fase1_armado.csv BCR.PIB_T.NOMINAL.v2026-09
   data/conjuntos/verif_salida_ut_f1/L3_master`. El vintage de `BCR.PIB_T.NOMINAL` es el de `bloque_d.csv`.
   `armar_conjunto.R` valida el conjunto antes de escribirlo.
3. Se comprobó con código que el conjunto armado tiene las mismas 11 filas que `bloque_d.csv` (sha256
   `31ff0e20efc073ba476f0d5278c5b8a363e0f5e3c49682fd9675e1e7eee30a74`) sin sus filas de UT, y se copió a
   `doc/referencia/conjunto_fase1.csv`.

| `publicacion_id` | `vintage_id` |
|---|---|
| `BCR.BALANZA_COMERCIAL` | `BCR.BALANZA_COMERCIAL.v2026-10` |
| `BCR.INDICES_PRECIOS_COMERCIO_EXTERIOR` | `BCR.INDICES_PRECIOS_COMERCIO_EXTERIOR.v2026-10` |
| `BCR.IPP` | `BCR.IPP.v2026-10` |
| `BCR.ITCER` | `BCR.ITCER.v2026-10` |
| `BCR.IVAE.VIGENTE` | `BCR.IVAE.VIGENTE.v2026-10` |
| `BCR.PIB_T.INDICES_VOLUMEN_ENCADENADOS_NSA` | `BCR.PIB_T.INDICES_VOLUMEN_ENCADENADOS_NSA.v2026-09` |
| `BCR.PIB_T.INDICES_VOLUMEN_ENCADENADOS_SA` | `BCR.PIB_T.INDICES_VOLUMEN_ENCADENADOS_SA.v2026-09` |
| `BCR.PIB_T.NOMINAL` | `BCR.PIB_T.NOMINAL.v2026-09` |
| `BCR.PIB_T.SERIE_RETROPOLADA_1990_2005` | `BCR.PIB_T.SERIE_RETROPOLADA_1990_2005.v2019-03` |
| `BCR.REMESAS_FAMILIARES_MENSUAL` | `BCR.REMESAS_FAMILIARES_MENSUAL.v2026-10` |
| `ONEC.IPC.BASE_2009` | `ONEC.IPC.BASE_2009.v2026-11` |

## Procedimiento

Los pasos del objetivo `master` del `Makefile`, uno por uno con `Rscript` (en esta máquina no corre `make`), con
`SIE_CONJUNTO=doc/referencia/conjunto_fase1.csv` y `SIE_SALIDA=data/conjuntos/referencia_fase1`: `validate_catalogs.R`,
`validar_integridad_catalogos.R`, `validar_conjunto.R` («las 11 que el pipeline necesita estan cubiertas»), los ocho
extractores, `validar_l2_pib.R`, `validar_l2_predictores.R`, `l3_pib_objetivo.R` y `l3_predictores.R`. Los 15 pasos
salieron con código 0. Después se calculó con código el sha256 de cada CSV de `data/conjuntos/referencia_fase1/L3_master/`,
de los bytes y sin los CR, y se comparó con la tabla de la evidencia de la Fase 0.

## Resultado

| Archivo | Filas | sha256 | sha256 sin CR |
|---|---|---|---|
| `BCR_EXPORT_FOB_NOM_NSA_M.csv` | 393 | `a9268de39ae6ecc4c63f5cce89925bd04ca49dd1f99e0f84149a822bcc09c0cb` | `06510034d32bef21245d01874300e676554529b5d9a9b0f1d3b3c40a48200b95` |
| `BCR_EXPORT_FOB_NOM_NSA_Q.csv` | 131 | `f13c413a9d219fbe6c38b3a64910c2041a65bc512a4ec69f28380bed88f03b00` | `16a2a0e853d6ab12e5b0a5803cac5e0344536dccc5b7ef78587e7b4e725283c8` |
| `BCR_IPM_IDX_NSA_M.csv` | 260 | `e27ff8d2e770f36ae0454259648ec3666b99dbcc60ad44821c4611552f114c39` | `597cac70d868d9803f566e7bfb7611c3070970c0f7ba5952f208a61d5a0b19b6` |
| `BCR_IPM_IDX_NSA_Q.csv` | 86 | `b3d15db71a63f576ffdbe0722dfc60df558f6de63133bf679dce6e422175d121` | `3e21b76e18775f401c8f515f75c52fddc39287dac702cea2b42d76a6d84ee8bf` |
| `BCR_IPP_IDX_NSA_M.csv` | 202 | `aede8d36c8577278c5ed41a225490374a8d2906862fa457c2e6dd35560f76960` | `a2aaea37f3f9ecff8cce633aa4251bdcab8ccd3549656640f8e5a2763bdf50ba` |
| `BCR_IPP_IDX_NSA_Q.csv` | 67 | `3722cc6ca55ec3f6dd325bf34862c142f45fb0dafbcc38b8880fc26b1304b802` | `7d788b1c319331c1456d0d1f2f2ff6f4c0f1faa3214cf59da24aacd56da3b29d` |
| `BCR_ITCER_IDX_NSA_M.csv` | 321 | `9e781d84c7a4d0a42b91d2292acf92dc4354e51aef09fa0694471cb4e1faff59` | `830991b825b7bf914b92000ed5420f4233fb3d85b8f148c3907949e806b89668` |
| `BCR_ITCER_IDX_NSA_Q.csv` | 107 | `a926fb66232d2fa1267e239aa6aca6506c2efd39fc2725fce1d38cdc6126390d` | `021ea8518a74858d3412ade467962abafca8d4ac2cdd6d5c39c9c32f77d26c94` |
| `BCR_IVAE_VOL_SA_M.csv` | 260 | `878e5c91171c6ee839f57ba9fdc8317e3babc5a995d9b2786333a3b6d09bbe02` | `9375a34d814a1a674f5440e1890f7462e52aa23073b4c2ef8bf001f9f09ba7bb` |
| `BCR_IVAE_VOL_SA_Q.csv` | 86 | `cc6e827fb7af4e901caba5545b3ce53f77aa9599463f8f98dd233506418ca26d` | `99243b94f3ba7ad9f9d2397a4616f65b1fa0223fcceada4729f5e3fc25305181` |
| `BCR_REMESAS_NOM_NSA_M.csv` | 429 | `070946bccc0e8583a48357f19e5e2f2bff773767e29012e9d13e7be763c60bf9` | `9fb11e005a5b8c91eea027d08104fdb34480aad3c38545f55e88f4eba824f096` |
| `BCR_REMESAS_NOM_NSA_Q.csv` | 143 | `0c7ab86cec0d6e8d5fb4ad05c493c9b264df59848865dbb7b92ed93d51017143` | `87f0abedd21bd3fce982faa7dc9480dff34ae4c0013c554d3ae695a49a3607b1` |
| `BCR_REMESAS_REAL_NSA_M.csv` | 202 | `a55bc3a57e968f72992bb3fc202ba44941923276c17b4c2e9bf79499067a2627` | `a6abf806115fbf604b74cc78480bf3e1792d671f51076c94d1e5748a2cd27d6c` |
| `BCR_REMESAS_REAL_NSA_Q.csv` | 67 | `778189dc16adbc4fa391c61a14076d843cf56ef511f543beb58676d589ee0ec7` | `f2346aa7e2eb929626f025f9d13da57d9243bf556a962cac9e25b9587890e060` |
| `PIB_SA_OFICIAL_Q.csv` | 86 | `a3e2f182cfae1aa3e20949df723d82b70dbe7a8ee6814d45e46aa22a8e6fcc83` | `07bfc88c259a6cb6e92ac0672f5ec52df56dea15d348135c3d612aa2d52f7c34` |
| `PIB_SA_PROPIO_Q.csv` | 146 | `885939d87be63baac9abaa5c558fa15e23e9d5951bfef46659c9a489142c3db4` | `1fd3cdca9a73812382512c2cae3e634fb92443dbed0227afe1955f5f855cd143` |
| `PIB_SA_PROPIO_Q_outliers.csv` | 2 | `65fc34434a9c49d507a0ac92523b2fd54d7917bfb8d2190099ae8a71fe82b772` | `d602ec2d70899f3cdd78165ea62f583be2ada999a76216f3e56647877ffbe6db` |

Cada fila es idéntica a la de `doc/evidencia_verificacion_sv_fase0.md` en sus tres columnas. No están
`UT_DEMANDA_ELEC_GWH_NSA_M.csv` ni `UT_DEMANDA_ELEC_GWH_NSA_Q.csv`.

## Alcance

- **Para qué sirve.** Es la referencia del bloque D: después de mover la captura, la curación y la validación a `siesv`,
  `make master` con este conjunto tiene que volver a dar estos 17 «sha256 sin CR».
- **Plataforma.** Esta corrida es de Windows. La revisión independiente de la Fase 0 del 2026-12-08 reprodujo en Linux
  los 19 «sha256 sin CR» de `bloque_d.csv`, que incluyen estos 17. Con el código de hoy, la corrida sobre este conjunto
  no se repitió en Linux.
- **Reproducción por terceros.** La L0 es privada (ADR-008), así que un tercero no puede rehacer la comparación. La
  referencia publicada (SV0-06) es de la Fase 3.
- **L3 vigente.** Esta referencia no depende de `data/L3_master/`, que cambia con cada importación. Por eso el PR #117
  de `SIE-el-salvador` se importa después de fijarla (punto 4 de «Apertura»).
