utilities_menu() {

while true
do

    clear_screen
    show_banner

    echo "========= UTILIDADES ========="
    echo
    echo "1) Instalar laboratorio"
    echo "2) Crear Backup"
    echo "3) Restaurar Backup"
    echo "4) Ver Logs"
    echo "5) Limpiar Logs"
    echo
    echo "0) Volver"

    read -rp "Seleccione una opción: " option

    case $option in

        1) install_lab_tools ;;
        2) create_backup ;;
        3) restore_backup ;;
        4) view_logs ;;
        5) clean_logs ;;
        0) break ;;
        *) show_error "Opción incorrecta"; pause ;;
    esac

done

}

LAB_PACKAGES=(
wireshark
tshark
tcpdump
nmap
netcat-openbsd
socat
iperf3
ettercap-common
ettercap-graphical
aircrack-ng
hashcat
hydra
john
)

install_lab_tools() {

    clear_screen
    show_banner

    show_info "Instalando herramientas de laboratorio..."

    install_packages "${LAB_PACKAGES[@]}"

    show_success "Laboratorio instalado correctamente."

    write_log "Herramientas de laboratorio instaladas."

    pause

}

create_backup() {

    clear_screen
    show_banner

    BACKUP_NAME="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

    show_info "Creando copia de seguridad..."

    tar -czf "$BACKUP_DIR/$BACKUP_NAME" \
        "$BASE_DIR/modules" \
        "$BASE_DIR/config.sh" \
        "$BASE_DIR/functions.sh" \
        "$BASE_DIR/mx-toolkit.sh"

    write_log "Backup creado: $BACKUP_NAME"

    show_success "Backup guardado en:"
    echo "$BACKUP_DIR/$BACKUP_NAME"

    pause
}

restore_backup() {

    clear_screen
    show_banner

    echo "=========== BACKUPS DISPONIBLES ==========="
    echo

    ls -lh "$BACKUP_DIR"

    echo
    echo "Para restaurar manualmente:"
    echo
    echo "tar -xzf nombre_del_backup.tar.gz"

    pause
}

view_logs() {

    clear_screen
    show_banner

    if [ -f "$LOG_FILE" ]; then
        less "$LOG_FILE"
    else
        show_warning "No existe ningún archivo de log."
        pause
    fi

}

clean_logs() {

    clear_screen
    show_banner

    > "$LOG_FILE"

    write_log "Logs limpiados."

    show_success "Archivo de log limpiado."

    pause
}

compress_logs() {

    clear_screen
    show_banner

    FILE_NAME="logs_$(date +%Y%m%d_%H%M%S).tar.gz"

    tar -czf "$BACKUP_DIR/$FILE_NAME" "$LOG_DIR"

    show_success "Logs comprimidos correctamente."

    write_log "Logs comprimidos."

    pause
}

export_report() {

    clear_screen
    show_banner

    REPORT="$REPORT_DIR/report_$(date +%Y%m%d_%H%M%S).txt"

    {

        echo "========== MX TOOLKIT REPORT =========="
        echo

        date

        echo
        echo "Sistema"
        uname -a

        echo
        echo "Hostname"
        hostname

        echo
        echo "Uso de disco"
        df -h

        echo
        echo "Memoria"
        free -h

        echo
        echo "Interfaces"
        ip addr

    } > "$REPORT"

    show_success "Reporte generado."

    echo "$REPORT"

    pause
}