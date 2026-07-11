hardware_menu() {

while true
do

    clear_screen
    show_banner

    echo "========= HARDWARE ========="
    echo
    echo "1) Instalar herramientas"
    echo "2) Información del equipo"
    echo "3) Sensores"
    echo "4) Estado del disco"
    echo "5) Memoria RAM"
    echo "6) CPU"
    echo
    echo "0) Volver"

    read -rp "Seleccione una opción: " option

    case $option in

        1) install_hardware_tools ;;
        2) hardware_info ;;
        3) sensors_info ;;
        4) disk_health ;;
        5) memory_info ;;
        6) cpu_info ;;
        0) break ;;
        *) show_error "Opción incorrecta"; pause ;;
    esac

done

}

HARDWARE_PACKAGES=(
inxi
fastfetch
lshw
lm-sensors
smartmontools
nvme-cli
hdparm
usbutils
pciutils
dmidecode
hwinfo
cpufrequtils
)

install_hardware_tools() {

    show_info "Instalando herramientas de hardware..."

    install_packages "${HARDWARE_PACKAGES[@]}"

    show_success "Herramientas instaladas correctamente."

    pause
}


hardware_info() {

    clear_screen
    show_banner

    echo "========== INFORMACIÓN DEL HARDWARE =========="
    echo

    sudo inxi -F

    pause
}

memory_info() {

    clear_screen
    show_banner

    echo "========== MEMORIA =========="
    echo

    free -h

    echo
    separator

    sudo dmidecode -t memory

    pause
}

cpu_info() {

    clear_screen
    show_banner

    echo "========== PROCESADOR =========="
    echo

    lscpu

    echo
    separator

    cat /proc/cpuinfo

    pause
}

disk_health() {

    clear_screen
    show_banner

    echo "========== DISCOS =========="
    echo

    lsblk

    echo
    separator

    df -h

    echo
    separator

    echo "SMART disponible para comprobar el estado del disco."
    echo "Ejemplo: sudo smartctl -H /dev/sda"

    pause
}


## primera vez ejecutar: sudo sensors-detect
sensors_info() {

    clear_screen
    show_banner

    echo "========== SENSORES =========="
    echo

    sensors

    pause
}


