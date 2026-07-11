#!bin/bash
#Ayuda
netcat_help() {

    clear_screen
    show_banner

    nc -h

    pause

}

#Probar un puerto TCP
test_tcp_port() {

    clear_screen
    show_banner

    read -rp "Host o IP: " HOST
    read -rp "Puerto TCP: " PORT

    echo
    show_info "Comprobando conectividad..."

    nc -vz "$HOST" "$PORT"

    write_log "Netcat: comprobación TCP $HOST:$PORT"

    pause

}

#Probar un puerto UDP
test_udp_port() {

    clear_screen
    show_banner

    read -rp "Host o IP: " HOST
    read -rp "Puerto UDP: " PORT

    echo
    show_info "Comprobando conectividad UDP..."

    nc -vzu "$HOST" "$PORT"

    write_log "Netcat: comprobación UDP $HOST:$PORT"

    pause

}

# Escuchar en un puerto TCP
listen_tcp() {

    clear_screen
    show_banner

    read -rp "Puerto TCP: " PORT

    echo
    echo "Escuchando en el puerto $PORT"
    echo "Pulse Ctrl+C para finalizar."
    echo

    nc -lv "$PORT"

    write_log "Netcat: escucha TCP en puerto $PORT"

    pause

}

#Escuchar en un puerto TCP
listen_udp() {

    clear_screen
    show_banner

    read -rp "Puerto UDP: " PORT

    echo
    echo "Escuchando en UDP $PORT"
    echo "Pulse Ctrl+C para finalizar."
    echo

    nc -luv "$PORT"

    write_log "Netcat: escucha UDP en puerto $PORT"

    pause

}

#Enviar un archivo
transfer_file() {

    clear_screen
    show_banner

    echo "Esta función requiere que el equipo receptor"
    echo "esté escuchando con Netcat."

    echo
    read -rp "Archivo: " FILE
    read -rp "IP destino: " HOST
    read -rp "Puerto: " PORT

    if [ ! -f "$FILE" ]; then

        show_error "El archivo no existe."

        pause

        return

    fi

    cat "$FILE" | nc "$HOST" "$PORT"

    write_log "Netcat: envío de archivo $FILE"

    show_success "Transferencia finalizada."

    pause

}

netcat_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "=========== NETCAT ==========="
    echo
    echo "1) Probar puerto TCP"
    echo "2) Probar puerto UDP"
    echo "3) Escuchar TCP"
    echo "4) Escuchar UDP"
    echo "5) Enviar archivo"
    echo "6) Ayuda"
    echo
    echo "0) Volver"
    echo

    read -rp "OPTION: " OPTION

    case "$OPTION" in

        1) test_tcp_port ;;
        2) test_udp_port ;;
        3) listen_tcp ;;
        4) listen_udp ;;
        5) transfer_file ;;
        6) netcat_help ;;
        0) break ;;

        *)
            show_error "Opción inválida."
            pause
        ;;

    esac

done

}