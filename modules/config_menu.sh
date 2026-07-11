#!/bin/bash

#############################################
# CONFIGURACIÓN DEL TOOLKIT
#############################################

show_configuration() {

    clear_screen
    show_banner

    echo "========== CONFIGURACIÓN ACTUAL =========="
    echo
    echo "Proyecto........: $APP_NAME"
    echo "Versión.........: $VERSION"
    echo "Directorio Base.: $BASE_DIR"
    echo "Logs............: $LOG_DIR"
    echo "Backups.........: $BACKUP_DIR"
    echo "Reportes........: $REPORT_DIR"
    echo

    pause
}

change_backup_directory() {

    clear_screen
    show_banner

    read -rp "Nuevo directorio de backups: " NEW_DIR

    if [ -d "$NEW_DIR" ]; then
        BACKUP_DIR="$NEW_DIR"
        show_success "Directorio actualizado."
    else
        show_error "El directorio no existe."
    fi

    pause
}

change_log_directory() {

    clear_screen
    show_banner

    read -rp "Nuevo directorio de logs: " NEW_DIR

    if [ -d "$NEW_DIR" ]; then
        LOG_DIR="$NEW_DIR"
        LOG_FILE="$LOG_DIR/install.log"
        show_success "Directorio actualizado."
    else
        show_error "El directorio no existe."
    fi

    pause
}

test_internet() {

    clear_screen
    show_banner

    show_info "Comprobando conexión..."

    if ping -c 2 8.8.8.8 >/dev/null 2>&1; then
        show_success "Conexión a Internet disponible."
    else
        show_error "No hay conexión a Internet."
    fi

    pause
}

config_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "========== CONFIGURACIÓN =========="
    echo
    echo "1) Ver configuración"
    echo "2) Cambiar carpeta de Backups"
    echo "3) Cambiar carpeta de Logs"
    echo "4) Probar conexión a Internet"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " option

    case "$option" in

        1) show_configuration ;;

        2) change_backup_directory ;;

        3) change_log_directory ;;

        4) test_internet ;;

        0) break ;;

        *)
            show_error "Opción incorrecta."
            pause
        ;;

    esac

done

}