# Migración de Vespera a Debian

Fecha de preparación: 4 de diciembre de 2026.

## Fuente del proyecto
El repositorio GitHub Elamo51/Vespera es la fuente principal del proyecto.
La nueva máquina de desarrollo se instalará desde cero con Debian Stable.
La antigua VM Kubuntu se conserva como referencia y no debe actualizarse
ni transformarse en la instalación definitiva de Vespera.

## Archivos conservados y tratamiento

- README.md y docs/: documentación y decisiones del proyecto.
- branding/logo/: identidad gráfica propia que se debe conservar.
- branding/theme/Vespera/: prototipo del tema Plasma. Todavía contiene
  referencias heredadas de Kubuntu y Candy Icons. No está listo para
  instalarse en Debian ni incluirse en una ISO.
- config/estado/: capturas de configuración de KDE procedentes de Kubuntu.
  Se conservan como referencia, pero no se deben copiar íntegramente
  al nuevo usuario Debian.
- scripts/: herramientas iniciales que deben revisarse y probarse en Debian.
- packages/: lista inicial de paquetes que debe revisarse antes de usarla.
- build/ y config/: estructura inicial que se desarrollará para live-build.

## Migración

1. Crear una VM nueva e independiente con Debian Stable AMD64 y KDE Plasma.
2. Configurar Git y una clave SSH nueva en esa VM.
3. Clonar este repositorio desde GitHub.
4. Revisar y adaptar las configuraciones heredadas en Debian.
5. Preparar la construcción de la ISO mediante live-build.
6. Probar cada componente antes de incorporarlo a la ISO.

## Precauciones

- No borrar la VM Kubuntu antigua hasta verificar la migración.
- No aplicar config/estado directamente sobre Debian.
- No asumir que el tema Plasma actual es compatible sin revisarlo.
- No ejecutar scripts ni instalar listas de paquetes sin validarlos.
- No generar la ISO definitiva hasta completar las pruebas.
