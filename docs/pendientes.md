# Hoja de ruta de Vespera

## P0 - Infraestructura y primera prueba técnica

- [x] Instalar Debian 13 Trixie con KDE Plasma en VirtualBox.
- [x] Configurar autenticación SSH de GitHub.
- [x] Clonar el repositorio en Debian.
- [x] Crear la especificación inicial.
- [x] Instalar herramientas de live-build.
- [x] Crear configuración reproducible de live-build.
- [x] Definir la lista de paquetes para el sistema Live y el instalado.
- [ ] Construir y comprobar la primera ISO técnica.
- [ ] Probar arranque BIOS y UEFI en una VM nueva.
- [ ] Probar instalación y reinicio con el instalador provisional.
- [ ] Documentar errores y resultados reales.

## P1 - Sistema Vespera

- [x] Definir Vespera Dark como único tema oficial; sin modo claro ni variante clara.

- [ ] Integrar KDE Plasma en la imagen.
- [ ] Definir listas Standard y Lite.
- [ ] Evaluar y configurar Calamares.
- [ ] Preparar instalación sin conexión.
- [ ] Configurar detección de otros sistemas.
- [x] SDDM: diseño, barra, teclado manual, autenticación y sesiones Wayland/X11 probados.
- [ ] Branding restante: splash, Plymouth, tema Plasma e iconos.
- [ ] Integrar Timeshift con pkexec.
- [ ] Integrar Kup.
- [ ] Configurar Flathub en Discover y probar la gestión de Flatpak.
- [ ] Auditar servicios y niveles de privacidad.
- [ ] Definir actualizaciones y gestión de kernels.
- [ ] Probar en VM y hardware real.

## P2 - Experiencia de usuario

- [ ] App de bienvenida.
- [ ] Detección de hardware y recomendación de perfil.
- [ ] Completar y validar el diseño único: panel superior y dock inferior.
- [ ] Firewall con interfaz.
- [ ] Panel de hardware.
- [ ] Matriz de compatibilidad ampliada.

## P3 - Mejoras futuras

- [ ] Evaluar KDE Rounded Corners.
- [ ] Valorar una capa visual sobre Discover.
- [ ] Ampliar Vespera Icons.
- [ ] Valorar módulos propios de Calamares.

## Cuestiones abiertas

- Definir nombre o seudónimo de atribución.
- Decidir si KDE Rounded Corners se pospone.
- Determinar aplicaciones opcionales incluidas sin Internet.
- Elegir firewall gráfico.
- Definir qué actualizaciones requieren snapshot previo.
- Resolver espacio y mínimo de snapshots de Timeshift en Lite.
