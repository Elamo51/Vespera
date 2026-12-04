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

## Primera imagen técnica

La primera configuración usa:
- Debian Trixie AMD64.
- Imagen ISO híbrida.
- Firmware disponible desde `non-free-firmware`.
- Sistema Live mínimo.
- Debian Installer Live provisional para validar la cadena de instalación.

Esta imagen no contiene KDE Plasma ni branding. No representa
la selección definitiva de Vespera ni confirma que Debian Installer
vaya a ser el instalador final. Calamares sigue siendo el candidato.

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
