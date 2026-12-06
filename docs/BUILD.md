# Construcción de Vespera

## Herramienta

Vespera utiliza `live-build`, mantenido por el proyecto Debian Live.

## Organización

- `build/auto/config`: opciones reproducibles de live-build.
- `build/config/package-lists/`: paquetes que formarán parte de la imagen.
- `build/config/includes.chroot/`: archivos que se incorporarán al sistema live.
- `build/config/hooks/`: scripts de personalización por fases.
- `build/`: espacio de trabajo y resultados de construcción.

Los archivos superiores `build/config/binary`, `bootstrap`, `chroot`,
`common` y `source` son generados por `lb config`; no se editan
manualmente ni se versionan.

`packages/base.txt` y `scripts/instalar-paquetes.sh` son auxiliares
del entorno anfitrión, no las listas de paquetes de la ISO.

## Primera imagen técnica de escritorio

La primera ISO técnica se ampliará para incluir un escritorio KDE Plasma.
Todavía no se ha construido ni probado.

### Composición prevista

- Debian 13 Trixie AMD64.
- KDE Plasma: `plasma-desktop` y `plasma-workspace`.
- KWin para Wayland y X11.
- SDDM y teclado virtual Qt.
- NetworkManager y Plasma Network Management.
- PipeWire, WirePlumber y Plasma Audio.
- Dolphin, Konsole y VLC.
- Discover con backend Flatpak y el paquete Flatpak.

Flathub todavía debe configurarse y probarse por separado; instalar
el backend de Discover no añade automáticamente el remoto.

### Listas de paquetes

- `vespera-minimal.list.chroot`: utilidades del entorno Live.
- `vespera-desktop.list.chroot_install`: paquetes presentes tanto
  en el sistema Live como en el sistema instalado.

El sufijo `.list.chroot_install` está documentado por Debian Live
para configuraciones que utilizan `--debian-installer live`.

`packages/base.txt` y `scripts/instalar-paquetes.sh` instalan
herramientas en el entorno anfitrión de desarrollo; no definen
los paquetes de la ISO.

### Integración visual

La lista de paquetes instala SDDM y sus dependencias, pero no significa
que el tema visual Vespera ya esté copiado y activado automáticamente
durante la construcción de la ISO.

El instalador de equipo existe por separado en
`scripts/instalar-vespera-equipo.sh`. Su integración como hook o
inclusión de live-build todavía debe implementarse y probarse.

La primera imagen seguirá utilizando Debian Installer Live de forma
provisional. Calamares continúa siendo el candidato para el instalador
definitivo.

La ISO aún no se ha construido ni probado.

## Construcción

Desde el directorio `build/`:

```bash
sudo lb build 2>&1 | tee build.log
```

No se debe construir desde otra carpeta. No se debe ejecutar `lb clean`
sin entender qué fases y cachés se van a eliminar.

## Validación

Probar la ISO en una máquina virtual nueva:
1. Arranque UEFI.
2. Arranque BIOS si procede.
3. Inicio del sistema Live.
4. Instalación provisional.
5. Reinicio y comprobación del sistema instalado.

Registrar versión, errores y resultado real. La prueba en VirtualBox
no sustituye las pruebas en hardware físico.
