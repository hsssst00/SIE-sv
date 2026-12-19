# Fichas SV2 — el cliente `siesv` (Fase 2 de SIE-sv, bloque B)

Borrador del agente, 2026-12-19. **Decide Harold.** Cada ficha da el problema, hechos verificados sobre `main` =
`97ee0ec` (el código de `R/` no cambió desde `f2636a2`), dos o tres opciones con sus consecuencias, una recomendación y
los ADR o fichas que toca. Las decisiones se registran en `doc/metodologia/decisiones_sv_fase2.md`; esta propuesta se
conserva sin editar. Cuando Harold haya visto las fichas y decidido, la delegación de los bloques que él indique se
registra en `CLAUDE.md` con sus códigos (regla 4). SV2-01 es una lectura del criterio de cierre: no entra en ninguna
delegación.

Fijo de antes:
- **Criterio de la Fase 2** (`doc/senda_sie_sv.md`): «La API pública (`sie_catalogo()`, `sie_actualizar()`,
  `sie_serie()`, `sie_metadatos()`) funciona, con caché y *vintages* locales según ADR-007 (SV0-03). Cuando algo falla,
  se detiene con un error visible (SV0-04).»
- **SV0-01:** una sola fuente de verdad; el cliente no copia la lógica del pipeline.
- **SV0-03:** cada reconstrucción registra su propia *vintage* local (`vintage_id`, fecha de captura y sha256 del crudo).
  El cliente no promete reproducir *vintages* históricas.
- **SV0-04:** ante un fallo de captura o de validación, se detiene con un error visible y nunca entrega una serie a
  medias. Los reintentos son acotados.
- **ADR-011, punto 4:** el cliente descarga de las fuentes originales en la máquina del usuario y cura allí. No
  redistribuye L0 ni L3.
- **Regla de los 17/17:** todo PR que toque `R/`, `scripts/`, el `Makefile` o `catalogos/` sigue dando los 17 CSV de
  `doc/evidencia_referencia_sv_fase1.md` (decisión de Harold del 2026-12-19).

Hechos de partida que usan varias fichas:
- La L3 de la v1 son **17 CSV**: 16 series de `catalogos/05_series_master.csv` (1 `target_primary`, 1
  `target_robustness`, 14 `predictor`) más `PIB_SA_PROPIO_Q_outliers.csv`. Una serie más, `PIB.NSA.CONCAT.Q`, es
  intermedia y no se escribe.
- Esas 17 salen de **11 publicaciones** (`doc/referencia/conjunto_fase1.csv`). 10 se capturan del portal
  `estadisticas.bcr.gob.sv` con `chromote` (9 del BCR y `ONEC.IPC.BASE_2009`, que el portal también sirve). La
  undécima, `BCR.PIB_T.SERIE_RETROPOLADA_1990_2005`, es un `.xlsx` estático de `www.bcr.gob.sv` y alimenta
  `PIB_SA_PROPIO_Q.csv` (1990-Q1 a 2005-Q4).
- Las otras 8 publicaciones del catálogo (19 en total) se registran sin L3 (manual, anexo E).

---

## SV2-01 — Lectura del criterio: qué prueba cierra la fase

**Problema.** El criterio dice que la API «funciona», pero no dice cómo se demuestra.

**Hechos.**
- El CI de Linux corre la validación de catálogos, 456 pruebas (`[ FAIL 0 | WARN 0 | SKIP 0 | PASS 456 ]`, run
  50549891933) y `check_l0_integrity.R`. No sale a la red ni corre `make master`, porque la L0 es privada.
- Los crudos del BCR no se pueden versionar en el repositorio público (ADR-008). Unas pruebas con *fixtures* tendrían
  que usar archivos sintéticos.
- El portal sirve solo el *vintage* vigente. Una reconstrucción hecha hoy por el cliente **no puede** compararse con
  los 17 «sha256 sin CR» de la referencia: esos son de los *vintages* `v2026-09` a `v2026-11`, que el portal ya no
  sirve. Lo que sí se puede comparar es el cliente contra el pipeline **sobre los mismos crudos**.
- La Fase 4 exige otra cosa: un usuario externo, una máquina limpia, instalación con `pak` y la validación L2/L3
  (SV0-09).

**Opciones.**
- **(a) Solo pruebas automatizadas con *fixtures*.** Cada función de la API se prueba en el CI con crudos sintéticos y
  con la captura simulada; los fallos se provocan a propósito. Prueba la lógica y los errores. No prueba que el
  cliente reconstruya las series reales desde el portal.
- **(b) Solo una reconstrucción completa real.** En una máquina donde el cliente corre fuera del clon (directorio de
  trabajo ajeno y raíz explícita, SV2-06), `sie_actualizar()` captura las 11 publicaciones en una sola pasada y
  reconstruye las 17 series. Se comprueba que pasan la validación L2/L3, que `sie_serie()` devuelve cada una, que el
  registro local tiene un *vintage* por publicación con sus sha256, y que el pipeline del repositorio, con
  `make master CONJUNTO=…` sobre esos mismos crudos, da los mismos «sha256 sin CR». Es una corrida única: no queda una
  guarda en el CI.
- **(c) Las dos.** Pruebas con *fixtures* en el CI (incluidos los caminos de fallo de SV0-04) y una reconstrucción real
  documentada como evidencia, con la comparación cliente = pipeline sobre los mismos crudos.

**Recomendación.** (c). Las pruebas dejan una guarda permanente; la reconstrucción real es lo único que muestra que el
cliente funciona contra el portal, y la comparación con el pipeline muestra que no hay una segunda lógica (SV0-01). La
diferencia con la Fase 4 queda explícita: aquí el paquete se carga desde el código fuente (SV2-11), lo corre el
agente o Harold, y no se pide `pak` ni una máquina limpia.

**Toca.** Senda (criterio de la Fase 2), SV0-01, SV0-03, SV0-04, SV0-09. Es una lectura del criterio: la decide
Harold y no se delega.

## SV2-02 — Superficie de la API

**Problema.** Fijar las firmas de las cuatro funciones, qué devuelven y qué se exporta.

**Hechos.**
- `NAMESPACE` está escrito a mano y no exporta nada (SV1-07). Con `pkgload::load_all()` todo queda visible igual.
- La L3 de hoy es un CSV por serie con columnas `periodo`, `valor` y `vintage_id`. Los períodos van en ISO 8601
  (`2024-Q3`, `2024-07`).
- Los metadatos ya existen en los catálogos: `03_series.csv` (105 filas), `04_transformaciones.csv`,
  `05_series_master.csv`, las 19 fichas de `01_publicaciones/`, `02_metodologias/` (13 fichas y la plantilla), `09_rupturas.csv` y
  `08_vintages.csv` (53 filas).
- `Imports` no tiene `tibble` ni `rlang`.

**Propuesta de firmas** (las mismas en las tres opciones):
- `sie_catalogo()` → un `data.frame` con una fila por serie servida (las 16 de la v1): `serie_id`, `nombre`,
  `frecuencia`, `unidad`, `ajuste`, `publicaciones` (insumos), `disponible` (si hay una reconstrucción local válida) y
  `vintage_local` (el vigente, o `NA`).
- `sie_actualizar(series = NULL)` → captura lo que necesitan las series pedidas (todas si `NULL`), registra los
  *vintages* locales nuevos, reconstruye y devuelve, de forma invisible, un `data.frame` con lo capturado, lo que no
  cambió y lo reconstruido. Si el contenido no cambió (mismo `sha256_norm`), no crea un *vintage*.
- `sie_serie(serie_id, vintage = "vigente")` → un `data.frame` con `periodo`, `valor` y `vintage_id`, como el CSV de
  L3. Si no hay reconstrucción local, se detiene con un error que dice que corra `sie_actualizar()`.
- `sie_metadatos(serie_id)` → una lista con la fila de la serie, su transformación, la ficha de cada publicación, la
  metodología, las rupturas y el linaje local (los *vintages* usados, con sha256 y fecha de captura).

**Opciones.**
- **(a) `data.frame` de R base y lista para los metadatos.** Se exportan solo las cuatro funciones. No agrega
  dependencias. `sie_serie()` nunca sale a la red: la captura solo la dispara `sie_actualizar()`.
- **(b) Como (a), pero `sie_serie()` captura y reconstruye sola si no hay datos locales.** Es más cómodo, pero una
  lectura puede abrir el navegador y salir a la red sin que el usuario lo pida.
- **(c) Objetos `ts` o `tibble`.** `ts` pierde la columna `vintage_id`, que varía por fila en `PIB_SA_PROPIO_Q`.
  `tibble` agrega una dependencia.

**Recomendación.** (a). La captura queda como un acto explícito, que es lo que pide la regla 9. El `NAMESPACE` gana
cuatro `export()` y sigue escrito a mano.

**Toca.** SV1-07 (`NAMESPACE`), SV0-02 (familias de la v1), ADR-007 (columna `vintage_id`), ADR-009 (dependencias).

## SV2-03 — Dónde y cómo captura el cliente

**Problema.** El cliente captura en la máquina del usuario, contra los portales del BCR. Hay que fijar qué exige, cómo
se aplica la regla 9 cuando la captura la dispara un usuario y qué se puede guardar.

**Hechos.**
- **Requisitos.** `bcr_capturar_xlsx()` usa `chromote`, que necesita Chrome o Chromium instalado, y conectividad. El
  portal tarda: se midieron ~53 s de carga en *headless* (2026-10-07). Los límites actuales son 300 s para la
  navegación, 240 s para `filtrar()` y 900 s para que aparezca la descarga. `PIB_SA_PROPIO_Q` necesita además X-13
  (paquete `seasonal`).
- **`robots.txt`.** El de `estadisticas.bcr.gob.sv` dice `User-agent: *` y `Disallow:` vacío: no restringe nada
  (leído el 2026-12-19). El de `www.bcr.gob.sv` bloquea el acceso automatizado al `.xlsx` de la serie retropolada
  (ficha de la publicación, verificado el 2026-08-07). ADR-009 (nota del 2026-08-20) dice que esa restricción **no se
  reconsidera**. La serie está cerrada desde 2005-T4; su *vintage* registrado es
  `BCR.PIB_T.SERIE_RETROPOLADA_1990_2005.v2019-03`, con `sha256_norm` `924f8cf7…dab0`.
- **Regla 9 hoy.** Una pasada por ventana; la ventana mensual del 1 al 3 y D3 (ADR-007). Cada captura es un acto
  deliberado y no se reintenta sola (nota de D3 del 2026-11-21).
- **Calendario.** `doc/calendario_divulgacion_bcr.csv` tiene 67 filas, de agosto a noviembre de 2026, y
  `CALENDARIO_BCR_ANIO` está fijo en 2026 (`R/verificacion_rapida.R`). No sirve como compuerta permanente del cliente.
- **ADR-008.** Rige lo que el repositorio publica: *script* y sha256, nunca el crudo del BCR ni de la ONEC. ADR-011
  (punto 4) dice que el cliente no redistribuye nada, así que ADR-008 no se enmienda. Guardar los crudos en la máquina
  del usuario para su propio uso es conservación, no redistribución.

**Opciones (captura en el portal y regla 9).**
- **(a) Una pasada por llamada, sin más límite.** `sie_actualizar()` captura una vez cada publicación necesaria, en
  secuencia. Si el usuario la llama diez veces en un día, captura diez veces.
- **(b) Compuerta local antes de capturar.** Para cada publicación, el cliente sondea primero el último período del
  portal (el nivel 2 de `raw-rapido`, que abre la página pero no arma la tabla) y captura solo si hay un período nuevo
  respecto de su *vintage* local, o si ese *vintage* tiene más de N días (para recoger revisiones de períodos viejos,
  que el sondeo no ve). Capturas en secuencia, con una pausa fija entre publicaciones. Sin opción para saltarse la
  compuerta. N y la pausa los fija Harold.
- **(c) Como (b), con un tope duro:** como máximo una captura por publicación y día, guardado en el registro local.

**Opciones (serie retropolada).**
- **(i) Descarga manual una sola vez.** El usuario baja el archivo con su navegador y lo pasa a
  `sie_actualizar(retropolada = "<ruta>")`. El cliente lo acepta solo si su `sha256_norm` coincide con el registrado.
  Como la serie está cerrada, la comprobación es estable.
- **(ii) `PIB_SA_PROPIO_Q` desde 2006-Q1** en el cliente. Cambia la serie y su ajuste estacional: dejaría de ser la
  misma serie que da el pipeline.
- **(iii) `PIB_SA_PROPIO_Q` fuera del cliente,** como pasó con UT (enmienda de ADR-012). Cambia las familias de la v1
  (SV0-02) y el criterio de la Fase 4.

**Recomendación.** (b) con (i). (b) lleva al cliente la misma disciplina que el repositorio: captura solo cuando la
fuente publicó algo y deja una vía para las revisiones. (i) respeta el `robots.txt` sin cambiar ninguna serie. Lo que
el cliente guarda (crudos, registro, L1 y L3) vive solo en la caché del usuario (SV2-05) y el cliente no lo sube a
ningún lado.

**Toca.** Regla 9 de `CLAUDE.md`, ADR-009 (notas de `chromote` y `robots.txt`), ADR-007 (D1, D3), ADR-008, ADR-011
(punto 4), ADR-012 (enmienda de UT, como antecedente de (iii)), SV0-02.

## SV2-04 — Catálogos

**Problema.** El cliente necesita los catálogos. Hay que decidir de dónde los lee y cómo se sabe con qué versión del
catálogo se reconstruyó una serie.

**Hechos.**
- `catalogos/` está en la raíz del repositorio. Un paquete instalado incluye solo sus carpetas estándar: `catalogos/`
  no se instala; `inst/catalogos/` sí, y se lee con `system.file()`.
- `R/`, `scripts/` y `tests/` mencionan `catalogos` en 132 líneas. En total, 40 archivos de código, ADR, `CLAUDE.md` y
  `README.md` citan la ruta `catalogos/`. La regla 2 de `CLAUDE.md` la nombra.
- `catalogos/datapackage.json` declara el esquema; `validate_catalogs` lo hace cumplir.

**Opciones.**
- **(a) Una copia en `inst/extdata/catalogos/`,** generada por un script, con una guarda que compruebe que es idéntica
  a `catalogos/`. No cambia ninguna ruta del pipeline. Hay dos copias, y la guarda es lo único que impide que diverjan.
- **(b) `catalogos/` pasa a `inst/catalogos/` con `git mv`,** en un commit propio. Una sola copia, que funciona igual
  con `load_all()` y con el paquete instalado. Cambian las rutas en el código y en los documentos vigentes (los
  registros fechados reciben notas), y la regla 2. Toca `catalogos/` y `R/`: necesita la comprobación de los 17/17.
- **(c) El cliente lee los catálogos de GitHub** en un commit o tag fijo. Agrega una dependencia de red, y una
  reconstrucción sin conexión al repositorio se detiene.

**Versión del catálogo.** En las tres opciones, cada reconstrucción guarda una «huella del catálogo»: el sha256 de cada
archivo de catálogo usado, la `Version` del paquete y, si existe, el commit de git. Va en el registro local y en
`sie_metadatos()`.

**Recomendación.** (b), con la huella. Es la forma de que haya una sola fuente sin depender de la red, y la Fase 4
(instalación con `pak`) la necesita de todos modos. El cambio de rutas es mecánico y los 17/17 lo vigilan.

**Toca.** Regla 2 de `CLAUDE.md`, ADR-005 (soporte de catálogos), ADR-006, SV0-01, SV1-02, SV2-06.

## SV2-05 — Caché y *vintages* locales (SV0-03)

**Problema.** Dónde vive la caché, cómo se registra cada *vintage* local y qué pasa cuando la fuente revisa una
publicación.

**Hechos.**
- `registrar_descarga()` escribe en `data/L0_raw/`, `data/L0_raw/manifiesto.csv` y `catalogos/08_vintages.csv`, con
  rutas fijas (`R/lib_adquisicion.R`). Nunca sobrescribe un archivo; detecta «sin cambios» por `sha256_norm`; se
  detiene si el `vintage_id` ya existe con otro contenido.
- ADR-007 (nota del 2026-08-20): `vintage_id` = `{publicacion_id}.v{AAAA-MM}`, con el mes de la **fecha de
  publicación** de la fuente. El portal no declara esa fecha; el repositorio la aproxima al día 01 del mes de
  publicación y lo anota. ADR-007 admite «una aproximación explícita» si se dice de qué se deriva.
- El mecanismo de conjuntos (`make master CONJUNTO=… SALIDA=…`) ya reconstruye L1 a L3 desde *vintages* declarados, en
  un directorio aparte.
- `tools::R_user_dir()` existe desde R 4.0; `DESCRIPTION` pide R ≥ 4.4.

**Lugar.** `tools::R_user_dir("siesv", "data")`, con una variable de entorno (por ejemplo `SIESV_CACHE`) para cambiarlo.
Adentro, la misma forma que el repositorio: `L0_raw/` con su `manifiesto.csv`, un `08_vintages.csv` local, y las capas
`L1_staging/` y `L3_master/`.

**Registro de cada *vintage* local.** Las columnas del manifiesto y de `08_vintages.csv` (`vintage_id`,
`publicacion_id`, `fecha_publicacion`, `periodo_referencia_max`, `archivo_raw`, `sha256`, `sha256_norm`,
`fecha_descarga`, URL), más la huella del catálogo (SV2-04) y la `Version` del paquete.

**Opciones (cómo se fija `fecha_publicacion` y con ella el `vintage_id`).**
- **(a) Del calendario que viaja con el paquete.** Mismo método que D3. El calendario cubre agosto a noviembre de 2026
  y el año está fijo: fuera de esa ventana el cliente no podría registrar nada sin que alguien lo actualice cada mes.
- **(b) Aproximada al día 01 del mes de captura,** declarada en `notas` («aproximada al mes de captura; el portal no
  declara fecha de publicación»). Cumple ADR-007 tal como está, porque es una aproximación explícita. Si en un mismo mes
  la fuente revisa la publicación, la segunda captura choca con el `vintage_id` y se detiene con un error visible,
  como en el repositorio; se registra el mes siguiente.
- **(c) Identificador local propio** (por ejemplo, con la fecha de captura completa). No choca nunca, pero se aparta de
  ADR-007 y pide una enmienda.

**Revisiones de la fuente.** Una captura con otro `sha256_norm` crea un *vintage* local nuevo. Los anteriores no se
borran (la L0 local es inmutable, como la del repositorio). La L3 que se guarda es la del vigente;
`sie_serie(vintage = …)` reconstruye otro *vintage* local desde sus crudos con el mecanismo de conjuntos. La identidad
de contenido es `sha256_norm`; por eso, en la Fase 3, `sie_verificar()` puede comparar por `sha256_norm` aunque el
`vintage_id` local no coincida con el del repositorio.

**Recomendación.** Lugar y registro como se proponen; (b) para `fecha_publicacion`; revisiones como se describen.

**Toca.** ADR-007 (notas del 2026-08-20, 2026-08-21 y 2026-08-28; D3), SV0-03, SV0-06 (Fase 3), SV2-04, SV2-09.

## SV2-06 — Raíz explícita (SV1-06)

**Problema.** El paquete depende de correr dentro del repositorio.

**Hechos.**
- `R/` tiene 14 líneas con `here::here()` en 9 archivos y 25 líneas con rutas literales relativas a la raíz
  (`"data/…"`, `"catalogos/…"`, `"doc/…"`, `"scripts/…"`). Entre las dos, 22 de los 35 archivos de `R/`.
- `lib_adquisicion.R` fija `ruta_manifiesto`, `ruta_vintages` y `dir_l0` como constantes del paquete.
- `conjunto_lib.R` lee `SIE_CONJUNTO` y `SIE_SALIDA` del entorno; `sincronizacion_l0_lib.R`, `SIE_L0_STORE`.

**Opciones.**
- **(a) Un argumento `raiz` en cada función,** con un valor por defecto. Es explícito, pero cambia muchas firmas y hay
  que pasarlo por toda la cadena de `paso_*()`.
- **(b) Un resolvedor único de rutas** (por ejemplo, `ruta_siesv("catalogos", …)` y `ruta_siesv("datos", …)`) que
  sabe en qué contexto corre: «repositorio» (la raíz del clon, como hoy) o «cliente» (los catálogos del paquete,
  SV2-04, y los datos en la caché, SV2-05). El contexto se fija con una opción o una variable de entorno, y el
  repositorio la fija en `scripts/paso.R`. Las funciones dejan `here::here()` y las rutas literales y llaman al
  resolvedor; las firmas no cambian.
- **(c) `setwd()` a la raíz al entrar.** Frágil y con efectos sobre la sesión del usuario. Se descarta.

**Recomendación.** (b). El cambio es mecánico y los 17/17 lo vigilan. `here` puede salir de `Imports` si ya no lo usa
ninguna función del paquete; `scripts/` lo puede seguir usando.

**Toca.** SV1-06, SV1-02, SV2-04, SV2-05, ADR-009 (dependencias).

## SV2-07 — `scripts/` (SV1-02 y M2 de la auditoría de la Fase 1)

**Problema.** `planear_d3()` y `capturar_d3()` dependen de dos archivos de `scripts/`. Hay que decidir qué pasa a `R/`
y qué queda como herramienta del repositorio.

**Hechos.**
- `R/captura_d3.R`: `planear_d3()` hace `source("scripts/verificar_l0_rapido.R", local = env)` y lee `env$trabajo`;
  `capturar_d3()` corre `scripts/verificar_l0_fisico.R` con `system2()`. Un paquete instalado no encuentra esas rutas.
- `scripts/verificar_l0_rapido.R` (99 líneas): arma la lista de publicaciones `vista-serie` vigentes y su estado por
  calendario (nivel 1) y por sondeo (nivel 2). Las reglas de estado ya están en `R/verificacion_rapida.R`.
- `scripts/verificar_l0_fisico.R` (121 líneas): por cada fila del manifiesto, comprueba que el archivo exista y que su
  sha256 y su tamaño coincidan; con L0 vacía, sale 0 en modo informativo.
- La guarda de `tests/test-paquete.R` busca `source(`, `library(` y `require(` solo en la columna 0, así que no ve el
  `source()` anidado.
- El cliente necesita verificar su L0 local (SV2-05) y, con SV2-03 (b), sondear el último período del portal.

**Opciones.**
- **(a) La lógica de los dos scripts pasa a funciones de `R/`** (por ejemplo, `plan_raw_rapido()` y
  `verificar_l0_fisico(dir_l0)`). Los scripts quedan como envoltorios de pocas líneas, como `scripts/paso.R`.
  `planear_d3()` y `capturar_d3()` llaman a las funciones. La guarda de `test-paquete.R` se amplía: ningún archivo de
  `R/` nombra `scripts/`.
- **(b) Solo pasa la verificación física.** `planear_d3()` y `capturar_d3()` salen de `R/` a `scripts/`: la captura
  asistida D3 es una herramienta del operador del repositorio, no del cliente. El sondeo del cliente (SV2-03) se
  escribe aparte, sobre `R/verificacion_rapida.R`.
- **(c) No se mueve nada** y la captura D3 queda fuera del cliente. La dependencia de `R/` hacia `scripts/` sigue.

**Recomendación.** (a). Cierra M2 por completo, da al cliente las dos piezas que necesita sin escribirlas dos veces, y
la guarda ampliada impide que la dependencia vuelva. `verificar_l0.R` (verificación en vivo completa),
`materializar_l0.R`, `sincronizar_l0.R`, `importar_registro_l0.R`, `armar_conjunto.R`, `auditoria_mecanica.R` y las
migraciones siguen siendo herramientas del repositorio.

**Toca.** SV1-02, SV1-08 (guardas), M2 de `doc/auditorias/auditoria_independiente_fase1_SIE-sv.md`, ADR-007 (D3).

## SV2-08 — Fallos (SV0-04)

**Problema.** Fijar las clases de condición, los reintentos y la garantía de que nunca se entrega una serie a medias.

**Hechos.**
- Hoy todo fallo es un `stop()` con un mensaje que empieza con «FALLO VISIBLE». No hay clases de condición.
- La captura no reintenta nada. La nota de D3 (2026-11-21) dice que un fallo de captura no se reintenta solo.
- El pipeline escribe cada capa con un `Rscript` aparte; si un paso falla, los anteriores ya escribieron. Con
  `SALIDA=`, escribe en un directorio aparte.

**Clases de condición** (con `structure(class = …)` y `stop()`, sin dependencias nuevas). Todas heredan de
`siesv_error` y conservan el prefijo «FALLO VISIBLE»:
- `siesv_error_captura`: la fuente no respondió, tardó más que el límite o cambió de estructura;
- `siesv_error_validacion`: el catálogo, L2 o L3 no pasan;
- `siesv_error_integridad`: un crudo local no coincide con su sha256;
- `siesv_error_entorno`: falta Chrome, no hay red o la caché no se puede escribir;
- `siesv_error_uso`: serie desconocida, sin reconstrucción local, argumento inválido.

**Garantía de serie completa.** Se reconstruye en un directorio temporal dentro de la caché. Solo si L2 y L3 pasan, el
resultado reemplaza al vigente con un `file.rename()` en el mismo disco y se escribe un archivo testigo con la huella.
`sie_serie()` lee solo una reconstrucción con testigo. Si algo falla, el vigente anterior queda intacto. Un crudo ya
capturado y verificado se conserva con su fila en el registro (L0 inmutable), aunque la reconstrucción falle; el error
lo dice.

**Opciones (reintentos).**
- **(a) Sin reintentos,** como hoy. Un fallo pasajero del portal detiene la actualización entera.
- **(b) Reintentos acotados solo para fallos pasajeros:** el *timeout* de navegación o de `filtrar()` y la pérdida de
  conexión con Chrome. Hasta 2 reintentos (3 intentos en total) por publicación, con una espera fija entre intentos.
  Nunca se reintenta un cambio de estructura (falla la verificación de forma) ni un error de validación. La espera la
  fija Harold; por la latencia medida del portal, la propuesta es 60 s.
- **(c) Como (b), con espera creciente** (por ejemplo, 60 s y 120 s).

**Recomendación.** Clases y garantía como se proponen; (b) para los reintentos. SV0-04 pide reintentos acotados, y (b)
los limita a lo pasajero, de modo que no se vuelven un bucle contra el portal (regla 9).

**Toca.** SV0-04, regla 6 y regla 9 de `CLAUDE.md`, ADR-007 (nota de D3 del 2026-11-21).

## SV2-09 — Pipeline y cliente

**Problema.** El pipeline del repositorio usa el almacén privado y el cliente no lo tiene. Hay que evitar una segunda
copia de la lógica (SV0-01).

**Hechos.**
- Los 13 pasos de `make master` son funciones `paso_*()`. Leen el conjunto con `conjunto_activo()` y escriben con
  `ruta_capa()`; el conjunto y la salida llegan por `SIE_CONJUNTO` y `SIE_SALIDA`.
- Cada paso reverifica el sha256 del crudo que usa (`archivo_l0_vigente()`).
- `tests/test-paquete.R` ya comprueba que cada paso que nombra el `Makefile` es una función del paquete.

**Opciones.**
- **(a) Las mismas funciones, con otra fuente de L0.** El cliente corre los mismos `paso_*()`, en el orden del
  `Makefile`, con el contexto «cliente» (SV2-06): L0 y registro en la caché, conjunto = los *vintages* locales
  vigentes, salida = el directorio temporal de SV2-08. `registrar_descarga()` recibe el destino del registro en vez de
  tener rutas fijas. Una guarda comprueba que la lista de pasos del cliente es la misma que la del objetivo `master`
  del `Makefile`.
- **(b) Una función del cliente que reescribe la cadena** en un solo proceso. Es más simple de leer, pero es una
  segunda copia de la lógica.
- **(c) El cliente llama a `make master` por `system()`.** Necesita `make`, el clon y `Rscript`; en Windows, `make` de
  Rtools tiene fallos conocidos (`doc/entorno_windows.md`).

**Recomendación.** (a). Es la misma lógica con otra fuente de L0, y la comparación de SV2-01 (cliente = pipeline sobre
los mismos crudos) lo prueba. En lugar de cambiar variables de entorno de la sesión del usuario, el contexto se pasa
de forma local y se restaura al salir.

**Toca.** SV0-01, SV1-03, SV1-05, SV2-05, SV2-06, SV2-08.

## SV2-10 — Pruebas y CI

**Problema.** Cómo se prueba la captura sin red y sin la L0 privada, qué corre el CI de Linux y si conviene un control
de `make master` que no dependa de la L0.

**Hechos.**
- El CI corre en `ubuntu-24.04` con R 4.6.1, `renv`, BLAS de referencia y `LANG=C.UTF-8`: validación de catálogos, 456
  pruebas y `check_l0_integrity.R`.
- Los crudos del BCR no se versionan (ADR-008). Una captura en vivo en el CI saldría al portal en cada *push*, contra la
  regla 9.
- «Linux sin `make master` en CI» es un abierto por diseño del cierre de la Fase 1.

**Opciones (captura sin red).**
- **(a) Captura simulada.** La función que obtiene los bytes se inyecta (internamente, `sie_actualizar()` recibe quién
  captura). En las pruebas, un doble devuelve un `.xlsx` sintético, una página de error o un *timeout*. Se prueban el
  registro local, la caché, las clases de error, los reintentos y la garantía de serie completa.
- **(b) Grabar respuestas reales del portal y reproducirlas.** Exigiría versionar crudos del BCR. ADR-008 lo impide.
- **(c) Captura en vivo en el CI.** Contra la regla 9, y frágil por la latencia del portal.

**Opciones (control de `make master` sin L0).**
- **(i) Una L0 sintética** de 11 `.xlsx` generados por código, con la forma de cada publicación (las celdas que leen
  los extractores) y valores inventados. En el CI, `make master CONJUNTO=… SALIDA=…` sobre ella y comparación con los
  sha256 esperados de su L3 sintética. Detecta en Linux cualquier cambio de lógica. No dice nada de los datos reales.
  Costo: escribir los 11 generadores; los sha256 esperados se fijan una vez y se revisan cuando un cambio de lógica
  sea intencional.
- **(ii) Sin control nuevo.** Los 17/17 siguen dependiendo de una corrida con la L0 privada.

**Recomendación.** (a) y (i). (i) no sustituye a los 17/17, pero da al CI de Linux una guarda de la lógica que hoy no
tiene, y sus *fixtures* sirven también a las pruebas del cliente. Si Harold lo prefiere, (i) puede quedar como bloque
opcional al final de la fase.

**Toca.** ADR-008, regla 9 de `CLAUDE.md`, SV1-08, SV1-09, los abiertos por diseño del cierre de la Fase 1.

## SV2-11 — Instalación

**Problema.** Si la Fase 2 sigue con `pkgload::load_all()` o ya instala el paquete.

**Hechos.**
- SV1-05 dejó el pipeline con `load_all()`, sin instalar. SV1-09 dejó `R CMD check` fuera del CI en la Fase 1. La
  instalación con `pak` es del criterio de la Fase 4.
- Un paquete instalado necesita que los catálogos estén en `inst/` (SV2-04) y que `R/` no dependa de `scripts/`
  (SV2-07).
- `tests/` es plano (SV1-08); `R CMD check` espera `tests/testthat/` y daría notas por las carpetas del repositorio que
  no son del paquete.

**Opciones.**
- **(a) Sigue con `load_all()`.** El cliente se carga desde el código fuente. No se prueba que se instale hasta la
  Fase 4.
- **(b) Se instala ya** (`R CMD INSTALL .`) y el cliente se prueba instalado. Adelanta trabajo de la Fase 4
  (`.Rbuildignore`, estructura de pruebas, notas de `R CMD check`).
- **(c) `load_all()` para el pipeline y las pruebas, más una prueba de humo en el CI:** `R CMD INSTALL .` y una llamada
  a `sie_catalogo()` desde el paquete instalado, sin `R CMD check`.

**Recomendación.** (c). Detecta temprano las rutas que solo fallan instalado, sin adelantar `R CMD check` ni la
estructura de pruebas, que siguen en la Fase 4.

**Toca.** SV1-05, SV1-08, SV1-09, SV0-08, SV0-09, SV2-04, SV2-07.

## SV2-12 — Orden de los bloques

**Problema.** El orden de la fase lo decide Harold. Esta es una propuesta.

**Propuesta.**
- **A. Apertura.** Hecho (PR #23).
- **B. Fichas SV2.** Este borrador y la decisión de Harold.
- **C. Pendientes heredados.** La importación del PR #117 de `SIE-el-salvador` cuando se fusione; no bloquea ningún
  otro bloque. M2 se resuelve en D1 (SV2-07).
- **D. Implementación,** en tres partes, cada una en PR propios con los 17/17:
  - **D1. Cimientos sin cambio de comportamiento:** catálogos (SV2-04), raíz explícita (SV2-06) y `scripts/`
    (SV2-07). Tocan el pipeline antes de que exista el cliente.
  - **D2. Caché, registro local y fallos** (SV2-05, SV2-08, SV2-09).
  - **D3. API y captura del cliente** (SV2-02, SV2-03), con sus pruebas y el CI (SV2-10, SV2-11).
- **E. Verificación del criterio,** según la lectura que Harold fije en SV2-01. No se delega.
- **F. Cierre:** registro en el índice de ADR, `CITATION.cff`, revisión independiente y tag con el nombre que elija
  Harold.

**Alternativa.** D sin subdividir, con un solo PR grande. Es más rápido de abrir y más difícil de revisar, y un fallo de
los 17/17 no dice qué parte lo causó.

**Recomendación.** La propuesta, con D en tres partes.

**Toca.** `doc/checklist_sv_fase2.md`, decisión del 2026-12-19 (los 17/17).

## Lo que no es ficha

- La importación del PR #117 de `SIE-el-salvador` ya está decidida (manual, sección 7.3; decisión de Harold del
  2026-12-12). Se hace cuando se fusione, sin tocar la referencia.
- La documentación de usuario es de la Fase 3 (senda). Las funciones exportadas llevan comentarios de uso en el código,
  sin `roxygen2` (SV1-07).
