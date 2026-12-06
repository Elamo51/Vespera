# Configuración de Debian Live de Vespera

Esta carpeta contiene el espacio de trabajo de live-build.

La configuración reproducible está en `auto/config`.
Las listas de paquetes se guardan en `config/package-lists/`.

Los archivos superiores generados dentro de `config/`, así como
chroot, binary, cache, logs e ISO, no se versionan.

La primera imagen prevista será una prueba técnica de escritorio con KDE Plasma, SDDM y sesiones Wayland/X11.

La lista de paquetes de escritorio se define en `config/package-lists/vespera-desktop.list.chroot_install`.
El tema visual Vespera todavía no está integrado automáticamente en la imagen.
El instalador Debian Live sigue siendo provisional.

La ISO aún no se ha construido ni probado.
