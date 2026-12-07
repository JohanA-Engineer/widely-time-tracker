---
name: Time Tracker
description: Lo que corre ahora es un pase de abordar; todo lo demás son filas en un tablero de salidas. Grises neutros, un tablero negro por vista y ámbar solo para lo que espera aprobación o está en vivo.
colors:
  suelo: "#EDEFF1"
  papel: "#FFFFFF"
  papel-alt: "#F6F7F8"
  hundido: "#E9ECEE"
  linea: "#D9DDE1"
  borde-fuerte: "#C3C9CE"
  tinta: "#111417"
  tinta-suave: "#2A3035"
  tinta-media: "#4F575E"
  tinta-tenue: "#7D858C"
  ember: "#C4302B"
  ambar: "#F4B53F"
  ambar-texto: "#7A5205"
  ambar-borde: "#B07A0E"
  tablero: "#121619"
  tablero-fila: "#1B2024"
  tablero-linea: "#2A3136"
  tablero-texto: "#F1F3F4"
  tablero-texto-medio: "#AAB2B9"
  noche-suelo: "#0E1012"
  noche-papel: "#181C1F"
  noche-hundido: "#24292D"
  noche-linea: "#2E3439"
  noche-tinta: "#F1F3F4"
  noche-tinta-media: "#AAB2B9"
  noche-tablero: "#07090A"
  noche-ember: "#FF7870"
  noche-ambar-texto: "#FFD98A"
typography:
  cifra-reloj:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "clamp(40px, 3.6vw, 52px)"
    fontWeight: 600
    lineHeight: 1
    letterSpacing: "-0.01em"
  cifra-dinero:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "48px"
    fontWeight: 600
    lineHeight: 1.05
    letterSpacing: "-0.01em"
  cifra-tramo:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "22px"
    fontWeight: 600
    letterSpacing: "-0.01em"
  headline:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "28px"
    fontWeight: 700
    lineHeight: 1.1
    letterSpacing: "-0.01em"
  title:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "15px"
    fontWeight: 600
  body:
    fontFamily: "Archivo, system-ui, -apple-system, Segoe UI, sans-serif"
    fontSize: "14px"
    fontWeight: 400
    lineHeight: 1.45
  campo:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "16px"
    fontWeight: 600
  rotulo:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "11.5px"
    fontWeight: 600
    letterSpacing: "0.07em"
rounded:
  barra: "3px"
  enlace: "8px"
  control: "10px"
  tarjeta: "16px"
  avatar: "50%"
spacing:
  fila-y: "12px"
  fila-x: "22px"
  fila-x-celular: "16px"
  tarjeta-x: "24px"
  talon: "300px"
  mosaico: "18px"
components:
  tarjeta:
    backgroundColor: "{colors.papel}"
    textColor: "{colors.tinta}"
    rounded: "{rounded.tarjeta}"
    padding: "22px 24px"
  tablero:
    backgroundColor: "{colors.tablero}"
    textColor: "{colors.tablero-texto}"
    rounded: "{rounded.tarjeta}"
  tablero-fila:
    textColor: "{colors.tablero-texto}"
    padding: "12px 22px"
  button-primary:
    backgroundColor: "{colors.tinta}"
    textColor: "{colors.papel}"
    rounded: "{rounded.control}"
    height: "46px"
  button-primary-hover:
    backgroundColor: "{colors.tinta-suave}"
  button-control:
    backgroundColor: "{colors.hundido}"
    textColor: "{colors.tinta}"
    rounded: "{rounded.control}"
    height: "42px"
  button-control-hover:
    backgroundColor: "{colors.linea}"
  button-tablero:
    backgroundColor: "{colors.tablero-texto}"
    textColor: "{colors.tablero}"
    rounded: "{rounded.enlace}"
    padding: "7px 12px"
  input:
    textColor: "{colors.tinta}"
    typography: "{typography.campo}"
    height: "40px"
  barra-enlace:
    textColor: "{colors.tinta-media}"
    height: "44px"
  barra-enlace-activo:
    textColor: "{colors.tinta}"
  ir-a:
    backgroundColor: "{colors.hundido}"
    textColor: "{colors.tinta-media}"
    rounded: "{rounded.control}"
    height: "38px"
  dock:
    backgroundColor: "{colors.tablero}"
    textColor: "{colors.tablero-texto-medio}"
    rounded: "{rounded.tarjeta}"
  dock-item-activo:
    backgroundColor: "{colors.tablero-fila}"
    textColor: "{colors.tablero-texto}"
  estado-pendiente:
    backgroundColor: "{colors.ambar}"
    textColor: "{colors.ambar-texto}"
    padding: "2px 10px"
  estado-aprobada:
    textColor: "{colors.tinta}"
    padding: "2px 10px"
  estado-rechazada:
    textColor: "{colors.tinta-media}"
    padding: "2px 10px"
---

# Design System: Time Tracker

## Overview

**Tablero de salidas.** La app se lee como un aeropuerto: lo que corre ahora es un **pase de abordar** y todo lo demás son **filas en un tablero de salidas** ordenadas por hora o por persona. Reemplaza a "La rueda del día" (2026-11), que se sentía cargada: demasiados colores, demasiada información a la vez y dos tipografías.

Es una herramienta de trabajo (modo Operate): se usa todo el día, en PC y celular. La personalidad vive en tres detalles precisos: el talón perforado del pase, el tablero negro y el ámbar que marca lo que cambió. El resto es gris neutro y papel blanco.

Reglas de fondo: lo secundario queda plegado o a un clic, nunca se elimina. Ninguna función del app.js cambia; el diseño es una capa de estilo (`styles.css`, bloque "TABLERO DE SALIDAS" al final) y dos capas de presentación (`ui-shell.js`, `nav-wheel.js`, `admin-shell.js`).

## Colors

### Neutral
- **Suelo** `#EDEFF1` (`--c-canvas`): fondo de la app. Noche `#0E1012`.
- **Papel** `#FFFFFF` (`--c-paper`): tarjetas, barra superior, pase. Noche `#181C1F`.
- **Hundido** `#E9ECEE` (`--c-muted`): botones de control, buscador "Ir a…", filtros.
- **Línea** `#D9DDE1` (`--c-line`): bordes de 1px, perforación del talón.
- **Tinta** `#111417` (`--c-ink`), **tinta media** `#4F575E` (`--c-mid`, 7:1 sobre blanco). Noche: `#F1F3F4` / `#AAB2B9`.

### Tablero
- **Tablero** `#121619` (`--tb-board`), filas `#1B2024`, líneas `#2A3136`, texto `#F1F3F4` / `#AAB2B9`. Noche `#07090A` para que se distinga del papel oscuro.

### Ámbar (el único acento)
- **Ámbar** `#F4B53F` (`--tb-amber`, también `--c-coral` y `--c-tang`): **solo** lo que espera aprobación, lo que cambió y lo que está en vivo (cronómetro corriendo, punto "en curso", insignia de pendientes). Texto sobre ámbar claro: `#7A5205`; en noche `#FFD98A`.
- **Ember** `#C4302B`: errores y pérdidas.

### Named Rules
- **Sin colores de cliente.** Los clientes se distinguen por nombre, no por color. Las barras de la semana, la franja semanal y las gráficas usan tinta; lo pendiente va en ámbar rayado.
- **El dinero no tiene color.** El saldo y el presupuesto van en papel blanco con cifras grandes; ya no hay amarillo.
- **Un tablero negro por vista.** Si una pantalla tiene dos tableros, uno sobra.
- Los ámbitos que traían paleta propia (`.scope-inverse`, `#adminUpworkBudgetSection`, `#workerBillingHub`, `#dynamicIslandTimer`) se reasignan a estos neutros en la capa final.

## Typography

Una sola familia: **Archivo** con eje de ancho (`wdth 75–100`). Cifras y títulos en versión angosta (`font-stretch: 78–85%`), interfaz al 100%. Cifras tabulares en todo el body.

### Hierarchy
- **Reloj** 40–52px / 600 / angosto 78%: `#timerDisplay`.
- **Dinero** 48px (presupuesto), 30px (disponible), 22px (tramos del pase).
- **Headline** 28px / 700: "Centro de mando".
- **Title** 15px / 600: cabeceras de tablero, nombres en filas.
- **Body** 14px / 400. **Campo** 16px / 600 (inputs del pase; 16px evita zoom en iOS).
- **Rótulo** 11.5px / 600 / mayúsculas / tracking 0.07em: etiquetas de campo, tramos, banderas de estado.

### Named Rules
- Nada por debajo de 11.5px.
- Las mayúsculas espaciadas son solo para rótulos y banderas, nunca para frases.

## Layout

- **Barra superior** (PC): papel blanco con borde inferior. Fila 1: nombre, buscador "Ir a…" (Ctrl K), filtros de período, TRM y perfil. Fila 2: enlaces de texto (`#tbLinks`, generados por `nav-wheel.js`), activo con subrayado de 2px en tinta. En el administrador, las pestañas del Centro de mando (`#adminViewTabs`) se mueven a esa fila.
- **Celular** (<1024px): la fila de enlaces y el buscador se ocultan; manda el dock oscuro inferior (`#mobileTabbar`) con "Ir a…" a la derecha. El dock no aparece en PC.
- Mosaico de tarjetas con 18px de hueco. Filas de tablero: 12px × 22px (16px en celular).

## Elevation & Depth

Casi plano. Las tarjetas son papel con borde de 1px.

### Shadow Vocabulary
- `--shadow-card`: `0 1px 2px rgba(17,20,23,0.05)`. Tarjetas.
- `--shadow-lift`: `0 1px 2px rgba(17,20,23,0.06), 0 10px 28px -12px rgba(17,20,23,0.22)`. Solo el pase.
- Paleta "Ir a…": `0 24px 60px rgba(0,0,0,0.28)`.

### Named Rules
- Solo el pase levanta. Si todo flota, nada flota.

## Shapes

Radio de tarjeta 16px, controles 10px, botones dentro del tablero 8px, barras 3px, avatares redondos. La perforación del talón es una línea discontinua de 2px y una muesca circular arriba.

## Components

### Buttons
- **Primario:** tinta sólida, texto papel, 46px ("Registrar tarea", "Registrar pago", Iniciar cuando está habilitado).
- **Control:** hundido, 42px (Pausar, Reiniciar). Deshabilitado: transparente con borde de línea.
- **Dentro del tablero:** claro sobre negro ("Pagar", "Aprobar"); secundarios con borde de línea de tablero ("Asignar tarea", "Cuenta de cobro", rechazar ✕).

### Estado (forma y color a la vez)
- **Pendiente:** ámbar suave + borde **discontinuo** ámbar. En tablero: bandera "POR APROBAR" en ámbar con punto.
- **Aprobada:** sin relleno, borde sólido en tinta.
- **Rechazada:** sin relleno, borde tenue, texto **tachado**.

### El pase (signature, colaborador)
`#timerMainCard` es una grilla con `display: contents` en sus envoltorios. A la izquierda, cliente, categoría y descripción como campos con línea inferior. A la derecha, el talón (300px, separado por perforación): "Tiempo transcurrido" con punto ámbar cuando corre, el reloj, el costo acumulado, Iniciar/Pausar/Reiniciar, "+ Horas / Artes" y "Registrar tarea". En celular el talón baja debajo de los campos con perforación horizontal. `#dayWheel` queda oculto (sigue en el DOM).

### Tablero "Hoy" (colaborador)
`#dayWheelLegend`, dibujado por `ui-shell.js`: cabecera "Hoy" + total; una fila por actividad de hoy con hora (o "—"), cliente, descripción, duración y bandera de estado. La fila en curso dice "Ahora" con bandera "EN CURSO". Las filas pendientes tienen un degradé ámbar a la izquierda.

### Centro de mando (administración)
- **Inicio:** el río es un **pase del dinero** con cinco tramos (Recaudo, Nómina causada, Pagado, Por pagar, Disponible); el último va tras una perforación y en cifra más grande. Debajo, el tablero "Equipo esta semana": una fila por persona con horas, saldo por pagar + Pagar, "POR APROBAR · N" en ámbar y "Asignar tarea". La constelación está oculta (su información está en el tablero y en Reportes).
- **Aprobar:** un tablero; cada persona es cabecera y sus tiquetes son filas con ✕ y Aprobar. Franja semanal en tinta con pendiente rayado en ámbar.
- **Nómina:** tarjeta de presupuesto en papel (cifra 48px, cierre "Neto real disponible" en negro); libro de liquidaciones como filas de tablero con barras Causado/Pagado.
- **Clientes:** filas de tablero con paquete, barra de consumo (ámbar si se pasa) y Facturación/Costo/Margen. Margen por cliente como lista en papel.
- **Equipo:** personas como filas de tablero con estado de cuenta (sólido = con cuenta, ámbar = invitado).

### Paleta "Ir a…"
`nav-wheel.js` conserva su marcado (`.nav-wheel`, `.nw-*`) pero se dibuja como lista de 560px anclada arriba: buscador, destinos con icono gris, persona al final, y pie con Modo claro/oscuro, Cerrar sesión y Cerrar. Ctrl/⌘+K la abre. En celular sube desde abajo.

### Inputs / Fields
En el pase: sin caja, línea inferior de 1px que pasa a tinta al enfocar. En formularios: el `form-input` del sistema con radio de 10px.

### Navigation
Ver Layout. Los enlaces de la barra superior hacen clic sobre los mismos `.sidebar-nav-link[data-nav]` ocultos que usa app.js; el `.active` se sincroniza desde ellos.

## Do's and Don'ts

### Do:
- Usa tinta para acciones y selección, ámbar solo para pendiente/en vivo.
- Muestra listas como filas de tablero; deja el detalle a un clic ("Ver la tabla…", Aprobar, Reportes).
- Marca el estado con forma además de color (discontinuo, sólido, tachado).
- Mantén foco visible: contorno de 2px en tinta con 2px de separación.
- Respeta `prefers-reduced-motion`.
- Agrega cada archivo front-end nuevo a `deploy.yml` y `sw.js`.

### Don't:
- No vuelvas a colores por cliente, al amarillo del dinero, al coral ni al violeta.
- No uses una segunda familia tipográfica.
- No pongas dos tableros negros en la misma vista.
- No renombres ni quites ids, clases ni `data-*` que usa app.js.
- No uses sombras de color ni sombras en todo.
