# MX Network Toolkit

Suite de administración, diagnóstico de redes y laboratorio para GNU/Linux desarrollada en Bash.

---

## Descripción

MX Network Toolkit es una aplicación modular diseñada para facilitar tareas de administración de sistemas, diagnóstico de redes, recopilación de información del sistema y aprendizaje de herramientas de laboratorio.

El proyecto está orientado a distribuciones basadas en Debian, especialmente:

- MX Linux
- Debian
- Linux Mint
- Ubuntu

---

## Características

- Actualización del sistema
- Herramientas básicas
- Diagnóstico de red
- Información de hardware
- Seguridad
- Utilidades del sistema
- Información del sistema
- Laboratorio de redes
- Sistema de reportes
- Sistema de logs
- Menús interactivos

---

# Estructura

```
mx-network-toolkit/
│
├── mx-toolkit.sh
├── config.sh
├── functions.sh
│
├── logs/
├── backups/
├── reports/
│
└── modules/
```

---

# Módulos

## Sistema

- Actualizar sistema
- Reparar paquetes
- Limpiar sistema
- Actualizar repositorios

---

## Información

- Resumen del sistema
- Estado de red
- Servicios
- Procesos
- Usuarios
- Espacio en disco

---

## Hardware

- CPU
- Memoria
- Sensores
- SMART
- Información del hardware

---

## Red

- Interfaces
- Direcciones IP
- Diagnóstico DNS
- Escaneo de red
- Captura de paquetes
- Conectividad

---

## Seguridad

- Firewall
- Fail2ban
- Auditoría
- Actualizaciones
- Configuración básica

---

## Utilidades

- Backups
- Restauración
- Logs
- Reportes
- Compresión

---

## Laboratorio

Incluye herramientas para practicar en entornos propios o autorizados.

Actualmente integra:

- Nmap
- Tcpdump
- Wireshark
- Iperf3
- Whois
- Netcat
- Socat
- Aircrack-ng
- Hashcat
- Hydra

---

# Reportes

Los reportes se almacenan en:

```
reports/
```

Ejemplos:

```
reports/
    nmap/
    pcap/
    whois/
    network/
    system/
```

---

# Logs

Toda la actividad queda registrada en:

```
logs/install.log
```

---

# Requisitos

- Bash 5+
- sudo
- apt
- Debian o derivados

---

# Instalación

```bash
git clone <repositorio>

cd mx-network-toolkit

chmod +x mx-toolkit.sh

./mx-toolkit.sh
```

---

# Estado del proyecto

Versión actual:

```
v1.0 (en desarrollo)
```

---

# Roadmap

Próximamente:

- Plugins
- Temas de colores
- Dashboard
- Exportación PDF
- Reportes HTML
- Benchmark
- Menús dinámicos
- Detección automática de herramientas
- Gestión de configuraciones

---

# Licencia

MIT License
