#!/bin/bash

WHOIS_REPORT_DIR="$REPORT_DIR/whois"

mkdir -p "$WHOIS_REPORT_DIR"

# 1) Consulta WHOIS de dominio
whois_lookup() {

    clear_screen
    show_banner

    read -rp "Dominio: " DOMAIN

    echo
    show_info "Consultando información..."

    whois "$DOMAIN"

    write_log "WHOIS dominio: $DOMAIN"

    pause

}

# 2) Consulta WHOIS de Ip
whois_ip_lookup() {

    clear_screen
    show_banner

    read -rp "Dirección IP: " IP

    echo
    show_info "Consultando información..."

    whois "$IP"

    write_log "WHOIS IP: $IP"

    pause

}

#3) Guardar reporte
save_whois_report() {

    clear_screen
    show_banner

    read -rp "Dominio o IP: " TARGET

    FILE="$WHOIS_REPORT_DIR/whois_$(date +%Y%m%d_%H%M%S).txt"

    show_info "Generando reporte..."

    whois "$TARGET" > "$FILE"

    show_success "Reporte guardado."

    echo
    echo "$FILE"

    write_log "Reporte WHOIS generado: $FILE"

    pause

}

# Ayuda
whois_help() {

    clear_screen
    show_banner

    whois --help

    pause

}

# Menu
whois_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "=========== WHOIS ==========="
    echo
    echo "1) Consultar dominio"
    echo "2) Consultar IP"
    echo "3) Guardar reporte"
    echo "4) Ayuda"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " OPTION

    case "$OPTION" in

        1) whois_lookup ;;

        2) whois_ip_lookup ;;

        3) save_whois_report ;;

        4) whois_help ;;

        0) break ;;

        *)

            show_error "Opción inválida."

            pause

        ;;

    esac

done

}
