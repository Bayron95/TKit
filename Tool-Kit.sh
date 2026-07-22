#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/modules/lab/lab.sh"
source "$SCRIPT_DIR/modules/lab/nmap.sh"
source "$SCRIPT_DIR/modules/lab/tcpdump.sh"
source "$SCRIPT_DIR/modules/lab/iperf3.sh"
source "$SCRIPT_DIR/modules/lab/wireshark.sh"
source config.sh
source functions.sh

main_menu() {

while true
do

    clear_screen

    show_banner

    show_datetime

    separator

    echo
    echo "              MENÚ PRINCIPAL"
    echo
    echo " 1) Sistema"
    echo " 2) Redes"
    echo " 3) Seguridad"
    echo " 4) Hardware"
    echo " 5) Utilidades"
    echo " 6) Información del sistema"
    echo " 7) Laboratorio"
    echo
    echo " A) Instalar todo"
    echo " B) Ver configuración TOOL-KIT"
    echo " Q) Salir"
    echo

    read -rp "Seleccione una opción: " option

    case "$option" in

        1)
            system_menu
        ;;

        2)
            network_menu
        ;;

        3)
            security_menu
        ;;

        4)
            hardware_menu
        ;;

        5)
            utilities_menu
        ;;

        6)
            information_menu
        ;;
        
        7)
            lab_menu
        ;;

        a|A)
            install_everything
        ;;

        b|B)
            show_configuration
        ;;

        q|Q)
            clear
            exit 0
        ;;

        *)
            show_error "Opción no válida."
            pause
        ;;

    esac

done

}

main_menu
