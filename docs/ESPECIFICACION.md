# Vespera Linux - Especificación

**Fecha:** 4 de diciembre de 2026.
**Estado:** diseño del proyecto. No implica que las funciones estén implementadas.

## 1. Objetivo

Vespera Linux será una distribución personal basada en Debian Stable
con KDE Plasma. Estará orientada a usuarios principiantes e intermedios
y al uso diario, estudios, trabajo, programación, videojuegos,
multimedia y productividad.

Prioridades: estabilidad, seguridad, facilidad de uso y mantenimiento.

La ISO definitiva no se publicará hasta que las funciones estén
definidas, implementadas y suficientemente probadas.

## 2. Plataforma

- Base: Debian 13 Trixie.
- Arquitectura: AMD64.
- Escritorio exclusivo: KDE Plasma.
- Gestor de inicio: SDDM.
- Sesión predeterminada: Wayland.
- Alternativa: X11.
- Sistema de archivos previsto: EXT4.
- Paquetes principales: APT/DEB.
- Flatpak como complemento, con Flathub integrado en Discover.
- Sin Snap.
- Sin Debian Testing ni Sid.

Se utilizarán paquetes oficiales de Debian. No se añadirán repositorios
externos para NVIDIA sin consentimiento.

## 3. Filosofía

- Estabilidad antes que novedades.
- Componentes existentes y mantenidos antes que herramientas propias.
- Evitar aplicaciones duplicadas y servicios innecesarios.
- Utilizar las funciones nativas de KDE Plasma.
- No imitar macOS ni otras distribuciones.
- No prometer compatibilidad o funciones que no hayan sido probadas.

## 4. Perfiles

Solo habrá dos perfiles:

**Standard**
- Efectos, animaciones, transparencias y desenfoques de Plasma.
- Experiencia visual completa.

**Lite**
- Reducción de efectos, animaciones y desenfoques.
- Indexación configurable.
- Menos servicios opcionales.
- Mismas funciones esenciales.

La recomendación automática será local, voluntaria y transparente.
Tendrá en cuenta RAM, CPU, GPU, almacenamiento y resolución.

## 5. Instalación

Calamares es el candidato para el instalador definitivo.

Se contemplan dos modalidades:

**Sencilla**
- Borrar el disco.
- Instalar junto a otro sistema únicamente cuando sea seguro.

**Personalizada**
- Configuración manual de particiones.
- Selección individual de aplicaciones.

Requisitos:
- Funcionamiento sin Internet con un sistema básico completo.
- Idioma, teclado y zona horaria configurables.
- Usuario con sudo y contraseña obligatoria.
- Sin acceso directo a root.
- Inicio automático opcional, con advertencia.
- Detección de otros sistemas mediante os-prober.
- Sin cifrado de disco en el instalador.

BitLocker, RAID, cifrado previo y situaciones que no puedan
identificarse con seguridad deben impedir cualquier automatización
peligrosa.

## 6. Aplicaciones

Incluidas:
- Dolphin.
- Konsole.
- VLC.

Okular será recomendado, pero no obligatorio.

El resto se ofrecerá por categorías y selección individual.
El navegador se elegirá durante la instalación o la bienvenida.

Se priorizarán aplicaciones KDE cuando exista una alternativa
adecuada. No se instalará otro escritorio ni aplicaciones duplicadas
sin una necesidad justificada.

## 7. Actualizaciones

- Seguridad automática cuando sea seguro.
- Actualizaciones normales con aviso y confirmación.
- Sin reinicios inesperados.
- Sin saltos automáticos de versión mayor de Debian.
- Mantener las dos versiones anteriores del kernel cuando sea viable.
- Flatpak se gestionará desde Discover.

## 8. Identidad visual

Logotipo propio: V geométrica, trazo grueso redondeado y círculo
superior, con degradado violeta-magenta.

Tema visual oficial: **Vespera Dark**. Será el único tema y esquema de colores oficial de la distribución. No habrá modo claro ni variante clara oficial.

Paleta oficial Vespera Dark:
- Fondo: #100B1C
- Panel: #181029
- Superficie elevada: #241A3D
- Texto: #F3ECFF
- Texto secundario: #B9AAD8
- Violeta: #B875DC
- Magenta: #E0409F
- Coral: #FF7A59
- Naranja: #FFA94D
- Turquesa: #2DD4BF
- Azul informativo: #4C8DFF
- Error: #FF5470


Radios permitidos: 8, 12, 16 y 24 px.

Se aplicará la identidad a Plymouth, SDDM, pantalla de bienvenida,
tema Plasma, Konsole, iconos, instalador y fondos.

Iconos propios únicamente para elementos esenciales. Breeze será
la alternativa predeterminada. Se respetarán las marcas y licencias
de terceros.

El escritorio tendrá un único diseño oficial de Vespera, basado
en KDE Plasma nativo. Tendrá un panel superior principal con reloj,
controles y widgets del sistema, y un dock inferior centrado con
lanzadores y tareas. El escritorio estará vacío por defecto.
No habrá diseños alternativos. El usuario podrá personalizar el
panel, el dock, Dolphin y los escritorios virtuales.

## 9. Seguridad y privacidad

Tres niveles reversibles:
- Equilibrado.
- Privado.
- Máxima privacidad.

Cada nivel explicará sus cambios y consecuencias.

Antes de desactivar servicios se realizará una auditoría para evitar
afectar al funcionamiento normal.

- Sin telemetría ni diagnósticos automáticos propios.
- Informes manuales y con consentimiento.
- Secure Boot nunca se desactivará automáticamente.
- Controlador propietario NVIDIA solo con consentimiento.
- Firewall configurable mediante interfaz gráfica pendiente de elección.

## 10. Copias de seguridad

No se desarrollará un motor propio.

**Sistema y configuración**
- Timeshift en modo rsync sobre EXT4.
- Copia inicial durante el primer arranque.
- Objetivo de mínimo dos snapshots.
- Destino recomendado: unidad física independiente.
- No eliminar una copia anterior sin verificar la nueva.
- Autorización gráfica mediante pkexec.

**Archivos personales**
- Kup como solución predeterminada.
- Copia de /home completa, con exclusiones revisables.
- Frecuencia semanal por defecto.
- Cifrado opcional.
- Déjà Dup solo bajo demanda para copias en la nube.
- Sin integración NAS en la primera versión.

Centro único de Copias de seguridad con estado y accesos a Timeshift
y Kup. La viabilidad de dos snapshots, especialmente en Lite,
debe comprobarse.

## 11. Herramientas propias futuras

- Aplicación de bienvenida en Qt/QML con Kirigami.
- Configuración de privacidad, perfil, copias, aplicaciones y NVIDIA.
- Panel de hardware: comprobar primero si KInfoCenter es suficiente.
- Capa visual propia sobre Discover solo si se justifica.

No se desarrollará un entorno de escritorio ni widgets propios.

## 12. Pruebas

Debe existir una matriz con resultados reales para:
- NVIDIA, AMD e Intel.
- Secure Boot.
- Wayland y X11.
- Multimonitor y escalado.
- Steam, OBS y gaming.
- Suspensión y reanudación.
- Wi-Fi, Bluetooth, audio e impresoras.
- Timeshift y Kup.
- Instalación y restauración.
- Perfil Lite en equipos modestos.

Distinguir las pruebas posibles en VirtualBox de las que requieren
hardware real.

## 13. Licencias y publicación

- Código propio: 0BSD (`LICENSE`).
- Arte propio: CC0 1.0 (`LICENSE-ARTE.md`).
- Componentes de Debian, KDE y terceros: conservan sus licencias.

El paquete Look-and-Feel contiene código y recursos gráficos con
licencias diferentes. En los metadatos de KDE se declara `Custom`;
el alcance de cada licencia se especifica en los archivos anteriores.

Antes de publicar se revisarán las obligaciones de redistribución,
marcas, firmware y avisos legales.

## 14. Decisiones pendientes

Las decisiones que todavía no están cerradas se mantienen en
la [hoja de ruta del proyecto](pendientes.md).

Cuestiones abiertas:

- Definir el nombre o seudónimo de atribución.
- Decidir si se incorpora KDE Rounded Corners.
- Determinar las aplicaciones opcionales disponibles sin conexión.
- Elegir una interfaz gráfica para el firewall.
- Definir qué actualizaciones necesitan un snapshot previo.
- Resolver el espacio y el mínimo de snapshots de Timeshift en Lite.

