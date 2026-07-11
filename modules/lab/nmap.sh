#!/bin/bash

NMAP_REPORT_DIR="$REPORT_DIR/nmap"

mkdir -p "$NMAP_REPORT_DIR"

#1) Escaneo rápido
quick_scan() {

    clear_screen
    show_banner

    read -rp "Host o IP: " TARGET

    show_info "Realizando escaneo rápido..."

    sudo nmap -T4 "$TARGET"

    write_log "Nmap - Escaneo rápido: $TARGET"

    pause

}

#2) Escaneo completo
full_scan() {

    clear_screen
    show_banner

    read -rp "Host o IP: " TARGET

    show_info "Realizando escaneo completo..."

    sudo nmap -A -T4 "$TARGET"

    write_log "Nmap - Escaneo completo: $TARGET"

    pause

}

#3) Descubrir hosts (Conexiones)
host_discovery() {

    clear_screen
    show_banner

    read -rp "Red (Ej: 192.168.1.0/24): " NETWORK

    sudo nmap -sn "$NETWORK"

    write_log "Nmap - Descubrimiento de hosts: $NETWORK"

    pause

}

#4) Detectar sistema operativo
os_detection() {

    clear_screen
    show_banner

    read -rp "Host o IP: " TARGET

    sudo nmap -O "$TARGET"

    write_log "Nmap - Detección SO: $TARGET"

    pause

}

# 5) Detectar servicios
service_detection() {

    clear_screen
    show_banner

    read -rp "Host o IP: " TARGET

    sudo nmap -sV "$TARGET"

    write_log "Nmap - Detección de servicios: $TARGET"

    pause

}

#6) Escaneo UDP
udp_scan() {

    clear_screen
    show_banner

    read -rp "Host o IP: " TARGET

    sudo nmap -sU "$TARGET"

    write_log "Nmap - Escaneo UDP: $TARGET"

    pause

}

#7) Scripts NSE
nse_scan() {

    clear_screen
    show_banner

    echo "Categorías comunes de NSE:"
    echo "safe"
    echo "default"
    echo "discovery"
    echo "version"
    echo

    read -rp "Categoría: " CATEGORY
    read -rp "Host o IP: " TARGET

    sudo nmap --script="$CATEGORY" "$TARGET"

    write_log "Nmap - NSE ($CATEGORY): $TARGET"

    pause

}

#8) Guardar reporte
save_report() {

    clear_screen
    show_banner

    read -rp "Host o IP: " TARGET

    FILE="$NMAP_REPORT_DIR/nmap_$(date +%Y%m%d_%H%M%S)"

    sudo nmap -A -oA "$FILE" "$TARGET"

    show_success "Reporte guardado en:"

    echo "$FILE"

    write_log "Reporte Nmap generado: $FILE"

    pause

}

#9) Ayuda
nmap_help() {

    clear_screen
    show_banner

    nmap --help | less

    pause

}

nmap_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "============= NMAP ============="
    echo
    echo "1) Escaneo rápido"
    echo "2) Escaneo completo"
    echo "3) Descubrir hosts"
    echo "4) Detectar sistema operativo"
    echo "5) Detectar servicios"
    echo "6) Escaneo UDP"
    echo "7) Scripts NSE"
    echo "8) Guardar reporte"
    echo "9) Ayuda"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " option

    case "$option" in
        1) quick_scan ;;
        2) full_scan ;;
        3) host_discovery ;;
        4) os_detection ;;
        5) service_detection ;;
        6) udp_scan ;;
        7) nse_scan ;;
        8) save_report ;;
        9) nmap_help ;;
        0) break ;;
        *)
            show_error "Opción inválida."
            pause
        ;;
    esac

done

}
