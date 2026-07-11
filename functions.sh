#!/bin/bash

#############################################
# Funciones comunes
#############################################

source config.sh
source modules/system.sh
source modules/network.sh
source modules/security.sh
source modules/config_menu.sh
source modules/hardware.sh
source modules/utilities.sh
source modules/info.sh
source modules/about.sh
source modules/lab/lab.sh

#--------------------------------------------------
# Crear directorios necesarios
#--------------------------------------------------

create_directories() {

    mkdir -p "$LOG_DIR"
    mkdir -p "$BACKUP_DIR"
    mkdir -p "$REPORT_DIR"

}

#--------------------------------------------------
# Crear archivo de log
#--------------------------------------------------

create_log_file() {

    touch "$LOG_FILE"

}

#--------------------------------------------------
# Escribir en el log
#--------------------------------------------------

write_log() {

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"

}

#--------------------------------------------------
# Mostrar información
#--------------------------------------------------

show_info() {

    echo "[INFO] $1"

}


show_error() {

    echo "[ERROR] $1"

}

show_success() {

    echo "[OK] $1"

}

show_banner() {

cat << "EOF"

=====================================================
               MX NETWORK TOOLKIT
=====================================================

EOF

}

separator() {

printf '%*s\n' "${COLUMNS:-60}" '' | tr ' ' '='

}

show_datetime() {

echo "Fecha : $(date '+%d/%m/%Y')"
echo "Hora  : $(date '+%H:%M:%S')"

}

pause() {

    echo
    read -rp "Pulse ENTER para continuar..."

}

clear_screen() {
    clear
}

check_package() {

    dpkg -s "$1" &>/dev/null

}

install_packages() {

    local PACKAGE

    for PACKAGE in "$@"
    do

        if check_package "$PACKAGE"; then

            show_info "$PACKAGE ya está instalado."

            write_log "$PACKAGE ya estaba instalado."

        else

            show_info "Instalando $PACKAGE..."

            if sudo apt install -y "$PACKAGE"; then

                show_success "$PACKAGE instalado correctamente."

                write_log "$PACKAGE instalado."

            else

                show_error "Error instalando $PACKAGE."

                write_log "Error instalando $PACKAGE."

            fi

        fi

    done

}