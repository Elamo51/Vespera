# Decisiones de Vespera

## Base
- Distribución base: Kubuntu 26.04.1 LTS
- Escritorio: KDE Plasma 6.6.7
- Kernel: 7.0.0-44-generic
- Sesión gráfica por defecto: Wayland

## Entorno de desarrollo
- Equipo anfitrión: Windows 11
- Máquina virtual: VirtualBox, 9 GB de RAM, 5 nucleos, 100 GB de almacenamiento
- Control de versiones: Git, repositorio privado Elamo51/Vespera en GitHub
- Autenticación con GitHub: clave SSH (ed25519)

## Decisiones tomadas
- Construir con scripts y Git desde el principio, no con cambios manuales.
- ISO kubuntu-26.04.1-desktop-amd64.iso verificada contra el hash oficial.
- Sesión gráfica comprobada en la VM: Wayland.

## Pendiente

## Errores y soluciones
- mkdir con sudo creó la carpeta como root -> se borró con rmdir y se creó sin sudo.
- Problema a la hora de añadir el ssh de seguridad para la conexión con GitHub -> 
  GitHub no tenía mi clave pública para la conexion segura por ssh, 
  se solucionó poniendo: "cat ~/.ssh/id_ed25519.pub", una vez dada la clave, se añadió en "https://github.com/settings/keys".
- Candy Icons (EliverLara), GPLv3, https://github.com/EliverLara/candy-icons. Comprobar actividad y logotipos de terceros antes de publicar.
- Watch_dogs splashscreen (GPLv2): SOLO uso personal en la VM. NO incluir en la ISO (marca de Ubisoft).
