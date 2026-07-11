### MENÚ ###

network_menu() {

while true
do

    clear_screen
    show_banner

    echo "========== REDES =========="
    echo
    echo "1) Instalar herramientas"
    echo "2) Mostrar interfaces"
    echo "3) Mostrar IP"
    echo "4) Probar Internet"
    echo "5) Escanear red local"
    echo "6) Capturar tráfico"
    echo "7) Diagnóstico DNS"
    echo
    echo "0) Volver"

    read -rp "Seleccione una opción: " option

    case $option in

        1) install_network_tools ;;
        2) show_interfaces ;;
        3) show_ip ;;
        4) test_connection ;;
        5) scan_network ;;
        6) capture_packets ;;
        7) dns_diagnostic ;;
        0) break ;;
        *) show_error "Opción incorrecta"; pause ;;
    esac

done

}

### Array con herramientas de red ###
NETWORK_PACKAGES=(
iproute2
net-tools
nmap
tcpdump
tshark
dnsutils
traceroute
mtr
arp-scan
iw
wireless-tools
ethtool
netcat-openbsd
whois
)

# Metodo instalador
install_network_tools() {

    show_info "Instalando herramientas de red..."

    sudo apt install -y "${NETWORK_PACKAGES[@]}"
	
    write_log "Herramientas de red instaladas."

    show_success "Instalación completada."

    pause
}

show_interfaces() { 
    
    clear_screen 
    show_banner 
    echo "========== INTERFACES DE RED ==========" 
    echo 
    
    ip -br addr

    pause 
    
}

show_ip() { 
    
    clear_screen 
    show_banner 
    echo "========== INFORMACIÓN IP ==========" 
    echo 

    echo "Direcciones IP:" 
    ip addr show 
    
    echo 
    separator 
    
    echo "Puerta de enlace:" 
    ip route 
    
    echo separator 
    
    echo "Servidores DNS:" 
    
    cat /etc/resolv.conf 
    
    pause 
}

scan_network() { 
    
    clear_screen 
    show_banner 
    
    read -rp "Ingrese la red (Ej: 192.168.1.0/24): " NETWORK show_info "Escaneando la red..." 
    
    sudo nmap -sn "$NETWORK" 
    write_log "Escaneo realizado sobre $NETWORK" 
    
    pause 
    
}

capture_packets() { 
    
    clear_screen 
    show_banner 
    
    echo "Interfaces disponibles:" 
    ip -br link 
    
    echo 
    read -rp "Interfaz a capturar: " INTERFACE 

    echo 
    read -rp "Cantidad de paquetes (ej. 50): " COUNT 

    show_info "Capturando paquetes..." 
    
    sudo tcpdump -i "$INTERFACE" -c "$COUNT" 
    
    write_log "Captura realizada en $INTERFACE ($COUNT paquetes)" 
    
    pause 
    
}

dns_diagnostic() { 
    
    clear_screen 
    show_banner 
    
    read -rp "Dominio a consultar: " DOMAIN 
    
    echo
    echo "========== NSLOOKUP ==========" 
    nslookup "$DOMAIN" 
    
    echo 
    separator 
    
    echo "========== DIG ==========" 
    dig "$DOMAIN" 
    
    write_log "Diagnóstico DNS realizado para $DOMAIN" 
    
    pause 
    
}

test_connection() { 
    
    clear_screen 
    show_banner 
    
    read -rp "Host o IP a comprobar: " HOST 
    
    echo ping -c 4 "$HOST" 
    
    echo 
    separator 
    
    traceroute "$HOST" 
    
    write_log "Prueba de conectividad hacia $HOST" 
    
    pause 
    
}

