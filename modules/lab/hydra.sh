#version
hydra_version() {

    clear_screen
    show_banner

    hydra -h | head -5

    write_log "Consulta versión Hydra"

    pause

}

# Motrar archivos compatibles
supported_modules() {

    clear_screen
    show_banner

    hydra -U

    write_log "Consulta módulos soportados por Hydra"

    pause

}

#Mostrar ejemplos 
show_examples() {

    clear_screen
    show_banner

    cat << 'EOF'

============= EJEMPLOS =============

Mostrar ayuda:

    hydra -h

Listar módulos compatibles:

    hydra -U

Consultar ayuda de un módulo:

    hydra -U ssh

====================================

Estos ejemplos son únicamente de referencia para
entornos propios o expresamente autorizados.

EOF

    pause

}

#ayuda
hydra_help() {

    clear_screen
    show_banner

    hydra -h | less

    pause

}

#menu
hydra_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "=========== HYDRA ==========="
    echo
    echo "1) Información de la versión"
    echo "2) Servicios compatibles"
    echo "3) Ejemplos de uso"
    echo "4) Ayuda"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " OPTION

    case "$OPTION" in

        1) hydra_version ;;
        2) supported_modules ;;
        3) show_examples ;;
        4) hydra_help ;;
        0) break ;;

        *)
            show_error "Opción inválida."
            pause
        ;;

    esac

done

}