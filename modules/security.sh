### MENÚ ###

security_menu() {

while true
do

    clear_screen

    show_banner

    echo
    echo "========= SEGURIDAD ========="
    echo

    echo "1) Instalar herramientas"
    echo "2) Configurar Firewall"
    echo "3) Actualizar ClamAV"
    echo "4) Auditoría con Lynis"
    echo "5) Buscar Rootkits"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " option

    case $option in

        1)
            install_security_tools
        ;;

        2)
            configure_firewall
        ;;

        3)
            update_antivirus
        ;;

        4)
            run_lynis
        ;;

        5)
            run_rkhunter
        ;;

        0)
            break
        ;;

        *)
            show_error "Opción no válida."
            pause
        ;;

    esac

done

}

# Array con herramientas de seguridad
SECURITY_PACKAGES=(
ufw
fail2ban
clamav
clamav-daemon
rkhunter
lynis
)

install_security_tools() {

    show_info "Instalando herramientas de seguridad..."

    install_packages "${SECURITY_PACKAGES[@]}"

    show_success "Herramientas de seguridad instaladas."

    pause
}

configure_firewall() {

    sudo ufw default deny incoming

    sudo ufw default allow outgoing

    sudo ufw enable

    show_success "Firewall configurado."

    pause

}

enable_fail2ban()


update_antivirus() {

    sudo freshclam

    pause

}

scan_antivirus()

run_lynis() {

    sudo lynis audit system

    pause

}

run_rkhunter() {

    sudo rkhunter --check

    pause

}

