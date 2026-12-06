# Migración de Vespera a Debian

**Fecha:** 4 de diciembre de 2026.
**Estado:** migración del entorno de desarrollo completada.

## Entorno anterior
- Kubuntu 26.04.1 en VirtualBox.
- Windows 11 como sistema anfitrión.
- Repositorio privado en el momento de la migración (actualmente público).

La VM anterior queda como referencia histórica. No será la base
de la distribución.

## Nuevo entorno
- Debian 13 Trixie.
- KDE Plasma.
- Arquitectura AMD64.
- VirtualBox.
- Usuario de trabajo: dev.
- Repositorio: `Elamo51/Vespera`.
- Rama: `main`.
- Autenticación: SSH Ed25519.

## Migración realizada
1. Instalación limpia de Debian con KDE Plasma.
2. Configuración de Git y SSH.
3. Alta de la clave pública en GitHub.
4. Prueba de autenticación SSH satisfactoria.
5. Clonado del repositorio en `~/vespera`.
6. Comprobación de la rama y del estado inicial.

## Trabajo pendiente
- Mantener la documentación alineada con las decisiones vigentes.
- Revisar archivos heredados de Kubuntu antes de utilizarlos.
- No aplicar configuraciones antiguas directamente.
- Preparar y probar live-build.
- Construir y probar una imagen técnica de escritorio; el instalador Debian Live sigue siendo provisional.

La migración del entorno no significa que la distribución esté
construida ni que sus funciones hayan sido probadas.
