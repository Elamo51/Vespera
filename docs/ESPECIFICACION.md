# Especificación de Vespera Linux

**Estado:** Diseño y decisiones del proyecto.
**Fecha:** 4 de diciembre de 2026.
**Versión:** 1.0 en desarrollo.

## 1. Objetivo

Vespera Linux es una distribución personal basada en Debian Stable
con KDE Plasma. Está orientada a usuarios principiantes e intermedios
y al uso diario, estudios, trabajo, programación, videojuegos,
multimedia y productividad.

Prioridades: estabilidad, seguridad, facilidad de uso y mantenimiento.

La ISO definitiva no se publicará hasta completar las pruebas necesarias.

## 2. Plataforma

- Base: Debian 13 Trixie, actualizada a la última estable disponible al lanzar.
- Escritorio: KDE Plasma.
- Arquitectura: AMD64.
- Sesión predeterminada: Wayland.
- Alternativa: X11.
- Sistema de archivos previsto: EXT4.
- Paquetes principales: APT/DEB.
- Flatpak como complemento, con Flathub integrado en Discover.
- No utilizar Snap ni Debian Testing/Sid.

## 3. Filosofía de diseño

- Utilizar componentes existentes y mantenidos antes que desarrollar alternativas propias.
- Evitar servicios y aplicaciones innecesarios.
- No imitar macOS ni otras distribuciones.
- Utilizar las funciones nativas de KDE Plasma.
- Mantener una experiencia coherente y sencilla.
- No prometer compatibilidad o funciones que no hayan sido probadas.

## 4. Perfiles

Solo habrá dos perfiles:

- Standard: experiencia visual completa, animaciones, transparencias y efectos.
- Lite: reducción de efectos y servicios opcionales para equipos modestos.

Ambos deben conservar las mismas funciones esenciales.
La recomendación de perfil será local, voluntaria y transparente.

## 5. Instalación

Se contemplan dos modalidades:

- Sencilla: borrar el disco e instalar; instalación junto a otro sistema únicamente cuando sea seguro.
- Personalizada: selección manual de particiones y aplicaciones.

Requisitos:
- Instalación básica funcional sin conexión a Internet.
- Idioma, teclado y zona horaria configurables.
- Usuario con permisos sudo.
- Contraseña obligatoria.
- Inicio automático opcional, con advertencia.
- Sin acceso directo a root.
- Activar os-prober para detectar otros sistemas operativos.
- No ofrecer cifrado de disco en esta versión.

BitLocker, RAID, cifrado previo y situaciones que no puedan identificarse
con seguridad deben impedir cualquier automatización peligrosa.

Calamares será el instalador candidato y debe probarse antes de adoptarlo.

## 6. Aplicaciones

Incluidas de serie:
- Dolphin.
- Konsole.
- VLC.

Okular será recomendado, pero no obligatorio.

El resto de aplicaciones se ofrecerá por categorías y selección individual.
El navegador se elegirá durante la instalación o la bienvenida.

No instalar aplicaciones duplicadas ni componentes de otros escritorios
sin una necesidad justificada.

## 7. Actualizaciones

- Actualizaciones de seguridad automáticas cuando sea seguro.
- Actualizaciones normales con aviso y confirmación.
- No realizar reinicios inesperados.
- No actualizar automáticamente a una versión mayor de Debian.
- Mantener las dos versiones anteriores del kernel cuando sea viable.
- Las actualizaciones de Flatpak se gestionarán desde Discover.

## 8. Copias de seguridad

Se utilizarán herramientas existentes, sin crear un motor propio.

Sistema y configuración:
- Timeshift en modo rsync sobre EXT4.
- Copia inicial durante el primer arranque.
- Objetivo de al menos dos snapshots.
- Destino recomendado: unidad física independiente.
- No eliminar una copia anterior sin verificar la nueva.
- Incluir autorización gráfica mediante pkexec.

Archivos personales:
- Kup como solución predeterminada.
- Copia de /home completa, con exclusiones revisables.
- Frecuencia semanal por defecto.
- Cifrado opcional.
- Déjà Dup solo bajo demanda para quien quiera copias en la nube.
- Sin integración NAS en la primera versión.

Se ofrecerá un centro único de Copias de seguridad que permita
consultar el estado y acceder a las herramientas correspondientes.

La viabilidad del mínimo de dos snapshots, especialmente en Lite,
debe comprobarse y documentarse.

## 9. Seguridad y privacidad

Tres niveles configurables y reversibles:
- Equilibrado.
- Privado.
- Máxima privacidad.

Cada nivel debe explicar sus cambios y consecuencias.

Antes de desactivar servicios se realizará una auditoría para evitar
afectar al funcionamiento normal.

- No habrá telemetría ni diagnósticos automáticos propios.
- Los informes serán manuales y requerirán consentimiento.
- Secure Boot nunca se desactivará automáticamente.
- El controlador propietario NVIDIA se ofrecerá con consentimiento.
- Firewall configurable mediante una interfaz gráfica pendiente de elección.

## 10. Identidad visual

La identidad se basa en el logotipo geométrico V de Vespera,
con degradado violeta-magenta.

La paleta, tipografía, radios, iconos y criterios visuales se
documentan en `docs/estilo.md`.

Se utilizarán iconos propios solo para los elementos esenciales,
con Breeze como alternativa.

## 11. Licencias

Se buscarán licencias permisivas para el código y los recursos propios.

Los componentes de Debian, KDE y terceros conservarán sus licencias originales.

Antes de publicar se revisarán las obligaciones de redistribución,
las marcas y los avisos legales.

## 12. Estado de validación

Las decisiones de este documento representan el diseño previsto,
no funciones ya implementadas.

Toda característica deberá probarse y registrarse en la matriz
de pruebas antes de considerarse funcional.

La primera ISO será una imagen mínima de validación.
La ISO definitiva llegará después de completar las fases de desarrollo
y las pruebas de instalación, arranque y funcionamiento.
