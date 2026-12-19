# Fase 2 de SIE-sv — registro de decisiones

Decisiones de Harold para la Fase 2 de SIE-sv (cliente; criterio en `doc/senda_sie_sv.md`). Se toman en el chat, con el
agente. Este archivo es su registro en el repositorio. Las fichas SV2-xx se agregan cuando Harold las decida.

## Apertura (Harold, 2026-12-19, en el chat)

Harold entregó el encargo de apertura el 2026-12-19, después del tag `v0.2.1-fase1`. Esta sección lo registra.

1. **Delegación.** Al abrir la fase no había ninguna. Los detalles de ejecución del bloque A
   (apertura) quedan delegados desde su registro en `CLAUDE.md` (regla 4), en un commit propio y antes de usarlos. Los
   demás bloques entran en la delegación solo después de que Harold vea redactadas sus fichas SV2 y se registren en
   `CLAUDE.md` con sus códigos. Las lecturas del criterio de cierre nunca se delegan.
2. **Sin código del cliente** antes de que Harold decida las fichas SV2.
3. **Lectura del criterio.** Qué quiere decir «funciona» en el criterio de cierre es una lectura de Harold (regla 4).
   El agente la propone en una ficha (SV2-01) y no la da por hecha.
4. **Orden de los bloques.** Lo decide Harold (SV2-12). Los bloques A (apertura) y B (fichas) van primero.
5. **Forma de trabajo,** como en la Fase 1:
   - el agente hace los commits, los PR y los merges, siempre con el CI en verde;
   - cada detalle delegado se rotula «delegado al agente; se puede reabrir»;
   - los registros fechados reciben notas, no ediciones, y `doc/historico/` no se toca;
   - el nombre de cada tag lo elige Harold; si el entorno del agente no puede crear tags, el agente le da los comandos
     exactos.
6. **Los 17/17 no se rompen.** Todo PR que toque `R/`, `scripts/`, el `Makefile` o `catalogos/` debe seguir dando, con
   `make master CONJUNTO=doc/referencia/conjunto_fase1.csv`, los 17 CSV con el «sha256 sin CR» de
   `doc/evidencia_referencia_sv_fase1.md`. La L0 es privada (`hsssst00/SIE-sv-L0`; ADR-008 y ADR-012). Si el agente no
   tiene acceso, pide a Harold que corra la comprobación y la asienta con la máquina y el commit.
7. **Pendientes heredados** que recoge el checklist (`doc/checklist_sv_fase2.md`, bloque C):
   - importar el PR #117 de `SIE-el-salvador` si se fusionó (manual, sección 7.3), sin tocar la referencia;
   - la dependencia de `R/` hacia `scripts/` (SV1-02; M2 de la auditoría independiente de la Fase 1);
   - los abiertos por diseño del cierre de la Fase 1: Linux sin `make master` en CI, la reproducción por terceros
     (Fase 3) y el paquete sin instalar (Fase 4).
8. **Fichas mínimas.** El borrador cubre como mínimo: lectura del criterio, superficie de la API, dónde y cómo captura
   el cliente, catálogos, caché y *vintages* locales, raíz explícita, `scripts/`, fallos, pipeline y cliente, pruebas y
   CI, instalación y orden de los bloques.

## Detalles de ejecución del bloque A (2026-12-19; delegados al agente; se pueden reabrir)

- Estructura de este archivo y de `doc/checklist_sv_fase2.md`: la de la Fase 1. El checklist fija solo los bloques A, B
  y C; los demás esperan a SV2-12.
- Los códigos de las fichas son SV2-01 a SV2-12, en el orden de los doce temas del encargo.
- La regla de los 17/17 lleva en el checklist una tabla, un renglón por PR de la fase.
