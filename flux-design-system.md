# Flux Design System — Referencia de Componentes

**Archivo Figma:** [2. Flux - Design System](https://www.figma.com/design/OHo6coUScZdkRZ8vygPSlO/2.-Flux---Design-System)  
**Librería MCP key:** `lk-f9ceee6d70057d836add7d03e353d19124a3f59f02953f698e4890524d5e017d423096d964bd9024b60f5d4683d24425343cda87f6dbe2cb9265773aeeb5589b`

---

## Jerarquía de color / temas

El sistema de diseño tiene un token semántico de color que define el modo (Light/Dark) y el color de marca:
- **Brand** (verde) — paleta principal
- **Accent** (azul) — paleta secundaria/acento

Los componentes pueden tener variantes en ambas paletas más variantes neutras según el contexto.

---

## 1. Botones y Acciones

### `commonButton`
Botón de propósito general. Página: **Button**.

**Jerarquías (prop `Hierarchy`):**
| Jerarquía | Descripción |
|-----------|-------------|
| Primary | Acción principal de la pantalla. Fill sólido de marca. |
| Secondary | Acción secundaria. Sin fill, borde visible. |
| Tertiary (Ghost) | Acción terciaria o de menor énfasis. Sin fill ni borde en reposo. |
| Ghost | Uso interno en componentes complejos. Tinte neutro en hover. |
| Destruction | Acción destructiva o irreversible. Fill de error. |

**Estados:** default · hover · pressed · focus · disabled  
**Uso:** todas las acciones de flujo del usuario.

---

### `iconButton`
Botón solo con ícono. Página: **Button**.

**Variante:** solo estado Ghost.  
**Uso:** exclusivo como átomo dentro de componentes compuestos del SD. No usar directamente en flujos; para flujos usar `commonButton`.  
**Prop `Tooltip`:** `true` = se muestra en hover/focus | `false` = se oculta (modo átomo en composición).

---

### `infoButton`
Botón de información. Página: **Button**.  
**Uso:** acciones secundarias de contexto informativo.

---

### `splitButton`
Botón con dos zonas: acción principal + flecha que despliega un menú de acciones secundarias. Página: **Button**.

**Jerarquías:** Tertiary (borde visible).  
**Tokens:** `comp/splitButton/tertiary/border` · `comp/splitButton/tertiary/content`  
**Uso:** cuando el usuario necesita elegir entre variantes de una misma acción (ej.: descargar, compartir, enviar).

---

### `buttonMenu`
Botón que despliega un menú desplegable. Página: **Menu**.  
**Uso:** acciones con sub-opciones contextuales.

---

### `FAB`
Floating Action Button. Página: **FAB**.  
**Uso:** acción flotante principal en pantallas móviles.

---

### `Link`
Enlace de texto interactivo. Página: **Link**.

**Tipos:**
| Tipo | Comportamiento |
|------|---------------|
| Inside | Redirige dentro de la misma página (o enlace en párrafo) |
| Local | Redirige a otra página del mismo sitio |
| Outside | Redirige a otro sitio |
| Email | Abre ventana de correo |
| Download | Descarga automática |
| Subtle | Jerarquía baja; pie de página o breadcrumb |

**No usar** para acciones en flujo — usar `commonButton` Tertiary.

---

## 2. Formularios e Inputs

### `textField`
Campo de texto de una línea. Página: **Text field**.

**Tamaños:** XS (solo tablas) · S · M · L  
**Validación:**
- A nivel de input: tipo de dato, caracteres permitidos, longitud.
- A nivel de formulario: todos los campos obligatorios al enviar.

**Íconos:** no permitidos en textField; usar dropdown o datepicker.  
**Multilínea:** usar `textarea`.

---

### `textarea`
Área de texto multilínea. Página: **Text area**.

**Redimensionamiento:** solo por el usuario (resize handler).  
**Scroll:** activo en hover con contenido desbordado.  
**Buena práctica:** mostrar siempre el contador de caracteres (ej.: `0/100`).

---

### `password`
Campo de contraseña con validación de seguridad. Página: **Password**.

**Uso:** exclusivo para crear o cambiar contraseña.  
**Incluye:** indicador de nivel de seguridad + requisitos mínimos de ciberseguridad en tiempo real.  
**Mobile:** muestra brevemente el último carácter escrito.

---

### `checkbox`
Casilla de verificación. Página: **Checkbox**.  
**Estados:** unchecked · checked · indeterminate · disabled

---

### `radioButton`
Botón de opción de selección única. Página: **Radio button**.  
**Estados:** unselected · selected · disabled

---

### `toggleSwitch`
Interruptor on/off. Página: **Switch**.

**Tamaños:** XXS (solo tablas desktop) · XS · S · M  
**Usar cuando:**
- Solo hay una opción disponible.
- El cambio es inmediato al interactuar (sin botón de confirmación adicional).
- Las opciones se excluyen mutuamente.

**No usar** si el usuario necesita hacer clic en otro botón para aplicar el cambio.

---

### `dropdownSingleSelectDesktop`
Dropdown de selección única para desktop. Página: **Dropdown**.

---

### `dropdownSingleSelecMobile`
Dropdown de selección única para mobile. Página: **Dropdown**.

**Regla de despliegue:**
- 3 ítems o menos → lista directa bajo el input.
- 4 ítems o más → se abre en `bottomSheet` con overlay.

---

### `dropdownMultiSelectDesktop`
Dropdown de selección múltiple para desktop. Página: **Dropdown**.

---

### `dropdownMultiSelectMobile`
Dropdown de selección múltiple para mobile. Página: **Dropdown**.

**Regla:** igual que `dropdownSingleSelecMobile`; más de 3 opciones → bottomSheet.

---

### `dropdownSearcher`
Dropdown con búsqueda. Página: **Dropdown**.  
**Uso:** cuando hay muchas opciones y el usuario necesita filtrar por texto.

---

### `dockedDatepickerSingle`
Selector de fecha embebido (calendario inline), fecha única. Página: **Date picker**.

**Restricción:** solo tablet y desktop.  
**Formato:** `DD/MM/AA - HH:MM PP`

---

### `dockedDatepickerRange`
Selector de rango de fechas embebido. Página: **Date picker**.  
**Restricción:** solo tablet y desktop.

---

### `modalDatepickerSingle`
Selector de fecha en ventana modal. Página: **Date picker**.

---

### `timePicker`
Selector de hora (docked). Página: **Time picker**.

---

### `Modal timePicker`
Selector de hora en modal. Página: **Time picker**.

---

### `Input Stepper`
Incrementador/decrementador numérico. Página: **Input Stepper**.

---

### `id`
Campo compuesto para ingresar tipo y número de documento de identidad. Página: **ID**.

**Contexto:** diseñado para Colombia (por defecto Cédula de Ciudadanía). Si hay otro mercado, revisar configuración.

---

### `phoneField`
Campo de teléfono con selector de bandera de país. Página: **Phone**.  
Incluye `Flags` como sub-componente.

---

### `FileUpload`
Componente de carga de archivos. Página: **File upload**.

---

## 3. Tarjetas (Cards)

### `buttonCard`
Tarjeta completamente interactiva (toda la superficie es clickeable). Página: **Card**.

**Colores:** 9 variantes  
**Tamaños:** 1 (se adapta al contenido del slot)  
**Estados:** default · hover · pressed · focus · drag  
**Uso:** acciones rápidas o navegación de decisión inmediata (ej.: "Vender", ver categoría).

---

### `productCard`
Tarjeta de producto para ecommerce/marketplace. Página: **Card**.

**Colores:** 1 variante  
**Tamaños:** 2 (S y L)  
**Estados:** default · focus  
**Uso:** catálogos, promociones, marketplace.

---

### `blogCard`
Tarjeta editorial o de noticias. Página: **Card**.

**Colores:** 3 variantes  
**Tamaños:** 5  
**Estados:** default · focus  
**Uso:** portales de contenido, artículos destacados, newsletters.  
**Tooltip:** aparece solo cuando el texto del header se desborda.

---

### `reviewCard`
Tarjeta de reseña o valoración. Página: **Card**.

---

### `wizardCard`
Tarjeta para pasos de asistente (wizard). Página: **Wizard card**.

---

### `Selection Card` / `SingleSelectCardGroup` / `MultiSelectCardGroup`
Tarjeta seleccionable como alternativa visual a radio/checkbox. Página: **Selection Card**.

- `SingleSelectCardGroup` → grupo de selección única
- `MultiSelectCardGroup` → grupo de selección múltiple

---

## 4. Notificaciones

### `Toast`
Notificación efímera temporal. Página: **Notification**.

**Características:** aparece y desaparece automáticamente; no interrumpe el flujo; semántica por color.  
**Detonante:** siempre una acción del usuario (botón).  
**Usar para:** confirmación de una acción (ej.: "Guardado exitosamente").

---

### `Alert`
Notificación del sistema persistente o temporal. Página: **Notification**.

**Características:** no bloquea la interfaz; aparece cerca del componente afectado o al inicio de la vista.  
**Detonante:** siempre un evento del sistema (no una acción del usuario).  
**Semántica:**
- Rojo → error / bloqueo
- Azul → informativo
- Amarillo → advertencia / actualización requerida

---

## 5. Navegación

### `sidebar`
Navegación lateral principal. Página: **Navigation**. Solo desktop.

**Comportamiento:** expandible/colapsable. En estado colapsado muestra tooltips sobre los íconos.  
**Uso:** estructura principal de navegación de la aplicación.

---

### `headerNavBar`
Barra de navegación del encabezado. Página: **Navigation**.

---

### `topNavBar`
Barra de navegación superior. Página: **Navigation**.

---

### `bottomNavBar`
Barra de navegación inferior. Página: **Navigation**. Mobile principalmente.

---

### `breadcrumb`
Ruta de migas de pan. Página: **Breadcrumb**.  
**Uso:** orientación jerárquica del usuario dentro de la app.

---

### `tab`
Pestañas de navegación horizontal. Página: **Tab**.  
**Uso:** cambiar entre vistas relacionadas dentro de una misma sección.

---

## 6. Tablas

### `headerTable`
Encabezado de tabla. Página: **Table**.

### `headerMenu`
Menú contextual en encabezado de tabla. Página: **Table**.

### `cellTable`
Celda de tabla. Página: **Table**.

### `menuCellTable`
Menú contextual en celda de tabla. Página: **Table**.

**Uso conjunto:** `headerTable` + `cellTable` construyen la tabla completa. `menuCellTable` agrega acciones por fila. `headerMenu` agrega opciones de columna.

---

## 7. Paginación

### `commonPagination`
Paginación completa con control de página y tamaño. Página: **Pagination**.

**Muestra:** número de página actual, total de páginas, rango de registros (ej.: "21–30 de 235"), selector de tamaño de página (10/20/50/100).  
**Posición recomendada:** parte inferior de la tabla; derecha en desktop, centrado en mobile.  
**Usar cuando:** hay muchos registros que no caben en una sola vista y se requiere control explícito de página.

---

### `loadPagination`
Paginación incremental "Cargar más". Página: **Pagination**.

**Usar cuando:** el contenido se carga progresivamente sin perder posición (listados, catálogos, blogs).

---

### `blogPagination`
Navegación entre artículos (anterior/siguiente). Página: **Pagination**.  
**Posición:** al final del artículo.

---

## 8. Modales y Paneles

### `Modal`
Dialog modal (interrumpe el flujo). Página: **Modal**.

**Características:** centra la atención del usuario; requiere una acción antes de continuar; usa Slots para contenido variable.  
**Mobile:** slot limitado a íconos de apoyo; para modales grandes usar `bottomSheet`.  
**No usar** dos modales seguidos.  
**No usar** para confirmar acciones del sistema → usar `Toast`.

---

### `sideModal`
Panel lateral no modal (no interrumpe). Página: **Modal**. Solo desktop.

**Overlay:** versión clara (el usuario puede seguir interactuando con el fondo).  
**Cierre:** botón X o clic fuera del panel.  
**Usar para:** filtros de tabla, detalle de contenido.

---

### `bottomSheet`
Panel deslizante desde la parte inferior. Página: **Modal**. Solo mobile.

**No es** un modal de notificación; es contenido adicional no parte del flujo principal.  
**Overlay:** sin overlay (close/minimizado) · con overlay (open/expandido).  
**Se abre desde:** split button u otras acciones que despliegan listas (descargar, compartir, enviar).

---

### `Drawer`
Panel lateral que aparece sobre la interfaz. Página: **Drawer**.

---

## 9. Indicadores de Progreso / Carga

### `progressIndicator`
Indicador circular o de tipo spinner. Página: **Progress Indicator**.

### `Progress bar`
Barra de progreso lineal. Página: **Progress Indicator**.

### `fullScreenLoader`
Cargador de pantalla completa. Página: **Loader**.

---

## 10. Ayuda Contextual

### `tooltip`
Texto de ayuda flotante. Página: **Tooltip**.  
**Aparece en:** hover y focus.

---

### `coachMarkDesktop`
Guía visual para mostrar funcionalidades al usuario. Página: **Coach mark**. Desktop.

---

### `coachMarkMobile`
Guía visual móvil. Página: **Coach mark**. Mobile.

**Importante:** incluye overlay. Para mover la máscara es necesario hacer **detach** del componente.

---

## 11. Badges y Etiquetas

### `Badge`
Indicador numérico o punto de notificación. Página: **Badge**.

---

### `LabeledBadge`
Badge con etiqueta de texto. Componente principal para semaforización de estados. Página: **Badge**.

**Semántica de color:**
| Color | Significado |
|-------|-------------|
| Verde | Éxito · Operativo |
| Azul | Informativo · En marcha |
| Amarillo | Pendiente · Acción requerida · Fase en proceso |
| Rojo | Error · Negado · Interrupción |
| Gris | Deshabilitado · Expirado · Inactivo |

**Usar en:** tablas, listas o tarjetas para indicar el estado de un elemento.

---

### `Chips`
Etiquetas seleccionables o de filtro. Página: **Chip**.

---

### `Token`
Token visual (elemento de UI compuesto de texto + chip/badge). Página: **Token**.

---

## 12. Steppers y Wizards

### `linesStepper`
Stepper de progreso con líneas. Página: **Stepper**.  
**Uso:** flujos con pasos secuenciales claros.

### `wizzardStepper`
Stepper integrado en Drawer/Wizard. Página: **Stepper**.

---

## 13. Carruseles

### `Carrousel`
Carrusel de imágenes. Página: **Carrousel**.

### `ProductCarrousel`
Carrusel de tarjetas de producto. Página: **Carrousel**.

---

## 14. Utilitarios

### `slot`
Placeholder de contenido para composición de componentes complejos. Página: **Utilities**.

### `dividerHorizontal` / `dividerVertical`
Línea separadora horizontal/vertical. Página: **Divider**.

### `overlay`
Fondo oscuro/translúcido para modales y paneles. Página: **Overlay**.

### `accordion`
Contenido colapsable por secciones. Página: **Accordion**.

**Usar para:** reducir carga cognitiva en contenido largo (ej.: FAQ).  
**No usar** para información crítica del flujo actual → plantearlo como un wizard.

### `avatar`
Imagen o iniciales de usuario. Página: **Avatar**.

### `scrollVertical` / `scrollHorizontal`
Barras de scroll. Página: **Scroll**.

### `WritingBar`
Barra de escritura (barra de tooltip de texto). Página: **Writing Bar**.

---

## 15. Componentes de Dispositivo / Sistema

> Estos componentes se usan principalmente para construir maquetas y flujos de pantalla, no para interfaces de producción.

| Componente | Página | Descripción |
|------------|--------|-------------|
| `SystemDeviceStatusBar` | SystemDevice | Barra de estado del dispositivo |
| `SystemDeviceHomeIndicator` | SystemDevice | Indicador home del dispositivo |
| `Keyboard` | SystemDevice | Teclado del dispositivo |
| `Flags` | Phone | Banderas de países (sub-componente de phoneField) |
| `biometrics` | Biometrics | Face ID · Touch ID · Huella dactilar |
| `faceID-iOS` | Biometrics | Face ID específico iOS |
| `onboarding` | Onboarding | Pantallas de bienvenida/introducción |
| `SplashCredinet` | Splash | Pantalla de carga inicial |

---

## Resumen de páginas del archivo Figma

| Página | Componentes principales |
|--------|------------------------|
| Button | commonButton, iconButton, infoButton, splitButton |
| Text field | textField |
| Text area | textarea |
| Password | password |
| Checkbox | checkbox |
| Radio button | radioButton |
| Switch | toggleSwitch |
| Dropdown | dropdownSingleSelectDesktop/Mobile, dropdownMultiSelectDesktop/Mobile, dropdownSearcher |
| Date picker | dockedDatepickerSingle, dockedDatepickerRange, modalDatepickerSingle, timePicker |
| Time picker | timePicker, Modal timePicker |
| Input Stepper | Input Stepper |
| ID | id |
| Phone | phoneField, Flags |
| File upload | FileUpload |
| Card | buttonCard, productCard, blogCard, reviewCard, wizardCard |
| Selection Card | Selection Card, SingleSelectCardGroup, MultiSelectCardGroup |
| Table | headerTable, headerMenu, cellTable, menuCellTable |
| Notification | Toast, Alert |
| Navigation | sidebar, headerNavBar, topNavBar, bottomNavBar |
| Breadcrumb | breadcrumb |
| Tab | tab |
| Modal | Modal, sideModal, bottomSheet |
| Drawer | Drawer |
| Pagination | commonPagination, loadPagination, blogPagination |
| Progress Indicator | progressIndicator, Progress bar |
| Loader | fullScreenLoader |
| Tooltip | tooltip |
| Coach mark | coachMarkDesktop, coachMarkMobile |
| Badge | Badge, LabeledBadge |
| Chip | Chips |
| Token | Token |
| Accordion | accordion |
| Stepper | linesStepper, wizzardStepper |
| Carrousel | Carrousel, ProductCarrousel |
| Scroll | scrollVertical, scrollHorizontal |
| Link | Link |
| Avatar | avatar |
| Overlay | overlay |
| Biometrics | biometrics, faceID-iOS |
| Onboarding | onboarding |
| Splash | SplashCredinet |
| SystemDevice | SystemDeviceStatusBar, SystemDeviceHomeIndicator, Keyboard |
| Writing Bar | WritingBar |
| Utilities | slot |

---

## Notas para la migración React → Angular

- Los nombres de componentes usan **camelCase** (ej.: `commonButton`, `textField`).
- Cada componente puede tener variantes específicas de **dispositivo** (Desktop vs Mobile); revisar siempre si el componente tiene versión separada para cada plataforma.
- Los **tokens semánticos** de color están en la colección `Semantic Theme Tokens` y deben usarse vía variables CSS.
- El SD tiene una librería hermana: **1. Atomic - Foundations** que contiene los tokens base (tipografía, colores primitivos, breakpoints, grids).
- Si un componente tiene **descripción en Figma** con reglas de uso especiales, esas reglas están documentadas arriba. Para los que no tienen descripción, se compartirá la documentación específica en su momento.
