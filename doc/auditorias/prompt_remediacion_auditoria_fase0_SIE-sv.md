# Prompt para Claude Code — Remediación de la auditoría independiente de la Fase 0 de SIE-sv

**Proyecto:** SIE-sv (`github.com/hsssst00/SIE-sv`).
**Informe que se remedia:** auditoría independiente del cierre de la Fase 0 de SIE-sv, commit auditado `f7bd698` (2026-11-22), con su adenda (M9). El texto completo va en el **Anexo A** y se deposita en el repositorio en el PR-4.
**Hallazgos:** 0 CRÍTICOS; IMPORTANTE I1; MENORES M1–M9.
**Estado de partida verificado:** `origin/main` = `f7bd698` (clon fresco del 2026-11-22, 22:00 -0600). No existe ningún tag en SIE-sv.
**Preparado por:** Claude chat (rol de auditoría y verificación). **Ejecuta:** Claude Code en la PC de Harold (Windows, R 4.6.1). Los PR-1, PR-2 y PR-4 no necesitan L0. El PR-3 tiene una verificación opcional que sí la usa. **Decide, hace commit y fusiona:** Harold.

---

## 0. Cómo trabajar (léelo entero antes de tocar nada)

1. **No hagas commits, ni push, ni tags, ni fusiones.** La delegación de la Fase 0 terminó con su cierre: desde el 2026-11-22 la regla 4 de `CLAUDE.md` rige sin excepciones. Prepara cada PR en su rama, deja los cambios sin commit y detente. Muéstrale a Harold `git status`, `git diff --stat` y el resultado de las verificaciones. Harold revisa, hace commit, abre el PR, espera el CI y fusiona. Recién entonces sigues con el PR siguiente, desde `main` actualizado (`git switch main && git pull --ff-only`).
2. **Las decisiones son de Harold.** El bloque A trae las respuestas que Harold marcó antes de pasarte este prompt. Si una está vacía, no la infieras: salta los pasos que dependen de ella, dilo en tu informe y sigue con lo demás. **No escribas nada rotulado «delegada al agente»**: el hallazgo importante viene de eso.
3. **No se reescribe ningún registro.** Auditorías, registro de cierre, evidencia, actas, ADR y el checklist reciben **notas fechadas**; su texto existente no se edita. Las únicas ediciones de texto existente están dichas explícitamente, con su «antes» y su «después», y son de archivos de estado o de comentarios (`README.md`, `CLAUDE.md`, el encabezado y «Estado general» del índice de ADR, el título de la senda, la cabecera del `Makefile`, comentarios de `scripts/bootstrap_renv.R` y de una prueba) o de código (PR-3).
4. **Fechas y marcadores.** Donde dice `AAAA-MM-DD`, pon la fecha del día en que preparas el cambio. Donde dice `<commit>`, `<run>` o `<… según An>`, pon el valor real o la respuesta de Harold, verificados. Nunca dejes un marcador sin reemplazar en un archivo.
5. **Anclas.** Cada inserción se ancla en un texto exacto. Se verificó que cada ancla aparece una sola vez en `f7bd698`. Los números de línea son solo de referencia. Si un ancla no aparece exactamente una vez, detente y repórtalo.
6. **Prohibido en esta remediación:**
   - tocar `data/`, cualquier archivo de `catalogos/` salvo `catalogos/README.md`, `doc/historico/`, `doc/evidencia_verificacion_sv_fase0.md` y `renv.lock`;
   - correr `make master` sin `CONJUNTO` y `SALIDA` (reescribe la L3 vigente), `make sincronizar-l0` o `make materializar-l0`;
   - cambiar la línea `**Estado:**` de cualquier ADR o su celda del índice, salvo ADR-008 si A5 = (b);
   - cambiar `Package:` en `DESCRIPTION` o el nombre de `SIE-el-salvador.Rproj` (se decide en la Fase 1, con `siesv`);
   - mover, crear o borrar tags; `push --force`;
   - introducir otro lenguaje que no sea R (regla 5).
7. **Pruebas en Windows:** `Rscript -e "testthat::test_dir('tests')"`, no `make test` (`doc/entorno_windows.md`).
8. **Guardas de `tests/test-adr-indice.R`:**
   - dentro de la sección `## Cierre de Fase 0 de SIE-sv (2026-11-22)` de `doc/adr/README.md`, no escribas ninguna cadena con forma `vX.Y.Z-fase0` ni `vX.Y.Z-sv-fase0`, y no agregues encabezados `## `: las notas van con `### `;
   - en `CLAUDE.md` y `README.md`, la frase «Fase 0 de SIE-sv cerrada» se conserva sin un punto en medio, y ninguna frase nueva dice «Fase 0 de SIE-sv» y «en curso».
9. **Si algo no coincide con lo que este prompt da por verificado** (un texto «antes», un conteo, un sha256), detente en ese punto y repórtalo. No ajustes el prompt por tu cuenta.

### Paso 0 — Comprobar el punto de partida

```bash
git fetch origin && git switch main && git pull --ff-only
git log -1 --format='%H %s'      # esperado: f7bd6985b03cf4ceb645f136b773a348df003b78 Merge pull request #9 …
git status --short               # esperado: vacío
git tag -l                       # esperado: vacío
Rscript -e "testthat::test_dir('tests')"   # anota PASS, FAIL y SKIP: es la base
```

Si `main` ya no está en `f7bd698`, detente: Harold debe regenerar o confirmar este prompt. Sobre la base: en Linux, la auditoría obtuvo 565 PASS / 0 FAIL / 0 SKIP, o 561 PASS / 1 SKIP cuando falla la sonda de X-13 (M9). En Windows la cifra puede variar; lo que importa es FAIL = 0.

---

## A. Decisiones de Harold (las marca Harold antes de pasar el prompt)

> **Harold:** marca una opción por pregunta con `[x]`. Lo que quede sin marcar, Claude Code lo salta.

**A1 · I1 — La senda y el criterio de cierre.** `doc/senda_sie_sv.md` dice «Propuesta del agente […]. Se puede reabrir», y contiene el criterio de la Fase 0 que el registro declara SATISFECHO.
- [x] (a) Adopto la senda v0.1 tal como está: el propósito, las cinco fases con sus criterios y lo que queda fuera de alcance. *Recomendada si no quieres cambiar nada.*
- [ ] (b) Adopto solo el criterio de cierre de la Fase 0. Las Fases 1 a 4 siguen como propuesta; adopto el criterio de cada una antes de abrirla.
- [ ] (c) Adopto con estos cambios (texto exacto de cada criterio cambiado): ____________________________________________
  *Si el cambio toca el criterio de la Fase 0, Claude Code se detiene antes del PR-1: el cierre necesita otra revisión.*

**A2 · I1 — Los ocho detalles de «Detalles fijados por el agente»** (`doc/metodologia/decisiones_sv_fase0.md`). Seis son del bloque A (nombre del repositorio y del paquete, momento de la copia, copia sin tags, visibilidad pública, fases de la senda y `libnode-dev` en el CI), uno es de C2 (predecesoras en `02_metodologias`, recorte de `series_afectadas` en seis rupturas y nombre del almacén) y uno de C (regla de importación).
- [x] (a) Los adopto tal como están.
- [ ] (b) Los adopto, salvo: ____________________________________ (los que no adoptes quedan reabiertos; esta remediación no cambia nada por ellos)

**A3 · I1 — Las fichas F8-01..F8-09**, que `decisiones_sv_fase0.md` cita como base de las SV0 y que no están en ningún repositorio.
- [x] (a) No existen por escrito fuera del chat. Que quede dicho, y que la tabla de SV0 es el único registro.
- [ ] (b) Las tengo y te paso su texto, pegado debajo de este bloque. Claude Code lo versiona tal cual en `doc/metodologia/fichas_f8_sie-el-salvador.md`.

**A4 · I1 — Delegaciones futuras.** La regla 4 ya pide registrar antes de usar y nombrar las fichas.
- [x] (a) Agregar que un bloque nuevo del checklist queda fuera de una delegación hasta que se registre, y que lo fijado antes de registrar una delegación se pregunta. *Recomendada.*
- [ ] (b) No escribir nada más.

**A5 · M2 — ADR-008 en SIE-sv.** Su único tramo abierto es la condición de CEPAL sobre obras derivadas, y CEPAL salió del catálogo con ADR-012.
- [ ] (a) Mantener «Parcial», con una nota que explique por qué. *Recomendada: no cambia nada y deja la condición viva si CEPAL vuelve.*
- [x] (b) Cerrar ADR-008 para SIE-sv: enmienda, línea `**Estado:**` nueva y su celda del índice.

**A6 · M5 — `yaml` en `Imports`.** Nadie lo usa desde el bloque B1. Seguiría en `renv.lock` como dependencia de `htmlwidgets` y `usethis` (verificado: `renv::status()` queda sin problemas sin él en `DESCRIPTION`).
- [x] (a) Sacarlo de `DESCRIPTION` y de `scripts/bootstrap_renv.R`. `renv.lock` no cambia.
- [ ] (b) Mantenerlo y corregir el comentario que lo justifica.

**A7 · M8 — Locale.** Con locale POSIX, `make master` se detiene a mitad de L3 con un mensaje que culpa al catálogo.
- [x] (a) Guarda al comienzo de `make master` y en `es_unidad_indice()`, con su prueba (Anexo B), `LANG: C.UTF-8` en el CI y una línea en el `README.md` y en el manual. *Recomendada: se probó en Linux, ver PR-3.*
- [ ] (b) Solo documentarlo (CI, `README.md` y manual), sin tocar código.
- [ ] (c) Dejarlo para la Fase 1, cuando el código pase a `siesv`.

**A8 · Ruta del tag** (el registro deja `v0.1.0-fase0` propuesto; CI #32 en verde sobre `f7bd698`).
- [x] (a) `v0.1.0-fase0` sobre el merge del PR-1, que ya contiene la adopción de I1; el resto de la remediación va a `v0.1.1-fase0`. *Recomendada: la auditoría pide cerrar I1 antes del tag.*
- [ ] (b) `v0.1.0-fase0` sobre `f7bd698` ya, y toda la remediación a `v0.1.1-fase0`.

> *Texto de las fichas F8 (solo si A3 = b):*
>
> ____________________________________________

---

## PR-1 · `remediacion-sv-f0/decisiones` — I1 y M1

Depende de A1, A2, A3 y A4. Las partes de M1 (1.2-c, 1.3-c y 1.4) no dependen de ninguna decisión.

### 1.1 · I1 — Adopción en la senda (A1)

Archivo `doc/senda_sie_sv.md`.

1. Título, edición explícita:
   - Antes: `# Senda de SIE-sv (v0.1, 2026-11-22)`
   - Después: `# Senda de SIE-sv (v0.2, 2026-11-22; enmendada AAAA-MM-DD)`
2. Ancla, segunda línea del aviso inicial:
```
> como en `SIE-el-salvador`: sección «Cierre de Fase N de SIE-sv» en el índice de ADR, revisión independiente y tag.
```
   Inserta inmediatamente después, como parte del mismo bloque citado:
```
>
> **v0.2 (AAAA-MM-DD).** Harold adoptó <esta senda | el criterio de cierre de la Fase 0 | esta senda con cambios, según A1>:
> ver «Adopción», al final. El párrafo de arriba se conserva sin editar.
```
3. Al final del archivo (hoy termina en `(SV0-08).`), agrega, con una línea en blanco antes, **una** de estas versiones según A1:

   Si A1 = (a):
```
## Adopción (AAAA-MM-DD, Harold; auditoría independiente de la Fase 0 de SIE-sv, hallazgo I1)

Harold adopta esta senda tal como la escribió el agente el 2026-11-22: el propósito, las cinco fases con sus criterios
de cierre y lo que queda fuera de alcance. Deja de ser una propuesta que se puede reabrir. Un cambio posterior entra
como nota fechada. Las tres lecturas del criterio de la Fase 0 que fija el registro de cierre (`doc/adr/README.md`)
son de Harold desde el 2026-11-22; con esta nota, también lo es el criterio que leen.
```
   Si A1 = (b):
```
## Adopción (AAAA-MM-DD, Harold; auditoría independiente de la Fase 0 de SIE-sv, hallazgo I1)

Harold adopta el criterio de cierre de la Fase 0 tal como está escrito en la tabla de arriba. Deja de ser una
propuesta que se puede reabrir. Las Fases 1 a 4 siguen como propuesta del agente: Harold adopta el criterio de cada
una antes de abrirla. Las tres lecturas del criterio de la Fase 0 que fija el registro de cierre (`doc/adr/README.md`)
son de Harold desde el 2026-11-22; con esta nota, también lo es el criterio que leen.
```
   Si A1 = (c): la versión (a), con una frase más antes de «Las tres lecturas»: `Cambios: <texto exacto de A1 (c)>.` Si los cambios tocan el criterio de la Fase 0, no hagas este PR: detente.

### 1.2 · I1 y M1 — Notas en el registro de decisiones

Archivo `doc/metodologia/decisiones_sv_fase0.md`. Al final del archivo (hoy termina en `` `series_afectadas` en lugar de borrar las rupturas mixtas; el nombre del almacén es `SIE-sv-L0`. ``), agrega, en este orden:

a. Solo si A2 está marcada:
```

## Adopción de los detalles de los bloques A y C2 (AAAA-MM-DD, Harold; auditoría independiente de la Fase 0 de SIE-sv, hallazgo I1)

La sección anterior reúne ocho puntos bajo «delegada al agente». Seis son de la apertura (bloque A): nombre del
repositorio y del paquete, momento de la copia, copia sin tags, visibilidad, fases de la senda y `libnode-dev` en el
CI. Uno es de C2: predecesoras en `02_metodologias`, recorte de `series_afectadas` en seis rupturas y nombre del
almacén. Solo la regla de importación es del bloque C. La delegación de la Fase 0 se registró en `CLAUDE.md` en el
PR #5 (`723a443`), nombraba los bloques B y C, y ya se había usado en los PR #1 a #3. Harold adopta los ocho
<tal como están | salvo …, que quedan reabiertos, según A2>. Los adoptados dejan de ser decisiones delegadas. La senda
se adopta aparte (`doc/senda_sie_sv.md`, «Adopción»).
```
b. Siempre que A3 esté marcada:
```

**Nota (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo I1).** El primer párrafo cita «las
fichas F8-01..F8-09 de `SIE-el-salvador`». <A3 (a): Esas fichas no se versionaron en ningún repositorio: Harold las
vio en el chat. La tabla de arriba es el único registro de las decisiones; las opciones que no se eligieron no
constan. | A3 (b): Se versionaron el AAAA-MM-DD en `doc/metodologia/fichas_f8_sie-el-salvador.md`, con el texto que
entregó Harold.>
```
c. Siempre:
```

**Nota de fechas (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M1).** «Decisiones de Harold
del 2026-11-22»: el commit que las registra, `aa8089f`, es del 2026-11-21 22:53 -0600 (2026-11-22 04:53 UTC). La fecha
del texto es la UTC. La fecha verificable es la del commit.
```
En b, deja solo la alternativa marcada en A3, sin los signos `< >`.

### 1.3 · I1 y M1 — Notas en el registro de cierre

Archivo `doc/adr/README.md`. Ancla, última línea del archivo:
```
fecha 2026-11-22. La revisión independiente en `doc/auditorias/` y el tag quedan a cargo de Harold.
```
Agrega al final, en este orden. La segunda subsección va solo si A1 y A2 están marcadas.
```

### Nota de corrección (AAAA-MM-DD) — auditoría independiente de la Fase 0 de SIE-sv, hallazgo I1

La viñeta «Decisiones» dice que la sección «Detalles fijados por el agente» de `decisiones_sv_fase0.md` guarda los
detalles de ejecución de los bloques B y C. No es así: de sus ocho puntos, seis son del bloque A, uno de C2 y uno de
C. Los rótulos de B y C están en `doc/checklist_sv_fase0.md`. La delegación se registró en `CLAUDE.md` en el PR #5
y ya se había usado en los PR #1 a #3. El texto de arriba se conserva sin editar.

### Adopción del criterio y de los detalles delegados (AAAA-MM-DD) — auditoría independiente de la Fase 0 de SIE-sv, hallazgo I1

Harold adopta <la senda v0.1 | el criterio de cierre de la Fase 0, según A1> (`doc/senda_sie_sv.md`, «Adopción», v0.2)
y los detalles de los bloques A y C2 (`doc/metodologia/decisiones_sv_fase0.md`, sección del AAAA-MM-DD)<, salvo …,
según A2>. El criterio que este registro declara SATISFECHO deja de ser una propuesta del agente que se puede reabrir.

### Nota de fechas (AAAA-MM-DD) — auditoría independiente de la Fase 0 de SIE-sv, hallazgo M1

`7cbca83` es del 2026-11-21 21:59:43 -0600; `aa8089f` y `d172a53`, del 2026-11-21 a las 22:53 y 22:59 -0600. ADR-011,
el registro de decisiones, el comentario de `libnode-dev` en `ci.yml` y la cabecera de
`doc/historico/cierres_SIE-el-salvador.md` los fechan el 2026-11-22, que es la fecha UTC. La fecha verificable es la
del commit. El texto de arriba se conserva sin editar.
```

### 1.4 · M1 — Nota de fechas en ADR-011

Archivo `doc/adr/ADR-011-origen-y-alcance-sie-sv.md`. Ancla, última línea:
```
`materializar-l0` y `sincronizar-l0` avisan (no fallan) de 18 archivos sin fila en el manifiesto. Ese aviso es esperado.
```
Agrega al final, con una línea en blanco antes. No cambies la línea `**Estado:** Cerrado`.
```
## Nota de fechas (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M1)

«Fecha: 2026-11-22» y «en el commit `7cbca83` (2026-11-22)» son fechas UTC. En la hora del proyecto (-0600), `7cbca83`
es del 2026-11-21 21:59:43, y este ADR se registró el 2026-11-21 a las 22:53 (`aa8089f`). La fecha verificable es la
del commit.
```

### 1.5 · I1 — Bloques nuevos en la regla 4 (solo si A4 = a)

Archivo `CLAUDE.md`. Ancla, última línea del párrafo de delegaciones de la regla 4:
```
   ahí la regla 4 rige sin excepciones.
```
Inserta después una línea en blanco y este párrafo, indentado con tres espacios, sin tocar la línea `5. **El stack es R, cerrado (ADR-009).**` que sigue:
```
   **Bloques nuevos (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo I1).** Una delegación
   cubre solo los bloques o fichas que nombra al registrarse. Un bloque que se agrega después al checklist (como C2
   en la Fase 0) queda fuera hasta que se registre aquí. Lo que haga falta fijar antes de registrar una delegación
   se pregunta.
```

### 1.6 · I1 — Fichas F8 (solo si A3 = b)

Crea `doc/metodologia/fichas_f8_sie-el-salvador.md` con este encabezado y, debajo, el texto que Harold pegó en el bloque A, **tal cual**, sin corregirlo:
```
# Fichas F8-01..F8-09 (redactadas para `SIE-el-salvador`, decididas el 2026-11-22)

> Versionadas el AAAA-MM-DD por la auditoría independiente de la Fase 0 de SIE-sv (hallazgo I1), con el texto que
> entregó Harold. Las decisiones están en `decisiones_sv_fase0.md` como SV0-01..SV0-09.

```
Si el texto pegado está vacío o no trae las nueve fichas, no crees el archivo y dilo.

### Verificación del PR-1

```bash
Rscript -e "testthat::test_dir('tests')"     # esperado: FAIL 0; PASS y SKIP iguales a la base (o con el SKIP de M9)
grep -n 'AAAA-MM-DD\|<commit>\|según A[0-9]\|<A3\|<esta senda\|<la senda\|<tal como' CLAUDE.md doc/senda_sie_sv.md \
  doc/adr/README.md doc/adr/ADR-011-origen-y-alcance-sie-sv.md doc/metodologia/decisiones_sv_fase0.md   # esperado: nada
grep -n 'v[0-9]*\.[0-9]*\.[0-9]*-\(sv-\)\?fase0' doc/adr/README.md   # esperado: solo las dos líneas que ya existían
git diff --stat   # esperado: senda, decisiones_sv_fase0.md, doc/adr/README.md, ADR-011 y, según lo marcado, CLAUDE.md (A4) y fichas_f8 (A3 = b)
```
Mensaje de commit sugerido para Harold: `Remediación SIE-sv F0 (I1, M1): adopción del criterio y de los detalles delegados; notas de fechas`.

**Después del merge del PR-1, si A8 = (a):** Harold confirma el CI verde sobre el merge y crea el tag anotado `v0.1.0-fase0` con un mensaje como: «Cierre de la Fase 0 de SIE-sv: criterio de la senda SATISFECHO, adoptado por Harold (senda v0.2). Incluye la adopción de I1 de la auditoría independiente. CI verde: run <run>.» Claude Code no crea el tag.

---

## PR-2 · `remediacion-sv-f0/registros` — M2, M3, M4, M5, M6 y M7

### 2.1 · M2 — Índice de ADR

Archivo `doc/adr/README.md`.

1. Encabezado (línea 5), edición explícita:
   - Antes: `— ver ADR-009 y ADR-010.`
   - Después: `— ver ADR-009 y ADR-010. ADR-011 y ADR-012 son propios de SIE-sv. La «senda metodológica» que cita este párrafo es la heredada (\`doc/historico/senda_metodologica.md\`).`
2. «Estado general» (línea 27), edición explícita de su primera frase:
   - Antes: `**Estado general:** nueve de diez ADR cerrados. Solo ADR-008 queda parcial.`
   - Después, si A5 = (a): `**Estado general (SIE-sv, AAAA-MM-DD):** once de doce ADR cerrados. Solo ADR-008 queda parcial, y su único tramo abierto es la condición de CEPAL sobre obras derivadas; CEPAL salió del catálogo con ADR-012. **Historia heredada de \`SIE-el-salvador\`:** nueve de diez ADR cerrados. Solo ADR-008 quedaba parcial.`
   - Después, si A5 = (b): `**Estado general (SIE-sv, AAAA-MM-DD):** doce de doce ADR cerrados; ADR-008 se cerró para SIE-sv el AAAA-MM-DD (enmienda en el propio ADR). **Historia heredada de \`SIE-el-salvador\`:** nueve de diez ADR cerrados. Solo ADR-008 quedaba parcial.`
3. Ancla (línea 36):
```
las predictoras en ADR-010. Los diez siguen con el mismo estado.
```
   Inserta después, con una línea en blanco antes, y antes de `## Historia heredada de SIE-el-salvador`:
```
**Nota de SIE-sv (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M2).** Los tres párrafos
anteriores son la historia de `SIE-el-salvador` hasta el 2026-11-19. En SIE-sv, FMI, FRED, Banco Mundial y CBO
salieron en el bloque B2 (ADR-011), y MH, SECMCA, ISSS, CEPAL y BID con ADR-012. SIE-sv no consume ninguna API
(ADR-012): el disparador de ADR-009 sobre clientes de API externa no tiene objeto mientras ADR-012 rija. «Los diez»
son ADR-001 a ADR-010; ADR-011 y ADR-012 se agregaron el 2026-11-22.
```

### 2.2 · M2 y M4 — Nota en ADR-007

Archivo `doc/adr/ADR-007-politica-vintages.md`. Al final del archivo (hoy termina en `y el reintento de una captura que ya falló.` y una línea en blanco), agrega:
```

## Nota de SIE-sv (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgos M2 y M4)

**Excepción B2.** El 2026-11-22, Harold decidió borrar del registro de SIE-sv las 18 filas de FRED, FMI, BM y CBO del
manifiesto y de `08_vintages.csv`. Es una excepción explícita a la inmutabilidad del registro de L0 que fija este ADR.
Está registrada en ADR-011 (nota del 2026-11-22) y en la regla 1 de `CLAUDE.md`. Los archivos siguen en el almacén de
`SIE-el-salvador` y en el historial de git.

**Código que salió.** Este ADR cita `catalogos/01_publicaciones/FMI.QNEA.yaml`, `FRED.INDICADORES_MENSUALES_EEUU.yaml`,
`eval_lib.R` y `tests/test-evaluacion.R`. En SIE-sv no existen: salieron en los bloques B1 y B2 de la Fase 0 y siguen
en `SIE-el-salvador`. Las notas que los citan se conservan sin editar.
```

### 2.3 · M2 y M4 — Nota en ADR-008 (A5)

Archivo `doc/adr/ADR-008-licencias.md`. Ancla, última línea:
```
reservados no cambia: GDPC1 y CPIAUCSL son series de BEA y BLS. No cambia el estado del ADR.
```
Agrega al final, con una línea en blanco antes:
```
## Nota de SIE-sv (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgos M2 y M4)

<PÁRRAFO DE ESTADO, según A5>

**Aviso de FRED.** La nota del 2026-10-23 dice que el `README.md` lleva el aviso de no-aval de FRED. El `README.md` de
SIE-sv no lo lleva, porque SIE-sv ya no usa FRED. Si FRED volviera, el aviso vuelve con él.

**Código que salió.** Este ADR cita `src/adquisicion/fred.R` y `01_publicaciones/CEPAL.CEPALSTAT.yaml`. En SIE-sv no
existen; siguen en `SIE-el-salvador`.
```
Párrafo de estado, si A5 = (a):
```
**Estado en SIE-sv.** La enmienda del 2026-10-19 dice que este ADR sigue «Parcial» solo por la condición de CEPAL
sobre obras derivadas. CEPAL salió del catálogo de SIE-sv con ADR-012 (2026-11-22), junto con MH, SECMCA, ISSS y BID;
FMI, FRED, Banco Mundial y CBO salieron antes, en el bloque B2. Harold decidió mantener el estado «Parcial»: la
condición vuelve a aplicar si una serie de CEPAL se propone para SIE-sv.
```
Párrafo de estado, si A5 = (b):
```
**Cierre en SIE-sv (decisión de Harold, AAAA-MM-DD).** La enmienda del 2026-10-19 dice que este ADR sigue «Parcial»
solo por la condición de CEPAL sobre obras derivadas. CEPAL salió del catálogo de SIE-sv con ADR-012 (2026-11-22),
junto con MH, SECMCA, ISSS y BID; FMI, FRED, Banco Mundial y CBO salieron antes, en el bloque B2. En SIE-sv no queda
ningún tramo abierto. Si una serie de CEPAL se propone, la condición sobre obras derivadas se resuelve antes de
admitirla, como fijó la enmienda del 2026-10-19.
```
Si A5 = (b), además:
- línea `**Estado:**` de ADR-008 (línea 3), reemplazo completo, con su celda del índice **idéntica**:
  `**Estado:** Cerrado — en SIE-sv no queda ningún tramo abierto (nota del AAAA-MM-DD). La condición de CEPAL sobre obras derivadas aplica si una serie de CEPAL se propone para SIE-sv. Estado por fuente en las enmiendas.`
- en `doc/adr/README.md`, la celda Estado de la fila `[008]` pasa a ser el mismo texto, sin `**Estado:** `;
- en `doc/adr/README.md`, al final del archivo (después de lo que agregó el PR-1), una subsección: `### ADR-008 (AAAA-MM-DD) — auditoría independiente de la Fase 0 de SIE-sv, hallazgo M2` con el texto `«Lo que queda abierto» dice que ADR-008 sigue «Parcial». Desde el AAAA-MM-DD está cerrado para SIE-sv (nota en el propio ADR). El texto de arriba se conserva sin editar.`

### 2.4 · M4 — Notas en ADR-009 y ADR-010

1. `doc/adr/ADR-009-stack-tecnologico.md`. Ancla, última línea: `` se queda en `renv.lock`, porque `gh` (que llega por `polite` y `usethis`) lo importa. `` Agrega después, con una línea en blanco antes:
```
**Código que salió (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M4).** Las menciones de
`src/analisis/`, `src/evaluacion/`, `eval_lib.R` y `catalogos/06_modelos` en las notas de arriba son historia: ese
código y ese catálogo salieron en el bloque B1 y siguen en `SIE-el-salvador`.
```
2. `doc/adr/ADR-010-transformaciones-l3-predictores.md`. Ancla, última línea: `` `estacionariedad.R` no se modifica. `` Agrega después, con una línea en blanco antes:
```
## Nota de SIE-sv (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M4)

ADR-011 declara vigente este ADR para las familias de la v1. Lo que aquí se refiere a las pruebas de estacionariedad y
HEGY (`src/analisis/estacionariedad.R`, `estacionariedad_reglas.R`, `hegy.R` y `hegy_reglas.R`) es historia: ese
código salió de SIE-sv en el bloque B1 de la Fase 0 y sigue en `SIE-el-salvador`. Lo demás sigue vigente según
ADR-011.
```

### 2.5 · M6 — Nota en ADR-011 sobre las rutas de los ADR históricos

Archivo `doc/adr/ADR-011-origen-y-alcance-sie-sv.md`. Al final (después de la nota que agregó el 1.4), agrega:
```

## Nota (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M6)

La tabla «Herencia» dice que los ADR históricos no se editan. El PR #5 (`723a443`) cambió en ADR-002, que esa tabla
declara histórico, tres rutas a documentos movidos a `doc/historico/`, y una en ADR-004. Fueron solo rutas; el
contenido no cambió. Desde esta nota, una ruta que cambie en un ADR histórico se registra aquí.
```
Comprueba antes, con `git diff 723a443^ 723a443 -- doc/adr/ADR-002-horizonte-y-diseno.md doc/adr/ADR-004-shock-2020.md`, que son tres líneas en ADR-002 y una en ADR-004, y que todas cambian solo `doc/…` por `doc/historico/…`.

### 2.6 · M3 y M7 — `CLAUDE.md` y `README.md`

1. `CLAUDE.md`. Ancla: `## Consideraciones sobre fuentes de datos`. Inserta después del encabezado, con una línea en blanco antes y otra después:
```
> **Nota (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M3).** MH salió del catálogo con
> ADR-012. Lo que sigue queda como antecedente para cuando se evalúe una fuente de `doc/pendientes_fuentes.md`.
```
2. Tag propuesto. **Solo si `git tag -l v0.1.0-fase0` está vacío** (si A8 = a y el tag ya existe, no toques estas líneas y dilo):
   - `README.md`, línea 13: `` (separación; tag `v0.1.0-fase0`) `` → `` (separación; tag `v0.1.0-fase0` propuesto) ``
   - `CLAUDE.md`, línea 15: el mismo cambio.
3. `README.md`, línea 55, edición explícita:
   - Antes: ``Es un borrador heredado de la Fase 7 de `SIE-el-salvador`.``
   - Después: ``Es un borrador de la Fase 0 de SIE-sv, reescrito desde el de la Fase 7 de `SIE-el-salvador`.``

### 2.7 · M3 y M4 — Notas en `catalogos/README.md`

1. Sección `01_publicaciones/`. Ancla, dos líneas seguidas:
```
`cobertura_temporal`, `condiciones_uso` (ADR-008 — pendiente para fuentes distintas de BCR),
`notas`.
```
   Inserta después, con una línea en blanco antes:
```
**Nota de SIE-sv (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgos M3 y M4).** Desde ADR-012
quedan 20 fichas. Algunas nombran en `notas` una publicación predecesora que salió del catálogo (por ejemplo,
`BCR.IPP` cita `BCR.IPRI.BASE_1990`): esas publicaciones están en `doc/pendientes_fuentes.md`, y sus fichas completas,
en `SIE-el-salvador`. El campo `condiciones_uso` conserva el texto de agosto de 2026: las 18 fichas del BCR dicen «En
gestión» con corte el 2026-10-12, y la de UT, «No verificado». El estado vigente por fuente es la línea **Estado:** de
ADR-008: el corte del BCR venció sin pronunciamiento (default conservador) y UT quedó resuelta el 2026-09-16.
```
   Comprueba antes que 18 fichas `BCR.*` dicen `fecha de corte 2026-10-12` en `condiciones_uso` y que la de UT empieza con `No verificado`.
2. Sección `04_transformaciones.csv`. Ancla: `` `valor_insumo` exactamente (ver `notas` de cada fila para el porqué). `` Inserta después, con una línea en blanco antes:
```
**Nota de SIE-sv (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M4).** `l3_escenarios.R` y
`extraer_escenarios.R` ya no existen (bloque B2). Las 11 filas que quedan tienen `script_path`
`src/transformacion/l3_pib_objetivo.R` (T001 y T002) o `src/transformacion/l3_predictores.R` (T003 a T011).
```
3. Sección `05_series_master.csv`. Ancla: `` desciende la serie, vía `transf_id` → `04_transformaciones.csv` → `series_insumo`. `` Inserta después, con una línea en blanco antes:
```
**Nota de SIE-sv (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M3).** «Matriz de modelado» y
«motor de evaluación» describen el uso que tenía `SIE-el-salvador`. En SIE-sv, las 19 filas son las 18 series de L3 de
la v1 (SV0-02) y un insumo intermedio (`PIB.NSA.CONCAT.Q`); los roles conservan sus nombres. La nota de B2 de abajo
vale para las dos notas que le siguen (F6-18 y F6-10): las dos son históricas, y «Hoy es una» se refiere a
`SIE-el-salvador` antes de la separación.
```

### 2.8 · M3, M4 y M5 — Comentarios, `Makefile` y dependencias

1. `Makefile`, líneas 2 y 3, edición explícita:
   - Antes:
```
# Muchos objetivos aún no tienen script real detrás — se implementan en la fase
# correspondiente de la senda metodológica (§4), no antes.
```
   - Después:
```
# Cada objetivo tiene su orden detrás. Los de pronósticos salieron en la Fase 0 de SIE-sv (ADR-011).
```
2. `scripts/bootstrap_renv.R`:
   - Línea 52: `# estos 16 paquetes se fijan por ADR-009 antes de que exista codigo que los` → `# estos paquetes se fijan por ADR-009 antes de que exista codigo que los`
   - Línea 24: `"xml2",         # lectura del XML interno de un .xlsx en verificar_fuente_celda.R` → `"xml2",         # declarado en ADR-009; hoy ningun script lo usa (auditoria de la Fase 0 de SIE-sv, M5)`
   - Si A6 = (a), reemplaza este bloque exacto (seis líneas, de `"stringr"` a `)`):
```
  "stringr",      # calendario_bcr_extraer.R
  # Agregados el 2026-09-29 (remediacion de la auditoria independiente de Fase 4). Mismo patron:
  # `paquetes` es la lista de la que sale el lockfile, no DESCRIPTION, y estos tres faltaban aqui.
  # SIE-sv (2026-11-22, ADR-011): fabletools y MCS salieron con el codigo de pronosticos; queda yaml.
  "yaml"          # Import desde 0c1fd00 (F4-12, nota de ADR-009): motor_backtesting.R, test-catalogo-modelos.R.
                  # Hoy sobrevive como transitiva de pointblank/knitr/rmarkdown; no se deja a esa suerte.
)
```
     por:
```
  "stringr"       # calendario_bcr_extraer.R
  # SIE-sv: fabletools y MCS salieron con el codigo de pronosticos (2026-11-22, ADR-011), y yaml el AAAA-MM-DD
  # (auditoria independiente de la Fase 0 de SIE-sv, M5): sus unicos usuarios eran motor_backtesting.R,
  # correr_fase6.R, tablas_informe_fase6.R y test-catalogo-modelos.R. Sigue en renv.lock como dependencia de
  # htmlwidgets y usethis.
)
```
     Y en `DESCRIPTION`: borra la línea `    yaml` y cambia `    stringr,` por `    stringr`. Se probó: el vector `paquetes` queda con 13 nombres y parsea; `renv::status()` queda sin problemas.
   - Si A6 = (b), reemplaza solo las dos líneas de `"yaml"`:
```
  "yaml"          # Declarado en ADR-009 (F4-12). Desde el bloque B1 de la Fase 0 de SIE-sv ningun script lo usa;
                  # sigue como transitiva de htmlwidgets y usethis.
```
3. `tests/test-integridad-referencial.R`, línea 21, edición explícita (solo comentario):
   - Antes: `# está en Imports (F4-12, nota de ADR-009) y la usa tests/test-catalogo-modelos.R.`
   - Después, si A6 = (a): `# estuvo en Imports (F4-12) para tests/test-catalogo-modelos.R, que salió en la Fase 0 de SIE-sv (B1).`
   - Después, si A6 = (b): `# está en Imports (F4-12); su usuario, tests/test-catalogo-modelos.R, salió en la Fase 0 de SIE-sv (B1).`

### 2.9 · M4 — Nota en el calendario

Archivo `doc/calendario_divulgacion_bcr.md`. Ancla: `` `BCR.SPNF_VIGENTE.yaml`). `` Inserta después, con una línea en blanco antes:
```
*Nota (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M4):* `BCR.SPNF_SERIE_1994_2025.yaml`
salió del catálogo con ADR-012; la publicación está en `doc/pendientes_fuentes.md` y su ficha, en `SIE-el-salvador`.
```

### 2.10 · M6 y M7 — Notas en el checklist C

Archivo `doc/checklist_sv_fase0.md`.
1. Ancla: `  Delegada al agente; se puede reabrir.` (fin del primer ítem de C). Inserta inmediatamente después, como continuación del ítem:
```
  **Nota (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M6):** los 90 blobs son idénticos a
  los de `7cbca83`; git registra 89 renombres al 100 % y una copia (`doc/historico/auditorias/README.md`, cuyo
  original se reescribió en su lugar). `README_SIE-el-salvador.md` y `CLAUDE_SIE-el-salvador.md` son las versiones del
  PR #1 (`aa8089f`), no las de `7cbca83`: el `README` perdió su título original («Sistema de Información Estadística y
  modelos de proyección del PIB trimestral de El Salvador») y los dos llevan un aviso que dice «Fase 0 de SIE-sv
  abierta». El contenido de `7cbca83` está en el historial de git. Los archivos de `doc/historico/` no se editan.
```
2. Ancla: `` `CONTRIBUTING.md`. `` (fin del ítem de reescritura). Inserta inmediatamente después:
```
  **Nota (AAAA-MM-DD, auditoría independiente de la Fase 0 de SIE-sv, hallazgo M7):** la regla 3 también cambió, de
  `L1`–`L4` a `L1`–`L3`, y la regla 7 cambió la ruta de la senda heredada.
```
Comprueba antes, con `git show 7cbca83:CLAUDE.md`, el texto viejo de las reglas 3 y 7, y en `git show 7cbca83:README.md | head -1` el título que se cita.

### Verificación del PR-2

```bash
Rscript -e "testthat::test_dir('tests')"     # FAIL 0; mismos PASS y SKIP que en el PR-1
Rscript -e "renv::status()"                  # esperado: sin problemas (importa si A6 = a)
grep -rn 'AAAA-MM-DD\|según A[0-9]\|<PÁRRAFO' README.md CLAUDE.md DESCRIPTION Makefile catalogos/README.md \
  doc/adr/ doc/calendario_divulgacion_bcr.md doc/checklist_sv_fase0.md scripts/bootstrap_renv.R \
  tests/test-integridad-referencial.R      # esperado: nada
Rscript scripts/auditoria_mecanica.R         # esperado: ADR 12/12 OK
git diff --stat   # nada en data/, doc/historico/, renv.lock ni en catalogos/ salvo catalogos/README.md
```
Mensaje sugerido: `Remediación SIE-sv F0 (M2–M7): índice de ADR y ADR vigentes al día, notas de SIE-sv, comentarios y dependencias`.

---

## PR-3 · `remediacion-sv-f0/locale` — M8 y M9

M9 no depende de ninguna decisión. M8 depende de A7: si A7 = (c), haz solo M9 (3.2, segunda viñeta) y dilo.

### 3.1 · Comprobación previa en Windows

```bash
Rscript -e "print(l10n_info()); print(Sys.getlocale('LC_CTYPE'))"
```
**Esperado:** `UTF-8` en `TRUE`. Con R 4.6.1 en Windows debe ser así: la corrida del bloque D pasó por `es_unidad_indice()`. Si sale `FALSE`, **detente**: la guarda de M8 detendría `make master` en esa máquina, y eso lo decide Harold.

### 3.2 · Aplicar el parche (Anexo B)

Guarda el contenido exacto del Anexo B en un archivo **fuera del repositorio** (por ejemplo `../m8_m9.patch`, en Git Bash) y aplícalo:
- Si A7 = (a): `git apply --check ../m8_m9.patch && git apply ../m8_m9.patch`. Cambia 4 archivos: `src/transformacion/l3_predictores_reglas.R`, `src/transformacion/validar_conjunto.R`, `tests/test-l3-pib-objetivo.R` y `tests/test-l3-predictores.R` (+34 líneas, ninguna borrada).
- Si A7 = (b) o (c): solo M9: `git apply --include=tests/test-l3-pib-objetivo.R ../m8_m9.patch`.

Si `git apply --check` falla (por ejemplo, por fines de línea CRLF), no lo fuerces: aplica a mano los mismos cambios, línea por línea, y dilo. El sha256 del parche tal como se probó es `354774a241bca8eacd336f25cdf6a18683c534664e0858cd64a6cfb5131aecaa` (con fines de línea LF).

**Lo que se probó en Linux (R 4.6.1, BLAS de referencia), sobre `f7bd698` con el parche:**
- batería: 568 PASS / 0 FAIL / 0 SKIP en 200 bloques (la base, 565, más las 3 expectativas nuevas);
- `tests/test-l3-pib-objetivo.R`: 28 PASS / 0 SKIP en tres corridas seguidas (sin el parche, 1 SKIP en 3 de 5);
- `make master CONJUNTO=… SALIDA=…` con `LC_ALL=C`: se detiene en el primer paso, sin escribir nada, con «FALLO VISIBLE [locale]: make master necesita una sesion de R con locale UTF-8 […]. No es un problema del catalogo.»;
- `make master` con `C.UTF-8`: salida 0, y los 19 CSV conservan el «sha256 sin CR» de `doc/evidencia_verificacion_sv_fase0.md` (19/19).

En Windows, la prueba nueva da 1 PASS y 1 SKIP (`skip_on_os("windows")`: no cambia el locale de la sesión allí).

### 3.3 · CI (A7 = a o b)

Archivo `.github/workflows/ci.yml`. Ancla, en el trabajo `validate-and-test`:
```
      NEEDRESTART_MODE: a
```
Inserta inmediatamente después, con la misma indentación:
```
      # Locale UTF-8 explícito (auditoría independiente de la Fase 0 de SIE-sv, hallazgo M8): con POSIX, la expresión
      # de es_unidad_indice() es inválida y las pruebas con tildes fallan. Los runners lo traen, pero no se deja a esa suerte.
      LANG: C.UTF-8
```

### 3.4 · Documentación (A7 = a o b)

1. `README.md`. Ancla: `renv::restore()                     # paquetes fijados en renv.lock`. Inserta **antes**, dentro del mismo bloque de código:
```
# En Linux o macOS, la sesión tiene que correr con locale UTF-8 (LANG=C.UTF-8). En Windows, R 4.6.1 ya lo usa.
```
2. `doc/manual_actualizacion.md`, sección 1. Ancla, fila de la tabla:
```
| Acceso al almacén privado de L0 de SIE-sv (`hsssst00/SIE-sv-L0`, ADR-012) | Reconstruir L3. Los archivos crudos no están en el repo (ADR-008) | Sección 3 |
```
   Inserta inmediatamente después una fila:
```
| Locale UTF-8 | Las tildes de catálogos y mensajes, y la regla que reconoce los índices. Sin él, `make master` se detiene al empezar | `l10n_info()` debe decir `UTF-8` `TRUE` |
```

### 3.5 · Verificación opcional con L0 (solo si `data/L0_raw/` está materializada y existe `data/conjuntos/bloque_d.csv` del bloque D)

```bash
make master CONJUNTO=data/conjuntos/bloque_d.csv SALIDA=data/conjuntos/remediacion_m8
Rscript -e "f <- list.files('data/conjuntos/remediacion_m8/L3_master', '\\\\.csv$', full.names = TRUE); \
  s <- vapply(f, function(x) { b <- readBin(x, 'raw', file.size(x)); digest::digest(b[b != as.raw(13)], algo = 'sha256', serialize = FALSE) }, ''); \
  writeLines(paste(basename(f), s))"
```
**Esperado:** 19 archivos, y cada sha256 igual a la columna «sha256 sin CR» de `doc/evidencia_verificacion_sv_fase0.md`. Si alguno difiere, detente y reporta cuál. `data/conjuntos/` está en `.gitignore`; no versiones nada de ahí.

### Verificación del PR-3

```bash
Rscript -e "testthat::test_dir('tests')"     # FAIL 0; PASS = base + 3 en Linux (+1 PASS y 1 SKIP más en Windows por la prueba nueva); el SKIP de M9 desaparece
git status --short   # esperado: los archivos del parche y, según A7, ci.yml, README.md y el manual
grep -n 'AAAA-MM-DD' src/ tests/ -r          # esperado: nada (el parche no usa marcadores)
```
Mensaje sugerido: `Remediación SIE-sv F0 (M8, M9): guarda de locale UTF-8 al comenzar make master; sonda de X-13 con semilla fija`.

---

## PR-4 · `remediacion-sv-f0/deposito` — depósito del informe y registro de la remediación

Se hace al final, cuando los PR anteriores estén fusionados y con CI verde.

1. Crea `doc/auditorias/auditoria_independiente_fase0_SIE-sv.md` con el contenido **exacto** del Anexo A (desde `## Auditoría independiente — cierre de la Fase 0 de SIE-sv` hasta el final de la adenda).
2. Al final de ese archivo, agrega:
```

---

### Nota de remediación (AAAA-MM-DD)

Agregada por quien remedió; el informe de arriba se conserva sin editar.

| Hallazgo | Resolución | Commit (merge) |
|---|---|---|
| I1 | Adopción por Harold del criterio (senda v0.2, A1 = <a/b/c>) y de los detalles de A y C2 (A2); nota sobre las fichas F8 (A3 = <a/b>); nota de corrección en el registro<; bloques nuevos en la regla 4, si A4 = a> | <commit PR-1> |
| M1 | Notas de fechas en ADR-011, en el registro de decisiones y en el registro de cierre | <commit PR-1> |
| M2 | Encabezado y «Estado general» del índice; notas en ADR-007 y ADR-008 (A5 = <a/b>) | <commit PR-2> |
| M3 | Notas en `CLAUDE.md` y `catalogos/README.md`; cabecera del `Makefile`; conteo de `bootstrap_renv.R`. `Package:` y `.Rproj` quedan para la Fase 1 | <commit PR-2> |
| M4 | Notas en ADR-007, ADR-008, ADR-009, ADR-010, `catalogos/README.md` y el calendario; comentario de la prueba | <commit PR-2> |
| M5 | `yaml` <fuera de `DESCRIPTION` y `bootstrap_renv.R` | con su comentario corregido>, según A6; comentario de `xml2` | <commit PR-2> |
| M6 | Notas en ADR-011 y en el checklist C | <commit PR-2> |
| M7 | Tag <propuesto | ya creado> en `README.md` y `CLAUDE.md`; descripción del manual; regla 3 en el checklist C | <commit PR-2> |
| M8 | <Guarda de locale al comenzar `make master` y en `es_unidad_indice()`, con prueba; `LANG` en el CI; `README.md` y manual | solo documentación | diferido a la Fase 1>, según A7 | <commit PR-3> |
| M9 | Sonda de X-13 con semilla fija en las dos pruebas | <commit PR-3> |

CI verde: <run sobre el último merge>. Tags: `v0.1.0-fase0` → <commit>; `v0.1.1-fase0` → <commit, cuando Harold lo cree>.
```
3. Copia este prompt, tal como Harold te lo pasó (con el bloque A marcado), a `doc/auditorias/prompt_remediacion_auditoria_fase0_SIE-sv.md`.
4. `doc/auditorias/README.md` todavía no tiene tabla. Agrega al final, con una línea en blanco antes:
```
| Documento | Fecha | Commit auditado | Hallazgos | Estado |
|---|---|---|---|---|
| `auditoria_independiente_fase0_SIE-sv.md` | 2026-11-22 | `f7bd698` (cierre de la Fase 0 de SIE-sv) | I1, M1–M9 | Remediados en <commits> — ver la nota de remediación al final del propio informe |
| `prompt_remediacion_auditoria_fase0_SIE-sv.md` | 2026-11-22 | `f7bd698` | — | No es una auditoría: instrucciones de remediación del informe anterior, con el bloque de decisiones A1–A8 tal como se entregó |
```
   Después corre `Rscript scripts/auditoria_mecanica.R` y comprueba que la sección de auditorías cuenta 2 documentos y que los citados existen.
5. `doc/adr/README.md`, al final del archivo, una sección nueva. Este `##` es correcto aquí: no empieza con «Cierre de Fase», así que el guard no la toma por un cierre, y cierra la sección del cierre sin quitarle el tag que ya cita.
```

## Remediación de la auditoría independiente de la Fase 0 de SIE-sv (AAAA-MM-DD)

La auditoría independiente del cierre de la Fase 0 de SIE-sv (`doc/auditorias/auditoria_independiente_fase0_SIE-sv.md`,
commit auditado `f7bd698`) encontró I1 y M1–M9, sin críticos. Resolución por hallazgo y commits: ver la nota de
remediación al final del propio informe. Decisiones de Harold registradas en esta remediación: adopción del criterio
(A1 = <a/b/c>) y de los detalles de los bloques A y C2 (A2); fichas F8 (A3 = <a/b>); bloques nuevos en la regla 4
(A4 = <a/b>); ADR-008 (A5 = <a/b>); `yaml` (A6 = <a/b>); locale (A7 = <a/b/c>); ruta del tag (A8 = <a/b>). La L3 no
cambió: se verificó contra el «sha256 sin CR» del bloque D <si se hizo el 3.5 | no se verificó con L0>.
```
6. Propagación del tag. Si `v0.1.0-fase0` ya existe y el PR-2 escribió «propuesto»:
   - `README.md` y `CLAUDE.md`: `` (separación; tag `v0.1.0-fase0` propuesto) `` → `` (separación; tag `v0.1.0-fase0`) ``.
   Si el tag todavía no existe, no toques esas líneas y dilo.
7. `doc/checklist_sv_fase0.md`, ítem E2, edición explícita:
   - Antes: `` - [ ] Revisión independiente en `doc/auditorias/` y tag `v0.1.0-fase0` (Harold). ``
   - Después: `` - [x] Revisión independiente en `doc/auditorias/` y tag `v0.1.0-fase0` (Harold). ``
   Y agrega debajo: `` — AAAA-MM-DD: revisión independiente depositada (`<commit>`) e indexada; tag `v0.1.0-fase0` → `<commit>` (run <run>). ``
8. Verificación final: `Rscript -e "testthat::test_dir('tests')"` en verde; `grep -rn 'AAAA-MM-DD\|<commit\|<run\|<a/b' README.md CLAUDE.md doc/adr/README.md doc/checklist_sv_fase0.md doc/auditorias/README.md` sin resultados, y lo mismo en la nota de remediación del informe depositado. El cuerpo del informe depositado y el prompt depositado sí contienen marcadores dentro de su propio texto citado: eso es correcto y no se toca.

**Después del merge:** Harold crea `v0.1.1-fase0` (con A8 = a, `v0.1.0-fase0` ya está sobre el merge del PR-1; con A8 = b, sobre `f7bd698`) con un mensaje como: «Remediación de la auditoría independiente de la Fase 0 de SIE-sv (I1, M1–M9). No sustituye a v0.1.0-fase0. CI verde: run <run>.» `CITATION.cff` queda en `0.1.0`: el guard compara su versión con el primer tag que cita el registro de cierre, y ese sigue siendo `v0.1.0-fase0`.

---

## Informe final que entregas a Harold (después de cada PR)

Un mensaje corto con: rama; `git diff --stat`; resultado literal de las verificaciones (línea de resumen de `testthat`, salida de `renv::status()` y de `auditoria_mecanica.R` cuando corresponda, sha256 del 3.5 si se hizo); lo que saltaste y por qué (decisión vacía, ancla que no apareció, valor distinto), y el mensaje de commit sugerido. Nada más: Harold decide el commit y la fusión, y Claude chat verifica después cada PR contra `origin/main` por clon fresco.

---

## Anexo A — Informe de auditoría a depositar (contenido exacto de `doc/auditorias/auditoria_independiente_fase0_SIE-sv.md`)

~~~~markdown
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
~~~~

## Anexo B — Parche de M8 y M9 (contenido exacto; aplicar con `git apply` desde un archivo fuera del repositorio)

~~~~diff
diff --git a/src/transformacion/l3_predictores_reglas.R b/src/transformacion/l3_predictores_reglas.R
index 57b73bf..5afaac7 100644
--- a/src/transformacion/l3_predictores_reglas.R
+++ b/src/transformacion/l3_predictores_reglas.R
@@ -83,9 +83,23 @@ agregar_trimestral_suma <- function(mensual, etiqueta) {
 #' tipo de cambio real" -- todas empiezan por "índice", a diferencia de las unidades de nivel
 #' o flujo ("dólares corrientes", "GWh"). Se acepta la forma sin tilde por robustez de captura.
 es_unidad_indice <- function(unit_measure) {
+  exigir_locale_utf8("es_unidad_indice()")
   !is.na(unit_measure) & grepl("^[[:space:]]*[íi]ndice", unit_measure, ignore.case = TRUE)
 }
 
+#' Se detiene si la sesion de R no corre con locale UTF-8. Con un locale de un byte (POSIX/C), la
+#' expresion de es_unidad_indice() es invalida y los literales con tilde de catalogos y mensajes no
+#' se comparan bien. Sin esta guarda, `make master` fallaba a mitad de L3 con un mensaje que culpaba
+#' al catalogo (auditoria independiente de la Fase 0 de SIE-sv, hallazgo M8). Pura salvo leer el locale.
+exigir_locale_utf8 <- function(donde) {
+  if (!isTRUE(l10n_info()[["UTF-8"]])) {
+    stop("FALLO VISIBLE [locale]: ", donde, " necesita una sesion de R con locale UTF-8; esta corre con LC_CTYPE = '",
+         Sys.getlocale("LC_CTYPE"), "'. En Linux o macOS, exportar LANG=C.UTF-8 antes de correr. ",
+         "No es un problema del catalogo.", call. = FALSE)
+  }
+  invisible(TRUE)
+}
+
 #' Exige por catalogo que el SEGUNDO insumo de una deflactacion sea el indice de precios.
 #'
 #' El bucle catalogo-dirigido de l3_predictores.R pasa los insumos por posicion, en el orden en
diff --git a/src/transformacion/validar_conjunto.R b/src/transformacion/validar_conjunto.R
index 116333b..9bde2e8 100644
--- a/src/transformacion/validar_conjunto.R
+++ b/src/transformacion/validar_conjunto.R
@@ -11,6 +11,10 @@
 # que prueba tests/test-conjunto.R. Falla con stop() (regla 7 de CLAUDE.md).
 
 source(here::here("src", "transformacion", "conjunto_lib.R"))
+source(here::here("src", "transformacion", "l3_predictores_reglas.R"))
+
+# Primero el locale: sin UTF-8, L3 se detendria a mitad de camino (hallazgo M8 de la auditoria de la Fase 0).
+exigir_locale_utf8("make master")
 
 if (!nzchar(Sys.getenv("SIE_CONJUNTO", "")) && !nzchar(Sys.getenv("SIE_SALIDA", ""))) {
   cat("Sin conjunto de vintages declarado: make master usa el vintage vigente (sin cambios).\n")
diff --git a/tests/test-l3-pib-objetivo.R b/tests/test-l3-pib-objetivo.R
index cdcc84f..701a9aa 100644
--- a/tests/test-l3-pib-objetivo.R
+++ b/tests/test-l3-pib-objetivo.R
@@ -112,6 +112,9 @@ test_that("construir_pib_oficial falla de forma visible ante un hueco", {
 
 test_that("ajustar_estacional_propio produce una serie SA completa y declara un outlier inyectado", {
   x13_disponible <- tryCatch({
+    # Semilla fija: con una serie al azar, X-13 falla en ~1 de cada 8 semillas y la prueba se saltaba sola
+    # (auditoria independiente de la Fase 0 de SIE-sv, adenda).
+    set.seed(42)
     invisible(seasonal::seas(ts(rnorm(40, 100, 1), start = c(2000, 1), frequency = 4)))
     TRUE
   }, error = function(e) FALSE)
@@ -143,6 +146,9 @@ test_that("ajustar_estacional_propio produce una serie SA completa y declara un
 
 test_that("ajustar_estacional_propio falla de forma visible si los outliers no calzan con lo declarado", {
   x13_disponible <- tryCatch({
+    # Semilla fija: con una serie al azar, X-13 falla en ~1 de cada 8 semillas y la prueba se saltaba sola
+    # (auditoria independiente de la Fase 0 de SIE-sv, adenda).
+    set.seed(42)
     invisible(seasonal::seas(ts(rnorm(40, 100, 1), start = c(2000, 1), frequency = 4)))
     TRUE
   }, error = function(e) FALSE)
diff --git a/tests/test-l3-predictores.R b/tests/test-l3-predictores.R
index 66b3b31..611c699 100644
--- a/tests/test-l3-predictores.R
+++ b/tests/test-l3-predictores.R
@@ -180,3 +180,13 @@ test_that("es_unidad_indice reconoce las unidades de indice del catalogo y recha
   expect_false(any(es_unidad_indice(c("dólares corrientes", "GWh"))))
   expect_false(es_unidad_indice(NA_character_))
 })
+
+test_that("exigir_locale_utf8 pasa en UTF-8 y se detiene con un mensaje de locale fuera de UTF-8", {
+  expect_true(exigir_locale_utf8("prueba"))
+  skip_on_os("windows")
+  viejo <- Sys.getlocale("LC_CTYPE")
+  on.exit(Sys.setlocale("LC_CTYPE", viejo), add = TRUE)
+  skip_if(identical(suppressWarnings(Sys.setlocale("LC_CTYPE", "C")), ""), "no se pudo fijar LC_CTYPE = C")
+  expect_error(exigir_locale_utf8("prueba"), "locale UTF-8")
+  expect_error(es_unidad_indice("GWh"), "locale UTF-8")
+})
~~~~