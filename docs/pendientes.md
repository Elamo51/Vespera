# Pendientes de Vespera

## Identidad visual
- [ ] Esquema de colores propio (Vespera Dark) en branding/colors
- [ ] Fondos de pantalla propios, sin recursos de Apple ni de Kubuntu
- [ ] Tema de inicio de sesión (SDDM)
- [ ] Pantalla de arranque (Plymouth) con logotipo propio
- [ ] Iconos del sistema (verificar licencia del paquete)
- [ ] Nombre del sistema en os-release
- [ ] Tipografías (verificar licencia, nada de San Francisco)
- [ ] Dock con zoom: opcional, solo con licencia verificada (candidato: Crystal Dock)

## Licencias y marcas
- [ ] Revisar política de marcas de Canonical (Ubuntu y Kubuntu)
- [ ] Quitar iconos, logotipos y menciones de Kubuntu del sistema
- [ ] Preparar aviso de licencias y oferta de código fuente para la ISO

## Sistema
- [ ] Volver a copiar config/plasma cuando los paneles estén definitivos
- [ ] Revisar datos personales en config/plasma antes de la ISO
- [ ] Comprobar qué paquetes trae realmente la ISO (apache2, chromium...)

## Sustituir marca Kubuntu
- [ ] kubuntu-wallpapers, kubuntu-settings-desktop, plymouth-theme-kubuntu-logo, kubuntu-notification-helper
- [ ] Tema de Plasma kubuntu-dark (referenciado en el tema Vespera)

## Privacidad (Fase 6)
- [ ] Auditar whoopsie, apport y userfeedback de KDE; comprobar si existe ubuntu-insights
- [ ] Decidir sobre snapd, Firefox y Thunderbird como snap
- [ ] No arrastrar a la ISO archivos generados por el instalador (fstab, hostname, sudoers.d)
