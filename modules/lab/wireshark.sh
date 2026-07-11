#!/bin/bash

#1) Abrir
open_wireshark() {

    clear_screen
    show_banner

    show_info "Iniciando Wireshark..."

    wireshark &

    write_log "Wireshark iniciado."

    pause

}

#2) Mostrar interfaces
show_interfaces() {

    clear_screen
    show_banner

    echo "========== INTERFACES DISPONIBLES =========="
    echo

    tshark -D

    pause

}

#3) Captura automática
automatic_capture() {

    clear_screen
    show_banner

    tshark -D

    echo
    read -rp "Número de interfaz: " IFACE

    echo
    read -rp "Cantidad de paquetes: " COUNT

    FILE="$PCAP_DIR/wireshark_$(date +%Y%m%d_%H%M%S).pcap"

    sudo dumpcap \
        -i "$IFACE" \
        -c "$COUNT" \
        -w "$FILE"

    show_success "Captura guardada."

    echo "$FILE"

    write_log "Captura automática: $FILE"

    pause

}

#4) Abrir último PCAP
open_last_pcap() {

    clear_screen
    show_banner

    LAST=$(ls -t "$PCAP_DIR"/*.pcap 2>/dev/null | head -1)

    if [ -z "$LAST" ]; then

        show_error "No existen capturas."

    else

        wireshark "$LAST" &

        write_log "Abierto PCAP: $LAST"

    fi

    pause

}

#5) Configuración
open_last_pcap() {

    clear_screen
    show_banner

    LAST=$(ls -t "$PCAP_DIR"/*.pcap 2>/dev/null | head -1)

    if [ -z "$LAST" ]; then

        show_error "No existen capturas."

    else

        wireshark "$LAST" &

        write_log "Abierto PCAP: $LAST"

    fi

    pause

}

open_last_pcap() {

    clear_screen
    show_banner

    LAST=$(ls -t "$PCAP_DIR"/*.pcap 2>/dev/null | head -1)

    if [ -z "$LAST" ]; then

        show_error "No existen capturas."

    else

        wireshark "$LAST" &

        write_log "Abierto PCAP: $LAST"

    fi

    pause

}

wireshark_configuration() {

    clear_screen
    show_banner

    echo "========== CONFIGURACIÓN =========="
    echo

    echo "Versión instalada:"
    wireshark --version | head -1

    echo
    separator

    echo "Ubicación:"
    which wireshark

    echo
    separator

    echo "Dumpcap:"
    which dumpcap

    echo
    separator

    echo "Tshark:"
    which tshark

    pause

}

wireshark_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "========== WIRESHARK =========="
    echo
    echo "1) Abrir"
    echo "2) Mostrar interfaces"
    echo "3) Captura automática"
    echo "4) Abrir último PCAP"
    echo "5) Configuración"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " OPTION

    case "$OPTION" in

        1) open_wireshark ;;

        2) show_interfaces ;;

        3) automatic_capture ;;

        4) open_last_pcap ;;

        5) wireshark_configuration ;;

        0) break ;;

        *)

            show_error "Opción inválida."

            pause

        ;;

    esac

done

}