#Version
hashcat_version() {

    clear_screen
    show_banner

    hashcat --version

    write_log "Consulta versión Hashcat"

    pause

}

# mostar dispositivos detectados
hashcat_devices() {

    clear_screen
    show_banner

    hashcat -I

    write_log "Consulta dispositivos Hashcat"

    pause

}

#benchmark
hashcat_benchmark() {

    clear_screen
    show_banner

    echo
    show_info "Ejecutando benchmark..."

    hashcat -b

    write_log "Benchmark Hashcat"

    pause

}

#mostrar modos de hash
hash_modes() {

    clear_screen
    show_banner

    hashcat --example-hashes | less

    pause

}

#ayuda
hashcat_help() {

    clear_screen
    show_banner

    hashcat --help | less

    pause

}

#menu
hashcat_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "========== HASHCAT =========="
    echo
    echo "1) Versión"
    echo "2) Dispositivos detectados"
    echo "3) Benchmark"
    echo "4) Modos de hash"
    echo "5) Ayuda"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " OPTION

    case "$OPTION" in

        1) hashcat_version ;;
        2) hashcat_devices ;;
        3) hashcat_benchmark ;;
        4) hash_modes ;;
        5) hashcat_help ;;
        0) break ;;

        *)
            show_error "Opción inválida."
            pause
        ;;

    esac

done

}