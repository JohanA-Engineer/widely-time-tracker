---
version: 1
slug: "index-html"
primary_target: "index.html"
related_targets: []
---

# Dashboard principal (colaborador y administración)

Scope: index.html portal de colaborador (#workerPortalView) y Centro de mando (#adminPortalView), más la navegación global y Registrar horas; la paleta aplica a toda la app vía tokens. Mode: Operate.
Audience/job: colaboradores registran tiempo por cliente y cobran; Lina aprueba, paga y controla margen. Uso mitad computador, mitad celular.
Constraints: ningún id, clase o data-* usado por app.js cambia; app.js solo expone su estado en solo lectura (window.__tt) y los shells dibujan encima. AA en claro y oscuro, foco visible.
History: "Cartulina de plaza" rechazada (solo color); "La rueda del día" publicada y luego sentida como muy cargada (demasiados colores, demasiada info a la vez, tipografía pesada). Rediseño 2: tres maquetas (A Tarjeta de fichar, B Extracto, C Tablero de salidas); el usuario eligió C, la recomendada.

## Direction contract

THESIS: El trabajo es un tablero de salidas: lo que corre ahora es un pase de abordar y todo lo demás son filas ordenadas en un tablero oscuro, donde solo lo que cambió o espera aprobación se enciende en ámbar. Rechaza el mosaico de tiles de colores, la rueda y los gráficos decorativos.
OWN-WORLD: Fondo gris neutro #EDEFF1, papel blanco, tinta #111417; un tablero negro #121619 por vista con texto #F1F3F4 / #AAB2B9 y reglas #2A3136; ámbar #F4B53F solo para pendiente y en vivo. Sin colores de cliente. Archivo (ancho 80–85 % en cifras y títulos), rótulos en mayúsculas pequeñas con tracking. Radio 16px, sombras mínimas.
STORY: El colaborador ve su pase (cliente, categoría, descripción, tiempo y controles en el talón) y debajo el tablero de hoy; su saldo y semana en paneles blancos sobrios. Lina ve el tablero del equipo con saldos y pendientes en ámbar, aprueba fila por fila, paga desde la nómina.
FIRST VIEWPORT: Barra superior blanca: marca, buscador "Ir a…" (Ctrl K) y enlaces de sección en texto; colaborador: pase a todo el ancho con talón perforado a la derecha (tiempo grande y controles), tablero de hoy debajo, saldo y semana a la derecha; admin: pase de dinero (recaudo, nómina, pagado, por pagar, disponible) y tablero del equipo. Dock oscuro abajo en celular.
FORM: Tablero de salidas + pase de abordar (catálogo vernacular-ephemera-boarding-pass-and-gate-board, ganó como challenger competitivo y fue la recomendada). seed:6ba81ba4ad1147b6
FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance
