# Widely Social — Agent & Development Guidelines

## Official UI Design System: "Tablero de salidas"

All UI development, styling, and components in Widely Social must follow `DESIGN.md` and `PRODUCT.md`. Retired systems: "Clinical Blueprint on Frosted Paper", "Cartulina de plaza" (2026-11-11) and "La rueda del día" (2026-12-07). Do not reintroduce them.

### Core Design Principles
1. **What runs now is a boarding pass; everything else is a row on a departures board.** The collaborator's timer (`#timerMainCard`) is a pass: fields on the left, a perforated stub with the clock and controls on the right. Below it, `ui-shell.js` draws the "Hoy" board into `#dayWheelLegend` (one row per activity today with status flag). `#dayWheel` stays in the DOM but hidden. The admin "Centro de mando" (`admin-shell.js`) keeps its five views — Inicio (money pass + team board), Aprobar, Nómina, Clientes, Equipo — restyled as dark board rows; the original sections stay inside "Ver la tabla…" details.
2. **Navigation:** on desktop a white top bar with text links (`#tbLinks`, built by `nav-wheel.js`, which clicks the hidden `.sidebar-nav-link[data-nav]` links; the admin view tabs `#adminViewTabs` move into it) and an "Ir a…" command palette (`#tbCmd`, Ctrl/⌘+K, list markup `.nav-wheel`/`.nw-*`). On mobile (<1024px) a dark bottom dock (`#mobileTabbar`) with "Ir a…". `#appSidebar` stays hidden in the DOM because app.js wires its links.
   **Registrar horas** is its own page (`registro.js`, `#registroHorasView`, nav key `registro`) that saves by submitting the original `#formManualEntry`.
3. **Color:** ground `#EDEFF1`, paper white, ink `#111417`, mid `#4F575E`, line `#D9DDE1`; one dark board per view `#121619`. **Amber `#F4B53F` is the only accent and only for pending, changed or live.** No client colors, no money color. Dark mode: ground `#0E1012`, paper `#181C1F`, board `#07090A`.
4. **Type:** Archivo only (wdth axis); figures and titles narrow (`font-stretch` 78–85%). Caption labels 11.5px uppercase tracked. Minimum 11.5px.
5. **Status:** pending = amber + dashed border; approved = solid ink outline; rejected = faint outline + struck through.
6. **Never rename or remove ids, classes or `data-*` attributes used by `app.js`.** The redesign lives in the "TABLERO DE SALIDAS" layer at the end of `styles.css`; add style-only classes. `ui-shell.js` only reads state through the read-only `window.__tt` accessor.
7. **Accessibility:** WCAG AA in both themes, visible 2px ink focus ring, `prefers-reduced-motion` respected.
8. **Deploy:** every new front-end file must be added to `.github/workflows/deploy.yml` (copy + version query) and to `sw.js`.

Consult `DESIGN.md` for complete token values and component rules.
