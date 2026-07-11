#!/bin/bash

PCAP_DIR="$REPORT_DIR/pcap"

mkdir -p "$PCAP_DIR"

#1) Captura rápida
quick_capture() {

    clear_screen
    show_banner

    ip -br link

    echo
    read -rp "Interfaz: " IFACE

    echo
    read -rp "Cantidad de paquetes: " COUNT

    sudo tcpdump -i "$IFACE" -c "$COUNT"

    write_log "Captura rápida ($COUNT paquetes) en $IFACE"

    pause

}

#2) Capturar y guardar PCAP
save_capture() {

    clear_screen
    show_banner

    ip -br link

    echo
    read -rp "Interfaz: " IFACE

    echo
    read -rp "Cantidad de paquetes: " COUNT

    FILE="$PCAP_DIR/capture_$(date +%Y%m%d_%H%M%S).pcap"

    sudo tcpdump -i "$IFACE" -c "$COUNT" -w "$FILE"

    show_success "Captura guardada."

    echo "$FILE"

    write_log "PCAP guardado: $FILE"

    pause

}

#3) Filtrar por IP
capture_ip() {

    clear_screen
    show_banner

    ip -br link

    echo
    read -rp "Interfaz: " IFACE

    read -rp "IP: " IP

    sudo tcpdump -i "$IFACE" host "$IP"

    write_log "Captura filtrada por IP: $IP"

    pause

}

capture_port() {

    clear_screen
    show_banner

    ip -br link

    echo
    read -rp "Interfaz: " IFACE

    read -rp "Puerto: " PORT

    sudo tcpdump -i "$IFACE" port "$PORT"

    write_log "Captura puerto $PORT"

    pause

}

#5) Filtrar protocolo
capture_protocol() {

    clear_screen
    show_banner

    ip -br link

    echo
    read -rp "Interfaz: " IFACE

    echo
    echo "1) TCP"
    echo "2) UDP"
    echo "3) ICMP"

    read -rp "Seleccione: " PROTO

    case "$PROTO" in

        1) FILTER="tcp" ;;

        2) FILTER="udp" ;;

        3) FILTER="icmp" ;;

        *)

            show_error "Opción incorrecta."

            pause

            return

        ;;

    esac

    sudo tcpdump -i "$IFACE" "$FILTER"

    write_log "Captura protocolo $FILTER"

    pause

}

#6) Abrir último PCAP
open_last_capture() {

    clear_screen
    show_banner

    LAST=$(ls -t "$PCAP_DIR"/*.pcap 2>/dev/null | head -1)

    if [ -z "$LAST" ]; then

        show_error "No existen capturas."

    else

        wireshark "$LAST" &

        show_success "Abriendo:"
        echo "$LAST"

    fi

    pause

}

#7) Estadísticas
capture_statistics() {

    clear_screen
    show_banner

    echo "Capturas almacenadas"

    echo

    ls -lh "$PCAP_DIR"

    echo

    TOTAL=$(find "$PCAP_DIR" -name "*.pcap" | wc -l)

    echo "Total de capturas: $TOTAL"

    echo

    du -sh "$PCAP_DIR"

    pause

}

tcpdump_menu() {

while true
do

    clear_screen

    show_banner

    echo
    echo "=========== TCPDUMP ==========="
    echo
    echo "1) Captura rápida"
    echo "2) Capturar y guardar PCAP"
    echo "3) Filtrar por IP"
    echo "4) Filtrar por puerto"
    echo "5) Filtrar protocolo"
    echo "6) Abrir último PCAP"
    echo "7) Estadísticas"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " OPTION

    case "$OPTION" in

        1) quick_capture ;;

        2) save_capture ;;

        3) capture_ip ;;

        4) capture_port ;;

        5) capture_protocol ;;

        6) open_last_capture ;;

        7) capture_statistics ;;

        0) break ;;

        *)

            show_error "Opción incorrecta."

            pause

        ;;

    esac

done

}
