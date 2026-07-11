### Ver estado
iperf_status() {

    clear_screen
    show_banner

    echo "========== ESTADO DE IPERF3 =========="
    echo

    systemctl status iperf3 --no-pager

    pause

}
### Iniciar servicio
start_iperf_service() {

    clear_screen
    show_banner

    sudo systemctl start iperf3

    show_success "Servicio iniciado."

    pause

}

### Detener servicio
stop_iperf_service() {

    clear_screen
    show_banner

    sudo systemctl stop iperf3

    show_success "Servicio detenido."

    pause

}

### Habilitar inicio automático
enable_iperf_service() {

    clear_screen
    show_banner

    sudo systemctl enable iperf3

    show_success "Inicio automático habilitado."

    pause

}

### Deshabilitar inicio automático
disable_iperf_service() {

    clear_screen
    show_banner

    sudo systemctl disable iperf3

    show_success "Inicio automático deshabilitado."

    pause

}

### Servidor temporal
iperf_server() {

    clear_screen
    show_banner

    echo
    echo "Servidor temporal iniciado."
    echo
    echo "Presione Ctrl+C para detenerlo."
    echo

    iperf3 -s

    pause

}

iperf_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "========== IPERF3 =========="
    echo
    echo "1) Servidor temporal"
    echo "2) Cliente"
    echo "3) Ver estado"
    echo "4) Iniciar servicio"
    echo "5) Detener servicio"
    echo "6) Activar inicio automático"
    echo "7) Desactivar inicio automático"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " option

    case "$option" in

        1) iperf_server ;;
        2) iperf_client ;;
        3) iperf_status ;;
        4) start_iperf_service ;;
        5) stop_iperf_service ;;
        6) enable_iperf_service ;;
        7) disable_iperf_service ;;
        0) break ;;
        *)
            show_error "Opción inválida."
            pause
        ;;
    esac

done

}

## Servidor iperf3 ###
iperf_server() {

    clear_screen
    show_banner

    echo "Iniciando servidor iperf3..."

    iperf3 -s

    pause

}

###  Cliente iperf3  ###
iperf_client() {

    clear_screen
    show_banner

    read -rp "IP del servidor: " SERVER

    iperf3 -c "$SERVER"

    pause

}