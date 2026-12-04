# Identidad visual de Vespera

**Estado:** guía visual en desarrollo.  
**Proyecto:** Vespera Linux.  
**Archivo de referencia:** `docs/estilo.md`

## 1. Filosofía visual

Vespera debe tener una identidad propia, moderna, minimalista y coherente.

El diseño debe transmitir personalidad sin resultar recargado. Se priorizarán la claridad, la legibilidad, la comodidad de uso y la consistencia entre los diferentes componentes del sistema.

Principios:

- Mantener una identidad visual reconocible en todo el sistema.
- Utilizar el violeta y el magenta como colores principales de marca.
- Mantener una interfaz limpia, evitando elementos decorativos innecesarios.
- Utilizar animaciones suaves y efectos moderados.
- Priorizar las funciones nativas de KDE Plasma.
- Evitar imitar la apariencia de otras distribuciones, sistemas operativos o marcas.

Vespera tendrá un único tema oficial: **Vespera Dark**. La identidad visual y la interfaz estarán diseñadas alrededor de la paleta oscura. No se desarrollará un modo claro ni una variante clara oficial.

## 2. Logotipo

**Archivo principal:** `branding/logo/vespera.svg`

El logotipo consiste en una V geométrica formada por un trazo grueso, con extremos y uniones redondeados, acompañada de un círculo situado encima, entre sus dos brazos.

Características:

- Fondo transparente.
- Degradado de violeta a magenta.
- Trazos gruesos y redondeados.
- Geometría sencilla y reconocible.

Colores del degradado:

- Inicio: `#B875DC`.
- Final: `#E0409F`.

El logotipo debe conservar sus proporciones, geometría y colores. No se debe deformar ni modificar arbitrariamente.

Se utilizará en los diferentes elementos de identidad de Vespera, como el Splash, SDDM, Plymouth, fondos, instalador y recursos propios.

## 3. Paleta de colores

### 3.1. Tema oficial: Vespera Dark

| Elemento | Color |
|---|---|
| Fondo principal | `#100B1C` |
| Paneles | `#181029` |
| Superficies elevadas | `#241A3D` |
| Texto principal | `#F3ECFF` |
| Texto secundario | `#B9AAD8` |
| Violeta principal | `#B875DC` |
| Magenta | `#E0409F` |
| Coral | `#FF7A59` |
| Naranja | `#FFA94D` |
| Turquesa | `#2DD4BF` |
| Azul informativo | `#4C8DFF` |
| Error | `#FF5470` |

### 3.2. Uso de los colores

- El violeta será el color de marca y el principal acento visual.
- El magenta complementará al violeta y se utilizará en degradados y detalles.
- El coral y el naranja se reservarán para acentos puntuales.
- El turquesa podrá identificar estados positivos.
- El azul se utilizará para información y elementos informativos.
- El rojo se reservará para errores y situaciones que requieran atención.
- Los fondos y superficies deberán mantener una jerarquía visual clara.
- El texto principal y secundario deberán distinguirse correctamente.

No se deben utilizar todos los colores simultáneamente por motivos decorativos. Los colores de estado deben conservar un significado coherente en las diferentes aplicaciones.

Los textos sobre superficies violetas o magentas deberán utilizar una combinación con contraste suficiente. Se priorizará el texto oscuro cuando corresponda.

## 4. Superficies y jerarquía visual

La interfaz utilizará diferentes niveles de profundidad:

- **Fondo:** superficie general sobre la que se organiza el escritorio.
- **Panel:** superficie destinada a los elementos persistentes de navegación y estado.
- **Superficie elevada:** menús, ventanas emergentes, controles y elementos que necesitan destacar sobre el fondo.

Se evitará utilizar demasiados colores o niveles de profundidad diferentes en una misma ventana.

Los menús, diálogos, notificaciones y elementos emergentes deberán integrarse visualmente con el resto del entorno.

## 5. Esquinas y geometría

Se utilizarán cuatro radios de referencia:

- 8 px.
- 12 px.
- 16 px.
- 24 px.

Se aplicarán de acuerdo con el tamaño y la función del elemento.

Criterios:

- Esquinas coherentes en ventanas, menús y controles.
- Evitar combinar radios diferentes sin una razón visual.
- Mantener una apariencia moderna sin redondear excesivamente todos los elementos.
- Respetar los componentes nativos de KDE cuando una modificación pueda perjudicar su funcionamiento.

Para conseguir esquinas redondeadas se estudiarán los temas SVG de Plasma y las decoraciones Aurorae.

KDE Rounded Corners queda como experimento opcional, pendiente de comprobar su compatibilidad y mantenimiento.

## 6. Ventanas y decoración

Las ventanas deben integrarse con la identidad visual de Vespera.

Se buscará:

- Decoración limpia y moderna.
- Bordes y esquinas coherentes.
- Diferenciación clara entre ventana activa e inactiva.
- Sombras moderadas.
- Transparencias y desenfoques sin exageraciones.
- Controles de ventana reconocibles y consistentes.

Se investigarán las posibilidades de Aurorae para desarrollar una decoración propia.

No se establecerán todavía valores definitivos para sombras, transparencias o desenfoques. Se decidirán después de probarlos en KDE Plasma.

## 7. Paneles y escritorio

Vespera utilizará KDE Plasma nativo, sin desarrollar un entorno de escritorio propio.

El panel principal estará situado en la parte inferior.

Se contemplan tres diseños:

1. **Moderno:** distribución visual contemporánea, compacta y centrada en facilitar el acceso a las aplicaciones.
2. **Clásico:** distribución tradicional, con los elementos principales organizados de forma familiar.
3. **Minimalista:** distribución sencilla, con menos elementos visibles y mayor protagonismo del espacio de trabajo.

El usuario podrá elegir entre mantener el panel siempre visible o utilizar el autoocultamiento.

Los tres diseños deberán conservar una misma identidad visual y utilizar componentes nativos de Plasma.

El escritorio estará vacío por defecto, sin iconos innecesarios.

Se permitirán la configuración de escritorios virtuales, la vista general de ventanas y las funciones propias de Plasma.

## 8. Widgets y elementos de interfaz

Se priorizarán los widgets originales de KDE Plasma.

Se buscará una apariencia coherente en:

- Reloj y calendario.
- Volumen y controles de audio.
- Conexiones de red.
- Batería y energía.
- Notificaciones.
- Portapapeles.
- Menú de aplicaciones.
- Lanzadores.
- Controles multimedia.
- Menús y ventanas emergentes.

Los widgets deberán integrarse con los colores y superficies de Vespera sin perder su funcionalidad original.

No se crearán widgets propios salvo que exista una necesidad real que no pueda resolverse con los componentes disponibles.

## 9. Iconografía

Se desarrollará una colección propia llamada **Vespera Icons**.

Será una colección híbrida basada principalmente en SVG.

Los iconos propios se reservarán para los elementos esenciales:

- Carpetas y variantes de carpetas de usuario.
- Archivos genéricos.
- Archivos de texto.
- Archivos desconocidos.
- Dolphin y gestión de archivos.
- Konsole.
- Configuración del sistema.
- Discover.
- Papelera llena y vacía.
- Inicio.
- Unidades y discos.

El resto de aplicaciones y tipos de archivo utilizarán el tema heredado.

**Tema alternativo inicial: Breeze.**

Criterios gráficos:

- Diseño limpio y reconocible.
- Degradados violetas y magentas muy sutiles cuando aporten valor.
- Evitar colores excesivamente brillantes.
- Mantener consistencia en grosores, proporciones y formas.
- No redibujar ni imitar iconos de marcas de terceros.
- Respetar las licencias y marcas originales.

La colección inicial tendrá aproximadamente 18 iconos esenciales.

## 10. Tipografía

La tipografía deberá ser moderna, legible y coherente con la identidad visual.

Se buscará:

- Buena legibilidad en diferentes tamaños.
- Diferenciación clara entre títulos, texto normal y texto secundario.
- Pesos tipográficos equilibrados.
- Buena visualización en pantallas de diferentes resoluciones.
- Soporte adecuado para caracteres y símbolos.

La familia tipográfica definitiva, los tamaños y los pesos quedan pendientes de investigación y pruebas.

## 11. Animaciones y efectos

Las animaciones deben transmitir fluidez y aportar información visual.

Criterios:

- Transiciones suaves.
- Duraciones equilibradas.
- Evitar movimientos bruscos.
- Evitar animaciones excesivas o innecesarias.
- Mantener una experiencia fluida.
- Permitir reducir los efectos en el perfil Lite.

Los efectos de transparencia, desenfoque y animación deberán ser coherentes entre ventanas, paneles, menús y notificaciones.

Se buscará un equilibrio entre apariencia y rendimiento.

## 12. Fondos de pantalla

Vespera contará con fondos de pantalla propios.

Deberán seguir la identidad visual de la distribución:

- Paleta violeta y magenta.
- Estética moderna y minimalista.
- Composiciones limpias.
- Integración con el logotipo sin saturar la imagen.
- Buena legibilidad de los elementos del escritorio.

Se evitarán recursos visuales pertenecientes a otras distribuciones, videojuegos, sistemas operativos o marcas.

La colección y sus formatos definitivos están pendientes de diseño.

## 13. Pantallas del sistema

La identidad visual deberá mantenerse en las diferentes fases de inicio y acceso al sistema.

### Splash de Plasma

Se utilizará el logotipo de Vespera sobre el fondo oscuro `#100B1C`, con una transición suave.

El prototipo existente se encuentra en:

`branding/theme/Vespera/contents/splash/Splash.qml`

### SDDM

Se desarrollará un tema de inicio de sesión propio.

Deberá integrar el logotipo, la paleta de colores, la tipografía y los elementos de acceso de forma coherente.

### Plymouth

Se desarrollará una pantalla de arranque propia que mantenga la identidad visual desde el inicio del sistema.

El diseño de SDDM y Plymouth todavía está pendiente de implementación y pruebas.

## 14. Aplicaciones KDE

Se priorizará una experiencia visual coherente entre las aplicaciones KDE incluidas en Vespera.

Se utilizarán los mecanismos de personalización disponibles en KDE para los esquemas de colores, iconos, fuentes y estilos.

Las aplicaciones deberán conservar su funcionalidad y legibilidad.

No se impondrán modificaciones visuales que provoquen incompatibilidades o problemas de uso.

## 15. Accesibilidad y consistencia

La apariencia nunca deberá perjudicar la facilidad de uso.

Se comprobará:

- Contraste suficiente entre texto y fondo.
- Diferenciación de estados y controles.
- Legibilidad en diferentes resoluciones.
- Coherencia de la apariencia oscura entre Plasma y las aplicaciones compatibles.
- Visibilidad de botones, menús y elementos interactivos.
- Ausencia de información transmitida exclusivamente mediante colores.

Los componentes deberán seguir siendo reconocibles y utilizables.

## 16. Organización de los recursos visuales

Los recursos propios se organizarán dentro de `branding/`.

Estructura prevista:

- `branding/logo/`: logotipo principal y variantes.
- `branding/theme/Vespera/`: tema global de KDE Plasma.
- `branding/icons/`: colección Vespera Icons.
- `branding/wallpapers/`: fondos de pantalla.
- `branding/sddm/`: tema del gestor de inicio de sesión.
- `branding/plymouth/`: tema de arranque.

Los archivos de configuración personales utilizados como referencia se conservarán separados de los recursos definitivos distribuibles.

Se revisarán las licencias antes de incorporar recursos externos.

## 17. Estado de desarrollo

### Decidido

- Identidad basada en la V geométrica.
- Paleta principal violeta-magenta.
- Un único tema oficial: **Vespera Dark**.
- No habrá modo claro ni variante clara oficial.
- Radios de 8, 12, 16 y 24 px.
- Diseño moderno, minimalista y coherente.
- Animaciones suaves.
- Iconos propios solo para elementos esenciales.
- Breeze como alternativa.
- Tres diseños de escritorio.
- Panel inferior.
- Escritorio vacío por defecto.
- Uso de componentes nativos de KDE Plasma.

### En desarrollo

- Adaptación del tema global Vespera.
- Esquema de colores propio Vespera Dark.
- Distribución de paneles y widgets.
- Splash de Vespera.

### Pendiente de diseñar, investigar o probar

- Tipografía definitiva.
- Valores de sombras y transparencias.
- Fondos de pantalla.
- Decoración de ventanas mediante Aurorae.
- SDDM.
- Plymouth.
- Colección inicial de iconos.
- Los tres diseños definitivos de escritorio.
- Compatibilidad y comportamiento en diferentes versiones de Plasma.

Las propuestas pendientes no deberán tratarse como decisiones cerradas.
