#!/bin/bash

#############################################
# MÓDULO DE INFORMACIÓN
#############################################

information_menu() {

while true
do

    clear_screen
    show_banner

    echo "========= INFORMACIÓN ========="
    echo
    echo "1) Resumen del sistema"
    echo "2) Procesos"
    echo "3) Usuarios"
    echo "4) Servicios"
    echo "5) Interfaces de red"
    echo "6) Espacio en disco"
    echo
    echo "0) Volver"

    read -rp "Seleccione una opción: " option

    case $option in

        1) system_summary ;;
        2) process_list ;;
        3) users_list ;;
        4) services_list ;;
        5) network_status ;;
        6) disk_usage ;;
        0) break ;;
        *) show_error "Opción incorrecta"; pause ;;
    esac

done

}

system_summary() {

    clear_screen
    show_banner

    echo "========== RESUMEN DEL SISTEMA =========="
    echo

    fastfetch 2>/dev/null || inxi -F

    pause
}

#################################################

network_status() {

    clear_screen
    show_banner

    echo "========== ESTADO DE LA RED =========="
    echo

    ip addr

    echo
    separator

    ip route

    echo
    separator

    ss -tuln

    pause
}

#################################################

services_list() {

    clear_screen
    show_banner

    echo "========== SERVICIOS =========="
    echo

    systemctl --type=service --state=running

    pause
}

#################################################

process_list() {

    clear_screen
    show_banner

    echo "========== PROCESOS =========="
    echo

    ps aux --sort=-%mem | head -20

    pause
}

#################################################

users_list() {

    clear_screen
    show_banner

    echo "========== USUARIOS =========="
    echo

    who

    echo
    separator

    echo "Usuarios del sistema:"
    cut -d: -f1 /etc/passwd

    pause
}

#################################################

disk_usage() {

    clear_screen
    show_banner

    echo "========== DISCOS =========="
    echo

    df -h

    echo
    separator

    lsblk

    pause
}

#################################################