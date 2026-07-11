#!/bin/bash

#mostrar Menú con opciones
system_menu() {

while true
do
    clear_screen
    show_banner

    echo "========== SISTEMA =========="
    echo
    echo "1) Actualizar sistema"
    echo "2) Instalar herramientas básicas"
    echo "3) Limpiar paquetes"
    echo "4) Actualizar repositorios"
    echo "5) Reparar paquetes rotos"
    echo
    echo "0) Volver"

    read -rp "Seleccione una opción: " option

    case $option in

        1) update_system ;;
        2) install_basic_tools ;;
        3) clean_system ;;
        4) update_repositories ;;
        5) repair_packages ;;
        0) break ;;
        *) show_error "Opción incorrecta"; pause ;;
    esac

done

}

#actualizar systema
update_system() {

    show_info "Actualizando lista de paquetes..."
    write_log "Iniciando actualización del sistema."

    sudo apt update

    show_info "Instalando actualizaciones..."
    sudo apt full-upgrade -y

    show_info "Eliminando paquetes innecesarios..."
    sudo apt autoremove -y

    show_info "Limpiando caché..."
    sudo apt autoclean

    write_log "Actualización finalizada."

    show_success "Sistema actualizado."

    pause
}

#array de herramientas basicas
BASIC_PACKAGES=(
curl
wget
git
vim
nano
htop
btop
tree
zip
unzip
rsync
fastfetch

)

#funcion para instalar
install_basic_tools() {

    show_info "Instalando herramientas básicas..."

    sudo apt install -y "${BASIC_PACKAGES[@]}"

    write_log "Herramientas básicas instaladas."

    show_success "Instalación completada."

    pause
}


##### COMPLETAR ######

clean_system() {

    clear_screen
    show_banner

    show_info "Eliminando paquetes innecesarios..."

    sudo apt autoremove -y

    sudo apt autoclean

    sudo apt clean

    write_log "Limpieza del sistema realizada."

    show_success "Sistema limpiado correctamente."

    pause

}

repair_packages() {

    clear_screen
    show_banner

    show_info "Reparando paquetes..."

    sudo dpkg --configure -a

    sudo apt --fix-broken install -y

    write_log "Reparación de paquetes finalizada."

    show_success "Proceso finalizado."

    pause

}

update_repositories() {

    clear_screen
    show_banner

    show_info "Actualizando repositorios..."

    sudo apt update

    write_log "Repositorios actualizados."

    show_success "Repositorios actualizados."

    pause

}

confirm_action() {

    read -rp "$1 (S/N): " answer

    case "$answer" in
        s|S|y|Y)
            return 0
        ;;
        *)
            return 1
        ;;
    esac

}

install_everything() {

    clear_screen
    show_banner

    if confirm_action "¿Instalar todas las herramientas?"; then

        update_system
        install_basic_tools
        install_network_tools
        install_security_tools
        install_hardware_tools

        show_success "Instalación completada."

    else

        show_info "Instalación cancelada."

    fi

    pause

}
