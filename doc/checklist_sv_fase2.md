# Checklist de la Fase 2 de SIE-sv — Cliente

Criterio de cierre (senda de SIE-sv): la API pública (`sie_catalogo()`, `sie_actualizar()`, `sie_serie()`,
`sie_metadatos()`) funciona, con caché y *vintages* locales según ADR-007 (SV0-03). Cuando algo falla, se detiene con un
error visible (SV0-04).

Qué quiere decir «funciona» lo decide Harold (regla 4): ficha SV2-01. El orden de los bloques después de B también lo
decide Harold: ficha SV2-12. Reglas de la apertura en `doc/metodologia/decisiones_sv_fase2.md`, «Apertura».

## A. Apertura
- [x] Delegación de los detalles de ejecución del bloque A registrada en `CLAUDE.md` (regla 4), en un commit propio,
  antes de usarla (`1222f2d`).
- [x] Estado de partida comprobado en un clon fresco de `origin/main` (2026-12-19): `main` = `f2636a2` (merge del
  PR #22); tags `v0.2.0-fase1` → `3df1502` y `v0.2.1-fase1` → `f2636a2`; `doc/auditorias/` con las tres revisiones
  independientes (dos de la Fase 0, una de la Fase 1), cada una con su nota de remediación; `README.md` y `CLAUDE.md`
  decían que la Fase 2 no se abría; `doc/referencia/conjunto_fase1.csv` con 11 *vintages*, que dan los 17 CSV de L3 de
  `doc/evidencia_referencia_sv_fase1.md`. CI del merge del PR #22 en verde (run 50543494117; el del tag, 50547189356).
- [x] Este checklist, `doc/metodologia/decisiones_sv_fase2.md` y el estado «Fase 2 de SIE-sv abierta el 2026-12-19» en
  `README.md` y `CLAUDE.md`. Estructura de los dos archivos: delegado al agente; se puede reabrir.
- [x] PR de apertura fusionado con el CI en verde (#23, `97ee0ec`, 2026-12-19). En el PR: `test-adr-indice.R` 49 PASS,
  `test-paquete.R` 4 PASS, total `[ FAIL 0 | WARN 0 | SKIP 0 | PASS 456 ]` (run 50549891933).

## B. Fichas SV2

No se escribe código del cliente antes de que Harold decida las fichas.
- [x] Borrador del agente: `doc/metodologia/fichas_sv2.md` (SV2-01 a SV2-12, 2026-12-19), en un PR aparte, con el
  formato de `fichas_sv1.md`.
- [ ] Harold decide las fichas. Las decisiones se registran en `doc/metodologia/decisiones_sv_fase2.md`; el borrador se
  conserva sin editar.
- [ ] SV2-01 (lectura del criterio de cierre) la decide Harold y no entra en ninguna delegación.
- [ ] SV2-12 (orden de los bloques) la decide Harold. Con eso se fijan los bloques que siguen en este checklist.
- [ ] Delegación de los bloques que Harold indique, registrada en `CLAUDE.md` con los códigos de las fichas, antes de
  usarla.

## C. Pendientes heredados

- [ ] **PR #117 de `SIE-el-salvador`** (IVAE, remesas y balanza comercial de `v2026-11`). Si se fusiona, se importa
  (manual, sección 7.3). La referencia de sha256 sigue siendo `doc/referencia/conjunto_fase1.csv`, que no cambia.
  Origen: checklist de la Fase 1, bloque C, y pendiente 6 de la auditoría independiente de la Fase 1. Al 2026-12-19
  seguía abierto (nota de remediación de esa auditoría).
- [ ] **Dependencia de `R/` hacia `scripts/`.** `planear_d3()` hace `source("scripts/verificar_l0_rapido.R")` y
  `capturar_d3()` corre `scripts/verificar_l0_fisico.R`, con rutas relativas a la raíz del repositorio. Qué pasa a `R/`
  y qué queda como herramienta del repositorio: ficha SV2-07 (SV1-02; M2 de la auditoría independiente de la Fase 1;
  decisión de Harold del 2026-12-19). La guarda de `tests/test-paquete.R` no ve los `source()` anidados.
- [ ] **Raíz explícita** en lugar de `here::here()` y de rutas relativas a la raíz (SV1-06): ficha SV2-06.
- [ ] **Abiertos por diseño del cierre de la Fase 1.** Se declaran; esta fase no los cierra salvo que Harold decida otra
  cosa en las fichas:
  - el CI de Linux corre las pruebas pero no `make master`, porque la L0 es privada (ficha SV2-10);
  - la reproducción por terceros es de la Fase 3 (SV0-06);
  - el paquete sin instalar ni `R CMD check` es de la Fase 4 (SV1-05, SV1-09; ficha SV2-11);
  - la captura se hace en `SIE-el-salvador` mientras no cierre su Fase 7 (ADR-012, punto 4).

## Bloques siguientes

Se fijan cuando Harold decida SV2-12. La propuesta del encargo es D implementación, E verificación del criterio y
F cierre. El cierre sigue la forma de las fases anteriores: registro en el índice de ADR, `CITATION.cff` con la versión
y la fecha, revisión independiente en `doc/auditorias/` y tag con el nombre que elija Harold.

## Regla de los 17/17 (decisión de Harold del 2026-12-19)

Todo PR de esta fase que toque `R/`, `scripts/`, el `Makefile` o `catalogos/` debe seguir dando, con
`make master CONJUNTO=doc/referencia/conjunto_fase1.csv`, los 17 CSV con el «sha256 sin CR» de
`doc/evidencia_referencia_sv_fase1.md`. La L0 es privada (`hsssst00/SIE-sv-L0`; ADR-008 y ADR-012): si el agente no
tiene acceso, pide a Harold que corra la comprobación y la asienta con la máquina y el commit.

| PR | Toca `R/`, `scripts/`, `Makefile` o `catalogos/` | Comprobación 17/17 |
|---|---|---|
| Apertura (#23) | No | No aplica |
| Fichas SV2 | No | No aplica |
