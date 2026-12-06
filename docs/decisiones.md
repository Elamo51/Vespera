# Decisiones vigentes de Vespera

## Sistema
- Debian 13 Trixie como base de desarrollo de la primera versión.
- KDE Plasma como único entorno de escritorio.
- SDDM como gestor de inicio.
- AMD64.
- Wayland por defecto; X11 como alternativa.
- EXT4 como sistema de archivos previsto.
- APT/DEB como formato principal.
- Flatpak como complemento.
- Sin Snap, Debian Testing ni Sid.

## Diseño
- Un único tema oficial: Vespera Dark.
- No habrá modo claro ni variante clara oficial.
- Identidad propia basada en el logotipo V.
- Paleta violeta-magenta definida en `docs/estilo.md`.
- Iconos propios solo para elementos esenciales.
- Breeze como alternativa.
- Un único diseño oficial: panel superior principal y dock inferior centrado.
- Sin imitar macOS ni otras marcas.

## Instalación y cuentas
- Calamares como candidato, pendiente de pruebas.
- Modos sencillo y personalizado.
- Instalación básica sin conexión.
- Usuario sudo, contraseña obligatoria y sin acceso root directo.
- Sin cifrado de disco en el instalador.
- os-prober activado por Vespera.

## Aplicaciones
- Dolphin, Konsole y VLC incluidos.
- Okular recomendado.
- Navegador no obligatorio.
- Aplicaciones opcionales por categorías.

## Copias
- Timeshift para sistema y configuración.
- Kup para datos personales.
- Déjà Dup solo bajo demanda para nube.
- Sin motor propio ni NAS en v1.

## Privacidad
- Equilibrado, Privado y Máxima privacidad.
- Sin telemetría propia automática.
- Cambios reversibles y explicados.

## Licencias
- Código propio: 0BSD (`LICENSE`).
- Arte propio: CC0 1.0 (`LICENSE-ARTE.md`).
- Componentes externos: conservan sus licencias.

## Construcción
- live-build para generar imágenes Debian Live.
- Configuración versionada en `build/auto/config`.
- Listas de paquetes del sistema dentro de `build/config/package-lists`.
- Primera ISO técnica separada de la ISO definitiva.

Las cuestiones abiertas están en `docs/pendientes.md`.
