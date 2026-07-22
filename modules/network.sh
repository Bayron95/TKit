### MENÚ ###

network_menu() {

while true
do

    clear_screen
    show_banner

    echo "========== REDES =========="
    echo
    echo "1) Instalar herramientas"
    echo "2) Scanner redes WIFI e información"
    echo "3) Mostrar interfaces"
    echo "4) Mostrar IP"
    echo "5) Probar Internet"
    echo "6) Escanear red local"
    echo "7) Capturar tráfico"
    echo "8) Diagnóstico DNS"
    echo
    echo "0) Volver"

    read -rp "Seleccione una opción: " option

    case $option in

        1) install_network_tools ;;
        2) scan_wifi_host ;;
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

scan_wifi_host() {

    clear_screen
    show_banner

    read -rp "Interfaz Wi-Fi: " IFACE

    show_info "Escaneando redes cercanas..."
    echo

    print_wifi_header

    sudo iw dev "$IFACE" scan | parse_iw_scan

    echo
    show_success "Escaneo finalizado."

    write_log "Escaneo Wi-Fi realizado."

    pause
}

print_wifi_header() {

    printf "%-25s %-20s %-7s %-10s %-10s %-12s %-10s\n" \
        "SSID" \
        "BSSID" \
        "CANAL" \
        "FRECUENCIA" \
        "SEÑAL" \
        "SEGURIDAD" \
        "BANDA"

    printf '%.100s\n' "----------------------------------------------------------------------------------------------------"

}

### Calidad de señal
signal_quality() {

    local RSSI=$1

    if (( RSSI >= -50 )); then

        echo "Excelente"

    elif (( RSSI >= -60 )); then

        echo "Muy buena"

    elif (( RSSI >= -70 )); then

        echo "Buena"

    elif (( RSSI >= -80 )); then

        echo "Aceptable"

    else

        echo "Débil"

    fi

}

### Ancho de banda
wifi_band() {

    local FREQ=$1

    if (( FREQ < 3000 )); then

        echo "2.4 GHz"

    elif (( FREQ < 6000 )); then

        echo "5 GHz"

    else

        echo "6 GHz"

    fi

}

### mostrar en una fila 
print_wifi_row() {

    local SSID="$1"
    local BSSID="$2"
    local CHANNEL="$3"
    local FREQ="$4"
    local SIGNAL="$5"
    local SECURITY="$6"

    BAND=$(wifi_band "$FREQ")

    QUALITY=$(signal_quality "$SIGNAL")

    printf "%-24s %-18s %-7s %-8s %-8s %-12s %-10s %-10s\n" \
        "$SSID" \
        "$BSSID" \
        "$CHANNEL" \
        "$FREQ" \
        "$BAND" \
        "${SIGNAL} dBm" \
        "$QUALITY" \
        "$SECURITY"

}

parse_iw_scan() {

awk '

/^BSS / {

    if (ssid != "") {

        print ssid "|" bssid "|" channel "|" freq "|" signal "|" security

    }

    ssid=""
    channel=""
    freq=""
    signal=""
    security="Abierta"

    bssid=$2

}

/SSID:/ {

    sub(/^[ \t]*SSID: /,"")

    ssid=$0

}

/freq:/ {

    freq=$2

}

/signal:/ {

    signal=int($2)

}

/DS Parameter set: channel/ {

    channel=$NF

}

/RSN:/ {

    security="WPA2/WPA3"

}

/WPA:/ {

    security="WPA"

}

END{

    if (ssid != "")

        print ssid "|" bssid "|" channel "|" freq "|" signal "|" security

}

' |

while IFS="|" read -r SSID BSSID CHANNEL FREQ SIGNAL SECURITY
do

    print_wifi_row \
        "$SSID" \
        "$BSSID" \
        "$CHANNEL" \
        "$FREQ" \
        "$SIGNAL" \
        "$SECURITY"

done

}