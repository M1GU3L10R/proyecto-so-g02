# Sprint 1 · Montaje

[Volver al inicio](./){: .volver}

## Video

<a href="https://youtu.be/gAaY7ngExcc" target="_blank" rel="noopener noreferrer" style="display: inline-block; padding: 12px 24px; background-color: #c1121f; color: #ffffff; text-decoration: none; border-radius: 6px; font-weight: bold; font-family: sans-serif;">
  ▶ Ver Video Sprint 1 en YouTube
</a>

## Referencia, adaptación y evidencias

1. **Referencia del docente:**

   [Consultar documento PDF](https://campusvirtual.univalle.edu.co/moodle/pluginfile.php/5371733/mod_resource/content/1/Proyecto%20Final%20Sistemas%20Operativos%202026%20Sem_2_V11.pdf)

   [Consultar proyecto de referencia](https://joalcasta-uv.github.io/so-proyecto-final-demo/sprint-1.html)

   [Consultar guía PDF](https://campusvirtual.univalle.edu.co/moodle/pluginfile.php/5371014/mod_resource/content/1/2.%20Guia_Particionamiento_y_Sistemas_de_Archivos.pdf)
2. **Lo que investigamos y adaptamos:** Investigamos el proceso de instalación de Linux Mint 22.3 Cinnamon en una máquina virtual utilizando Oracle VirtualBox. También consultamos información sobre los requisitos de hardware, la asignación de memoria RAM y procesadores, la configuración gráfica y el particionado manual del disco.
3. **Evidencias:** los cinco puntos siguientes.

## Tabla Resumen — Sprint 1

| Punto (Guía v11) | Configuración y Justificación de Particiones | Comandos Verificados | Evidencia en la Página |
| :--- | :--- | :--- | :--- |
| **1. VM Gráfica (`g02-grafica`)** | **Linux Mint 22.3 Cinnamon** (4 GB RAM, 2 CPU, 25 GB disco).<br>• `/` (13 GB): Espacio suficiente para el sistema operativo, entorno gráfico y programas.<br>• `swap` (1,9 GB): Memoria de intercambio para respaldar la RAM.<br>• `/home` (8,4 GB): Aísla los archivos personales y configuraciones de usuario.<br>• `/boot/efi` (488 MB): Espacio necesario para los archivos de arranque UEFI.<br>**Apps:** Firefox, Chromium, Nano y gedit. | `date`<br>`lsblk`<br>`df -h`<br>`cat /etc/fstab`<br>`sudo apt install -y chromium gedit` | [Ir a sección 1](#1-vm-gráfica-g02-grafica) |
| **2. VM Consola (`g02-consola`)** | **Rocky Linux** (sin entorno gráfico, 2 GB RAM, 2 CPU, 25 GB disco).<br>• `/` 8,59GB: Espacio para el sistema base y binarios del servidor.<br>• `swap` 1.07GB: Área de paginación de apoyo a la memoria RAM.<br>• `/home` 1.07GB: Directorio independiente para archivos de los usuarios.<br>• `/var` 10.74GB: Espacio dedicado para registros (`logs`), caché y contenedores Docker.<br>**Utilidades:** `make`, `rsync`, `curl`, `git` y `wget`. | `date`<br>`lsblk`<br>`df -h`<br>`make --version`<br>`rsync --version`<br>`curl --version`<br>`git --version`<br>`wget --version` | [Ir a sección 2](#2-vm-de-consola-g02-consola) |
| **3. Configuración de Red** | Dos adaptadores en VirtualBox:<br>• **Adaptador 1 (NAT):** Salida a Internet para descargar paquetes.<br>• **Adaptador 2 (Solo-anfitrión):** Red interna para comunicación entre `g02-grafica` y `g02-consola` (`192.168.56.102`). | `date`<br>`ip a`<br>`ping -c 4 192.168.56.102`<br>`ping -c 4 <IP-grafica>` | [Ir a sección 3](#3-red) |
| **4. Conexión SSH** | Conexión remota segura desde `g02-grafica` hacia `g02-consola` a través de la red Solo-anfitrión y transferencia de archivo de prueba. | `date`<br>`ssh faver@192.168.56.102`<br>`hostname` | [Ir a sección 4](#4-ssh) |
| **5. Instantáneas y Código** | Creación de la instantánea `instalacion-limpia` en ambas VMs apagadas y verificación del código asignado (`ND02-Q87V`) en `codigo_sprint1.txt`. | `date`<br>`cat codigo_sprint1.txt` | [Ir a secciones 5 y 6](#5-instantáneas) |

---

## 1. VM gráfica (g02-grafica)

**Qué hicimos:** Creamos una máquina virtual llamada `g02-grafica` utilizando Oracle VirtualBox e instalamos Linux Mint 22.3 Cinnamon de 64 bits. Configuramos 4 GB de memoria RAM, 2 procesadores y un disco virtual de 25 GB. Durante la instalación realizamos un particionado manual del disco, asignando espacios independientes para el sistema raíz (`/`), la memoria de intercambio (`swap`), los archivos personales (`/home`) y el arranque (`/boot/efi`). Finalmente, verificamos las particiones desde la terminal e instalamos Chromium y gedit para contar con dos navegadores y dos editores de texto.

### Paso 1. Instalación de recursos

![ISO de Linux Mint 22.3 y VirtualBox en el escritorio](img/s1-iso-y-virtualbox.png)

ISO descargada (`linuxmint-22.3-cinnamon-64bit.iso`) y VirtualBox instalado desde su página oficial (`https://www.virtualbox.org/wiki/Downloads`).

### Paso 2. Creación de la máquina virtual

**2.1 Asignación de nombre**

![Asistente de VirtualBox con el nombre g02-grafica](img/s1-grafica-nombre-vm.png)

VM creada con el nombre `g02-grafica` y la ISO de Linux Mint 22.3 Cinnamon de 64 bits.


**2.2 Especificaciones de hardware**

![Hardware de la VM: 4096 MB de RAM, 2 CPU y 25 GB de disco](img/s1-grafica-hardware.png)

Asignamos los siguientes recursos de hardware a la máquina virtual:

- Memoria RAM: 4096 MB (4 GB).
- Procesadores: 2 CPU.
- Disco duro virtual: 25 GB.

Se asignaron 4 GB de RAM para permitir el funcionamiento adecuado de Linux Mint con su entorno gráfico y las aplicaciones necesarias para el proyecto. Se utilizaron 2 procesadores virtuales para distribuir las tareas del sistema y se reservó un disco de 25 GB para instalar el sistema operativo, sus aplicaciones y los archivos personales.

Esta configuración permite ejecutar la máquina virtual sin asignarle todos los recursos disponibles del equipo anfitrión.

### Paso 3. Configuración de la pantalla

![Configuración de pantalla: 128 MB de video y VBoxSVGA](img/s1-grafica-pantalla.png)

Configuramos la memoria de video en 128 MB y seleccionamos el controlador gráfico VBoxSVGA.

Se utilizó esta configuración para proporcionar los recursos gráficos necesarios para el entorno de escritorio Cinnamon de Linux Mint y mejorar la compatibilidad de la máquina virtual con su interfaz gráfica.

### Paso 4. Editor de particiones durante la instalación

![Configuración de Partcionamiento de la maquina virtual](img/s1-grafica-particiones.jpeg)


### Paso 5. Particiones verificadas en la terminal

**Comandos:**

```
date && lsblk
df -h
cat /etc/fstab
```

![Terminal de miguel@g02-grafica con date, lsblk, df -h y cat /etc/fstab](img/s1-grafica-terminal.png)

Particiones creadas: `/` (13 GB), swap (1,9 GB), `/home` (8,4 GB) y `/boot/efi` (488 MB).

**Explicación de cada partición (razón del tamaño):**

1. `/`: (13 GB): Es la partición raíz donde se instala Linux Mint, sus archivos principales, bibliotecas y programas. Se asignaron 13 GB para disponer de espacio suficiente para el funcionamiento del sistema y la instalación de aplicaciones.
2. swap: (1,9 GB): Es el espacio de intercambio que utiliza Linux cuando necesita complementar la memoria RAM. Se asignaron aproximadamente 1,9 GB para apoyar la administración de memoria y permitir la transferencia temporal de datos entre la RAM y el disco.
3. `/home`: (8,4 GB): Almacena los archivos personales, documentos, descargas y configuraciones de los usuarios. Se asignaron 8,4 GB para mantener los datos personales separados de los archivos principales del sistema.
4. `/boot/efi`:  (488 MB): Es la partición destinada a almacenar los archivos necesarios para el arranque del sistema mediante UEFI. Se asignaron 488 MB para disponer de espacio suficiente para los archivos de arranque.

### Paso 6. Dos navegadores y dos editores

**Comando:**

![Terminal con el comando para instalar Chromium y gedit](img/s1-grafica-instalar-programas.png)

![Escritorio con Firefox, Chromium, gedit y nano abiertos a la vez](img/s1-grafica-escritorio.png)

Firefox: navegador web que ya venía instalado con Linux Mint.
Chromium: segundo navegador, instalado mediante la terminal.
Nano: editor de texto que ya estaba disponible en el sistema y funciona desde la terminal.
gedit: editor de texto gráfico instalado mediante el gestor de paquetes APT.

Para instalar las aplicaciones ejecutamos:
sudo apt update
sudo apt install -y chromium gedit

El primer comando actualiza la información de los repositorios y el segundo instala Chromium y gedit junto con sus dependencias.
Finalmente, abrimos simultáneamente Firefox, Chromium, Nano y gedit para comprobar que las cuatro aplicaciones funcionaban correctamente.

---

## 2. VM de consola (g02-consola)

**Qué hicimos:** Creamos una máquina virtual llamada `g02-consola` en Oracle VirtualBox configurada con 2 procesadores y un disco virtual de 25 GB. Realizamos un particionado manual asignando espacios independientes para el sistema raíz (`/`), la memoria de intercambio (`swap`), los archivos personales (`/home`) y los datos variables/registros del sistema (`/var`). Finalmente, verificamos las particiones desde la consola e instalamos las utilidades `make`, `rsync`, `curl`, `git` y `wget`.

### Paso 1. Creación y hardware de la máquina virtual

![Configuración de la VM g02-consola: 25 GB de disco](img/hard%20disck-%20vm%20consola%20.png)

![Configuración de la VM g02-consola: 2 GB de Ram y 2 CPU](img/memoria%20y%20cpu-%20vm%20consola.png)

Asignamos los recursos de hardware a la máquina virtual `g02-consola`:

- Procesadores: 2 CPU.
- Disco duro virtual: 25 GB.
- Memoria RAM: 2 GB.


### Paso 2. Edición de particiones de VM consola

![Configuración de Particionamiento de la maquina virtual](img/particiones-vm-consola.png)


### Paso 3. Particiones verificadas en la consola

**Comandos:**

```
date && lsblk
df -h
cat /etc/fstab
```

![Consola de particiones y codigos verificados](img/comandos-y-particiones-verificadas.png)

---

## 3. Red

**Qué hicimos:** Configuramos la conectividad de red de ambas máquinas virtuales (g02-grafica y g02-consola) en VirtualBox utilizando el Adaptador 1 en modo NAT (para salida a internet/repositorios) y el Adaptador 2 en modo Red solo-anfitrión (Host-only) (para comunicación interna entre el anfitrión y las VMs). Verificamos las direcciones IP asignadas y comprobamos la conectividad mediante ping en ambos sentidos.

### Paso 1. Verificación de IP y pruebas de conectividad (ping)

*Verificación de IP:*

![Verificación de IP consola](img/ip-vm-consola.png)

![Verificación de IP grafica](img/ip-vm-grafica.png)



*Pruebas de conectividad:*

![Pruebas de conectividad consola](img/ping-VM-consola.png)

![Pruebas de conectividad grafica](img/ping-VM-grafica.png)

---

## 4. SSH

**Qué hicimos:** Realizamos la conexion de VM grafica a VM consola mediante SSH, utilizando el siguiente comando:

**Comandos:**

```
ssh faver@192.168.56.102
```

![Comando de conexion en consola](img/ssh-conexion.png)



**prueba en la conexion ssh:** Como prueba creamos y enviamos un archivo TXT con el texto "Hola" desde la VM grafica hacia la VM consola:

![Prueba: enviar archivo TXT de VM grafica a VM consola](img/prueba-de-ssh-1.png)

![Prueba: Recibir archivo TXT de la VM grafica](img/prueba-de-ssh-2.png)

---

## 5. Instantáneas

**Qué hicimos:** Creamos una instantánea (snapshot) llamada instalacion-limpia en cada máquina virtual (g02-grafica y g02-consola) con las máquinas virtuales apagadas, para conservar un punto limpio de referencia antes de realizar cambios posteriores.

**Captura:**

![Instantanea VM grafica](img/instantanea-vm-grafica.png)

![Instantanea VM consola](img/instantanea-vm-consola.png)

---

## 6. Código de la Sprint

**Qué hicimos:** Guardamos el código asignado (ND02-Q87V) en el archivo codigo_sprint1.txt dentro de nuestras dos máquinas virtuales y lo mostramos en pantalla junto con la fecha y hora del sistema (date), comprobando así la autenticidad de las VMs y su ejecución dentro del plazo de entrega..

**Captura:**

![Código Sprint](img/Sprint1_Codigo.png)

---

## Errores y soluciones

**Error 1:** 

![Error de partición EFI](img/error.png)

*Error:* No se encontro ninguna partición del sistema EFI. Es probable que este sistema no pueda arrancar correctamente y el proceso de instalación podria fallar.
Porfavor,  vuelve atras y agrega una partición del sistema EFI, o continua bajo tu propio riesgo.

*Causa probable:* No se encontro una partición del sistema EFI.

*Solución aplicada:* Volver al apartado de particiones y asignarle una partición de entre 200 - 512 MB.
