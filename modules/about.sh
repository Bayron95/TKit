#!/bin/bash

#############################################
# ACERCA DE ToolKit 
#############################################

about_program() {

    clear_screen
    show_banner

    echo "============== ACERCA DE =============="
    echo
    echo "Programa : $APP_NAME"
    echo "Versión  : $VERSION"
    echo "Autor    : Byron Carrasco Morales"
    echo
    echo "Descripción:"
    echo "Herramienta modular para administración,"
    echo "diagnóstico, redes y seguridad en"
    echo "distribuciones basadas en Debian."
    echo

    pause
}

show_license() {

    clear_screen
    show_banner

    echo "============== LICENCIA =============="
    echo
    echo "Proyecto de uso personal y educativo."
    echo
    echo "Puede modificarse y ampliarse libremente."
    echo

    pause
}

show_version() {

    clear_screen
    show_banner

    echo "Versión actual:"
    echo
    echo "$VERSION"

    pause
}

show_help() {

    clear_screen
    show_banner

    echo "=============== AYUDA ================"
    echo
    echo "Este toolkit permite:"
    echo
    echo "- Administración del sistema"
    echo "- Diagnóstico de hardware"
    echo "- Redes"
    echo "- Seguridad"
    echo "- Backups"
    echo "- Reportes"
    echo

    pause
}

about_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "============== ACERCA DE =============="
    echo
    echo "1) Información del programa"
    echo "2) Licencia"
    echo "3) Versión"
    echo "4) Ayuda"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " option

    case "$option" in

        1) about_program ;;

        2) show_license ;;

        3) show_version ;;

        4) show_help ;;

        0) break ;;

        *)
            show_error "Opción incorrecta."
            pause
        ;;

    esac

done

}