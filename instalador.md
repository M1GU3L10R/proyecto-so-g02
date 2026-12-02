# Cuadro comparativo del instalador

[Volver al inicio](./){: .volver}

Comparación del instalador de cada distribución.

| Aspecto | Linux Mint 22.3 | Rocky Linux 10.3 | Debian 13.7 |
| :--- | :--- | :--- | :--- |
| **Instalador** | **Ubiquity** (instalador gráfico en entorno Live). | **Anaconda** (instalador gráfico o modo texto). | **Debian-Installer (d-i)** (modo texto/ncurses o gráfico GTK) y **Calamares** (en versiones Live). |
| **Herramienta de particionado** | **GParted / Partman** (integrado en Ubiquity mediante la opción *"Más opciones"*). | **Blivet-GUI** (integrado en Anaconda bajo *"Personalizado"*). | **Partman** (integrado en Debian-Installer en modo *"Manual"*). |
| **Comando para instalar y actualizar paquetes** | `sudo apt update && sudo apt upgrade`<br>`sudo apt install <paquete>` | `sudo dnf update`<br>`sudo dnf install <paquete>` | `sudo apt update && sudo apt upgrade`<br>`sudo apt install <paquete>` |
| **Firewall** | **UFW** (Uncomplicated Firewall) como interfaz por defecto sobre `nftables`/`iptables`. | **firewalld** (`firewall-cmd`) como demonio predeterminado sobre `nftables`. | **nftables** (o `iptables` heredado) por defecto; **UFW** disponible para instalar. |
| **Grupo de administradores** | `sudo` | `wheel` | `sudo` |
| **Comando para iniciar y detener servicios** | `sudo systemctl start <servicio>`<br>`sudo systemctl stop <servicio>` | `sudo systemctl start <servicio>`<br>`sudo systemctl stop <servicio>` | `sudo systemctl start <servicio>`<br>`sudo systemctl stop <servicio>` |

