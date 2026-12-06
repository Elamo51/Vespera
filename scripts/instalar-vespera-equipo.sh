#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_PATH="$(readlink -f "${BASH_SOURCE[0]}")"
REPO="$(cd "$(dirname "$SCRIPT_PATH")/.." && pwd)"

PLASMA_SOURCE="$REPO/branding/theme/Vespera"
SDDM_SOURCE="$REPO/branding/sddm/Vespera"

PLASMA_DEST="/usr/share/plasma/look-and-feel/Vespera"
SDDM_DEST="/usr/share/sddm/themes/Vespera"

die() {
    echo "ERROR: $*" >&2
    exit 1
}

echo "======================================"
echo "       INSTALADOR VESPERA LINUX"
echo "======================================"

# Comprobar archivos antes de realizar cambios.
for file in \
    "$PLASMA_SOURCE/metadata.json" \
    "$PLASMA_SOURCE/contents/defaults" \
    "$PLASMA_SOURCE/contents/colors" \
    "$SDDM_SOURCE/metadata.desktop" \
    "$SDDM_SOURCE/theme.conf" \
    "$SDDM_SOURCE/Main.qml" \
    "$SDDM_SOURCE/BottomBar.qml" \
    "$SDDM_SOURCE/assets/vespera.svg"
do
    [[ -f "$file" ]] || die "Falta el archivo: $file"
done

if ! grep -Fq 'BottomBar {' "$SDDM_SOURCE/Main.qml"; then
    die "Main.qml no instancia BottomBar.qml."
fi

# Comprobar que el tema Plasma tiene el identificador correcto.
python3 - "$PLASMA_SOURCE/metadata.json" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as file:
    metadata = json.load(file)

if metadata.get("KPackageStructure") != "Plasma/LookAndFeel":
    raise SystemExit("El paquete no está identificado como Plasma/LookAndFeel.")

if metadata.get("KPlugin", {}).get("Id") != "Vespera":
    raise SystemExit("El identificador del tema no es Vespera.")

print("Metadatos de Plasma: correctos.")
PY

# Evitar instalar paquetes que dependan de enlaces simbólicos.
if [[ -n "$(find "$PLASMA_SOURCE" "$SDDM_SOURCE" -type l -print -quit)" ]]; then
    die "Se han encontrado enlaces simbólicos en los temas."
fi

# Comprobar herramientas necesarias.
for command in sudo python3 kwriteconfig6 plasma-apply-lookandfeel; do
    command -v "$command" >/dev/null 2>&1 ||
        die "No encuentro el comando $command."
done

# Solicitar permisos de administrador si todavía no los tenemos.
if [[ "$EUID" -ne 0 ]]; then
    exec sudo -E bash "$SCRIPT_PATH" "$@"
fi

# Identificar el usuario que ejecutó el script.
TARGET_USER="${SUDO_USER:-}"

# Crear carpeta de copias de seguridad.
BACKUP_DIR="/var/backups/vespera/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"
chmod 700 "$BACKUP_DIR"

backup_file() {
    local source="$1"
    local name="$2"

    if [[ -e "$source" ]]; then
        cp -a "$source" "$BACKUP_DIR/$name"
    fi
}

# Instalar un tema y conservar su versión anterior.
install_tree() {
    local source="$1"
    local destination="$2"
    local name="$3"

    echo "Instalando $name..."

    if [[ -e "$destination" ]]; then
        cp -a "$destination" "$BACKUP_DIR/$name-anterior"
        rm -rf -- "$destination"
    fi

    install -d -m 755 "$(dirname "$destination")"
    cp -a "$source" "$destination"

    chown -R root:root "$destination"
    find "$destination" -type d -exec chmod 755 {} +
    find "$destination" -type f -exec chmod 644 {} +
}

# Instalar los dos temas en las ubicaciones globales.
install_tree "$PLASMA_SOURCE" "$PLASMA_DEST" "plasma"
install_tree "$SDDM_SOURCE" "$SDDM_DEST" "sddm"

# Configurar la pantalla de inicio de sesión.
mkdir -p /etc/sddm.conf.d

backup_file \
    /etc/sddm.conf.d/10-vespera.conf \
    "10-vespera.conf-anterior"

cat > /etc/sddm.conf.d/10-vespera.conf <<'EOF'
[General]
InputMethod=qtvirtualkeyboard

[Theme]
ThemeDir=/usr/share/sddm/themes
Current=Vespera
EOF

chmod 644 /etc/sddm.conf.d/10-vespera.conf

# Establecer Vespera como tema predeterminado del sistema.
backup_file /etc/xdg/kdeglobals "kdeglobals-sistema-anterior"

kwriteconfig6 \
    --file /etc/xdg/kdeglobals \
    --group KDE \
    --key LookAndFeelPackage Vespera

# Preparar el valor predeterminado para las cuentas nuevas.
mkdir -p /etc/skel/.config

backup_file \
    /etc/skel/.config/kdeglobals \
    "kdeglobals-skel-anterior"

kwriteconfig6 \
    --file /etc/skel/.config/kdeglobals \
    --group KDE \
    --key LookAndFeelPackage Vespera

# Configurar el usuario que ejecutó el instalador.
if [[ -n "$TARGET_USER" && "$TARGET_USER" != "root" ]]; then

    TARGET_HOME="$(getent passwd "$TARGET_USER" | cut -d: -f6)"
    TARGET_UID="$(id -u "$TARGET_USER")"

    if [[ -n "$TARGET_HOME" ]]; then

        install -d -m 700 -o "$TARGET_USER" -g "$(id -gn "$TARGET_USER")" "$TARGET_HOME/.config"

        sudo -u "$TARGET_USER" -- env HOME="$TARGET_HOME" \
            kwriteconfig6 \
            --file "$TARGET_HOME/.config/kdeglobals" \
            --group KDE \
            --key LookAndFeelPackage Vespera

        # Aplicar la apariencia si hay una sesión Plasma activa.
        RUNTIME_DIR="/run/user/$TARGET_UID"

        if [[ -S "$RUNTIME_DIR/bus" ]]; then

            echo "Aplicando Vespera al usuario $TARGET_USER..."

            if sudo -u "$TARGET_USER" -- env \
                HOME="$TARGET_HOME" \
                XDG_RUNTIME_DIR="$RUNTIME_DIR" \
                DBUS_SESSION_BUS_ADDRESS="unix:path=$RUNTIME_DIR/bus" \
                plasma-apply-lookandfeel --apply Vespera
            then
                echo "Aspecto Vespera aplicado correctamente."
            else
                echo "AVISO: No se pudo aplicar en la sesión actual."
                echo "El tema sigue instalado y configurado."
            fi
        else
            echo "No se ha detectado una sesión gráfica activa."
            echo "Vespera queda seleccionado para el próximo inicio."
        fi
    fi
fi

echo
echo "======================================"
echo "       INSTALACION COMPLETADA"
echo "======================================"
echo "Plasma: $PLASMA_DEST"
echo "SDDM:   $SDDM_DEST"
echo "Copia de seguridad: $BACKUP_DIR"
echo
echo "Cierra sesión para comprobar la pantalla SDDM."
echo "No se ha reiniciado el gestor de inicio."
