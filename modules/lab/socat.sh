!#bin/bash

#ayuda
socat_help() {

    clear_screen
    show_banner

    socat -h | less

    pause

}

#Escuchar en TCP
tcp_listener() {

    clear_screen
    show_banner

    read -rp "Puerto TCP: " PORT

    echo
    echo "Escuchando en el puerto $PORT"
    echo "Pulse Ctrl+C para finalizar."
    echo

    socat TCP-LISTEN:"$PORT",reuseaddr,fork STDOUT

    write_log "Socat: listener TCP puerto $PORT"

    pause

}

#Cliente TCP
tcp_client() {

    clear_screen
    show_banner

    read -rp "Host o IP: " HOST
    read -rp "Puerto: " PORT

    echo
    echo "Conectado. Escriba texto y pulse Enter."
    echo "Ctrl+C para salir."
    echo

    socat STDIO TCP:"$HOST":"$PORT"

    write_log "Socat: cliente TCP $HOST:$PORT"

    pause

}

#Escuchar en UDP
udp_listener() {

    clear_screen
    show_banner

    read -rp "Puerto UDP: " PORT

    echo
    echo "Escuchando en UDP $PORT"
    echo "Ctrl+C para finalizar."
    echo

    socat UDP-LISTEN:"$PORT",reuseaddr,fork STDOUT

    write_log "Socat: listener UDP puerto $PORT"

    pause

}

#Cliente UDP
udp_listener() {

    clear_screen
    show_banner

    read -rp "Puerto UDP: " PORT

    echo
    echo "Escuchando en UDP $PORT"
    echo "Ctrl+C para finalizar."
    echo

    socat UDP-LISTEN:"$PORT",reuseaddr,fork STDOUT

    write_log "Socat: listener UDP puerto $PORT"

    pause

}

# Ejemplo de usos
show_examples() {

    clear_screen
    show_banner

    cat << 'EOF'

=========== EJEMPLOS DE SOCAT ===========

Escuchar en TCP:
socat TCP-LISTEN:9000,reuseaddr,fork STDOUT

Cliente TCP:
socat STDIO TCP:192.168.1.10:9000

Escuchar en UDP:
socat UDP-LISTEN:9000,reuseaddr,fork STDOUT

Cliente UDP:
socat STDIO UDP:192.168.1.10:9000

=========================================

EOF

    pause

}

#menu
socat_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "=========== SOCAT ==========="
    echo
    echo "1) Listener TCP"
    echo "2) Cliente TCP"
    echo "3) Listener UDP"
    echo "4) Cliente UDP"
    echo "5) Ejemplos"
    echo "6) Ayuda"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " OPTION

    case "$OPTION" in

        1) tcp_listener ;;
        2) tcp_client ;;
        3) udp_listener ;;
        4) udp_client ;;
        5) show_examples ;;
        6) socat_help ;;
        0) break ;;

        *)
            show_error "Opción inválida."
            pause
        ;;

    esac

done

}