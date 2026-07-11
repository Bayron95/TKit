#!bin/bash

source "$SCRIPT_DIR/modules/lab/nmap.sh"
source "$SCRIPT_DIR/modules/lab/tcpdump.sh"
source "$SCRIPT_DIR/modules/lab/iperf3.sh"
source "$SCRIPT_DIR/modules/lab/wireshark.sh"
source "$SCRIPT_DIR/modules/lab/netcat.sh"
source "$SCRIPT_DIR/modules/lab/socat.sh"
source "$SCRIPT_DIR/modules/lab/whois.sh"
source "$SCRIPT_DIR/modules/lab/aircrack.sh"
source "$SCRIPT_DIR/modules/lab/hashcat.sh"
source "$SCRIPT_DIR/modules/lab/hydra.sh"

LAB_PACKAGES=(
iperf3
whois
netcat-openbsd
socat
wireshark
tshark
aircrack-ng
hashcat
hydra
)

install_lab_tools() {

    clear_screen
    show_banner

    show_info "Instalando herramientas del laboratorio..."

    install_packages "${LAB_PACKAGES[@]}"

    show_success "Laboratorio instalado."

    pause
}




### Whois ###
whois_lookup() {

    clear_screen
    show_banner

    read -rp "Dominio: " DOMAIN

    whois "$DOMAIN"

    pause

}

### Netcat ###
netcat_help() {

    clear_screen
    show_banner

    echo "Ayuda de Netcat"
    echo

    nc -h

    pause

}

### Socat ###
socat_help() {

    clear_screen
    show_banner

    socat -h | less

    pause

}

### Wireshark ###
open_wireshark() {

    clear_screen
    show_banner

    wireshark &

    pause

}


### Aircrack-ng ###
aircrack_help() {

    clear_screen
    show_banner

    aircrack-ng --help

    pause

}

### HASHCAT ###}
hashcat_help() {

    clear_screen
    show_banner

    hashcat --help | less

    pause

}

### HYDRA ###
hydra_help() {

    clear_screen
    show_banner

    hydra -h

    pause

}


lab_menu() {

while true
do

    clear_screen
    show_banner

    echo
    echo "========== LABORATORIO =========="
    echo
    echo "1) Instalar herramientas"
    echo "2) NMAP"
    echo "3) Tcpdump"
    echo "4) Wireshark"
    echo "5) iperf3"
    echo "6) whois"
    echo "7) Netcat"
    echo "8) Socat"
    echo "9) Aircrack-ng"
    echo "10) Hashcat"
    echo "11) Hydra"
    echo
    echo "0) Volver"
    echo

    read -rp "Seleccione una opción: " option

    case "$option" in

        1) install_lab_tools ;;

        2) nmap_menu ;;

        3) tcpdump_menu ;;

        4) wireshark_menu ;;

        5) iperf_menu ;;

        6) whois_menu ;;

        7) netcat_menu ;;

        8) socat_menu ;;

        9) aircrack_menu ;;

        10) hashcat_menu ;;

        11) hydra_menu ;;

        0) break ;;
        *)
            show_error "Opción inválida."
            pause
        ;;
    esac

done

}