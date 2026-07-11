#!/bin/bash

#ayuda
aircrack_help() {

    clear_screen
    show_banner

    aircrack-ng --help

    pause

}

# Mostrar intertfaces WI-FI
show_wifi_interfaces() {

    clear_screen
    show_banner

    echo "========== INTERFACES WIFI =========="
    echo

    iw dev

    pause

}

# info inalambrica (Wireless)
show_wireless_info() {

    clear_screen
    show_banner

    echo "========== INFORMACIÓN WIFI =========="
    echo

    iwconfig

    pause

}

#Activar modo monitor
start_monitor_mode() {

    clear_screen
    show_banner

    iw dev

    echo
    read -rp "Interfaz inalámbrica: " IFACE

    echo
    show_info "Activando modo monitor..."

    sudo airmon-ng check kill

    sudo airmon-ng start "$IFACE"

    write_log "Modo monitor activado en $IFACE"

    pause

}

#Desactivar modo monitor
start_monitor_mode() {

    clear_screen
    show_banner

    iw dev

    echo
    read -rp "Interfaz inalámbrica: " IFACE

    echo
    show_info "Activando modo monitor..."

    sudo airmon-ng check kill

    sudo airmon-ng start "$IFACE"

    write_log "Modo monitor activado en $IFACE"

    pause

}

#comprobar controladores
check_drivers() {

    clear_screen
    show_banner

    echo "========== ADAPTADORES =========="
    echo

    lsusb

    echo
    separator

    lspci

    echo
    separator

    echo "Interfaces detectadas"

    iw dev

    pause

}

#menu
aircrack_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "======== AIRCRACK-NG ========"
    echo
    echo "1) Mostrar interfaces Wi-Fi"
    echo "2) Información inalámbrica"
    echo "3) Activar modo monitor"
    echo "4) Desactivar modo monitor"
    echo "5) Comprobar adaptadores"
    echo "6) Ayuda"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " OPTION

    case "$OPTION" in

        1) show_wifi_interfaces ;;
        2) show_wireless_info ;;
        3) start_monitor_mode ;;
        4) stop_monitor_mode ;;
        5) check_drivers ;;
        6) aircrack_help ;;
        0) break ;;

        *)
            show_error "Opción inválida."
            pause
        ;;

    esac

done

}