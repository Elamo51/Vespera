# Migración de Vespera a Debian

**Fecha:** 4 de diciembre de 2026  
**Estado:** Preparación de la migración.

## 1. Objetivo

Trasladar el desarrollo de Vespera Linux desde la antigua máquina virtual Kubuntu a una instalación limpia de Debian Stable.

El repositorio privado de GitHub `Elamo51/Vespera` será la fuente principal del proyecto. La nueva máquina Debian será el entorno de desarrollo principal.

## 2. Entorno anterior

- Sistema: Kubuntu 26.04.1.
- Virtualización: VirtualBox.
- Equipo anfitrión: Windows 11.
- Repositorio: GitHub.
- Rama principal: `main`.

La antigua máquina virtual se conservará como referencia. No se utilizará como base de la distribución definitiva.

## 3. Contenido del repositorio

Se conserva el trabajo existente, clasificándolo según su utilidad:

- `README.md`: presentación del proyecto.
- `docs/`: documentación, decisiones, estilo y tareas pendientes.
- `branding/logo/`: logotipo original de Vespera.
- `branding/theme/Vespera/`: prototipo del tema KDE Plasma, pendiente de adaptación y limpieza.
- `config/estado/`: configuraciones procedentes de Kubuntu que se conservarán como referencia, sin aplicarlas directamente a Debian.
- `scripts/`: scripts iniciales pendientes de revisión y pruebas.
- `packages/`: lista inicial de paquetes que deberá revisarse.
- `build/`: espacio reservado para los archivos de construcción.

## 4. Adaptación necesaria

Antes de utilizar los archivos en Debian:

1. Revisar las referencias heredadas de Kubuntu y Ubuntu.
2. Sustituir configuraciones incompatibles por alternativas apropiadas para Debian.
3. Revisar las referencias a Candy Icons y utilizar Breeze como alternativa cuando corresponda.
4. Adaptar el tema Plasma a la versión disponible en Debian.
5. Revisar los scripts y las listas de paquetes antes de ejecutarlos.
6. Preparar la estructura de construcción mediante `live-build`.

## 5. Nueva máquina de desarrollo

La nueva máquina virtual utilizará:

- Debian Stable.
- Arquitectura AMD64.
- KDE Plasma.
- VirtualBox.
- Git y SSH para trabajar con GitHub.

Se configurará desde cero y se utilizará como entorno principal de desarrollo.

## 6. Procedimiento de migración

1. Crear la nueva máquina virtual Debian.
2. Instalar y actualizar el sistema.
3. Configurar Git y una nueva clave SSH.
4. Clonar el repositorio de GitHub.
5. Comprobar que todos los archivos se han recuperado correctamente.
6. Adaptar progresivamente las configuraciones y herramientas.
7. Preparar y probar el proceso de construcción de la ISO.

## 7. Precauciones

- No eliminar la antigua máquina virtual hasta verificar la migración.
- No copiar íntegramente las configuraciones personales de KDE de Kubuntu a Debian.
- No ejecutar scripts ni instalar listas de paquetes sin revisarlos.
- No asumir que el tema Plasma actual es compatible sin probarlo.
- No eliminar archivos heredados sin comprobar antes su utilidad.
- No generar la ISO definitiva hasta completar las pruebas necesarias.

## 8. Criterio de finalización

La migración se considerará completada cuando el repositorio esté clonado y verificado en Debian, Git funcione correctamente y el nuevo entorno esté preparado para continuar el desarrollo de Vespera.
