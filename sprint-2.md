# Sprint 2 · Servicios

[Volver al inicio](./){: .volver}

## Video (máximo 4 minutos)

<a href="https://youtu.be/xDaqMani29E" target="_blank" rel="noopener noreferrer" style="display: inline-block; padding: 12px 24px; background-color: #c1121f; color: #ffffff; text-decoration: none; border-radius: 6px; font-weight: bold; font-family: sans-serif;">
  ▶ Ver Video Sprint 1 en YouTube
</a>


## Referencia, adaptación y evidencias

1. **Referencia del docente:**

   [Consultar documento PDF](https://campusvirtual.univalle.edu.co/moodle/pluginfile.php/5371733/mod_resource/content/1/Proyecto%20Final%20Sistemas%20Operativos%202026%20Sem_2_V11.pdf)

   [Consultar proyecto de referencia](https://joalcasta-uv.github.io/so-proyecto-final-demo/sprint-1.html)

   [Consultar guía PDF](https://campusvirtual.univalle.edu.co/moodle/pluginfile.php/5371014/mod_resource/content/1/2.%20Guia_Particionamiento_y_Sistemas_de_Archivos.pdf)

2. **Lo que investigamos y adaptamos:** Los comandos de la VM de consola se adaptaron a Rocky Linux (familia Fedora/RHEL): gestor de paquetes `dnf`, firewall `firewalld` (`firewall-cmd`), grupo de administradores `wheel` y Docker Engine desde el repositorio de CentOS, porque Docker no lista Rocky como plataforma verificada. En Linux Mint (VM gráfica) se usaron los equivalentes de la familia Debian/Ubuntu (`apt` y grupo `sudo`).

3. **Evidencias:** los nueve puntos siguientes y el código del sprint. Todas las capturas muestran el prompt y el comando `date`.

**Datos de las máquinas:**

1. `g02-consola` (Rocky Linux): usuario principal `faver`, IP de la red solo-anfitrión `192.168.56.102`.
2. `g02-grafica` (Linux Mint): usuario principal `miguel`
3. Usuarios del equipo en la consola: `miguel`, `faver` y `luis`.

## Tabla Resumen — Sprint 2

| Punto | Configuración | Comandos principales | Evidencia |
| :--- | :--- | :--- | :--- |
| **1. Usuarios y grupo** | Grupo `proyecto`, un usuario por integrante y carpeta `/srv/proyecto` con permisos `2770`. | `groupadd`<br>`useradd`<br>`chmod 2770`<br>`id`<br>`getent group proyecto` | [Ir a sección 1](#s2-1) |
| **2. sudo y permisos** | `faver` con sudo (grupo `wheel`) y `luis` sin sudo; ejemplos de `chmod` y `chown`. | `id`<br>`sudo whoami`<br>`chmod`<br>`chown` | [Ir a sección 2](#s2-2) |
| **3. Firewall** | `firewalld` con SSH permitido; puerto 8080 cerrado y luego abierto. | `firewall-cmd`<br>`python3 -m http.server`<br>`curl` | [Ir a sección 3](#s2-3) |
| **4. Llave SSH y actualización** | Par de llaves en Linux Mint, ingreso sin contraseña y actualización de Rocky. | `ssh-keygen`<br>`ssh-copy-id`<br>`dnf update` | [Ir a sección 4](#s2-4) |
| **5. Script gráfico** | Script Bash lanzado desde un ícono `.desktop`. | `chmod +x`<br>`.desktop` | [Ir a sección 5](#s2-5) |
| **6. Script de consola** | Script con argumento, validaciones y código de salida. | `./respaldo.sh`<br>`echo $?` | [Ir a sección 6](#s2-6) |
| **7. Procesos** | Estados R, S, T y Z, `kill`, `nice`, `renice` y `/proc`. | `ps`<br>`top`<br>`pstree`<br>`kill`<br>`nice` | [Ir a sección 7](#s2-7) |
| **8. Docker Engine** | Docker instalado, servicio habilitado y `hello-world` sin `sudo`. | `docker version`<br>`docker run hello-world`<br>`docker info` | [Ir a sección 8](#s2-8) |
| **Código del sprint** | `codigo_sprint2.txt` en las dos VMs. | `cat`<br>`date` | [Ir a sección 9](#s2-9) |

---

## 1. Usuarios y grupo {#s2-1}

**Qué hicimos:** En la VM de consola (Rocky Linux) creamos el grupo `proyecto` y un usuario por integrante. El usuario `faver` ya existía como usuario principal, así que solo se agregó al grupo. Luego creamos `/srv/proyecto` y configuramos sus permisos para que el grupo pueda leer y escribir y los demás usuarios no puedan entrar.

**Comandos**
```bash
date

"Muestra la identidad del usuario actual en la terminal"
id

"muestra la lista completa de grupos configurados"
getent group

"Muestra los permisos, el propietario y el grupo del directorio"
ls -ld /srv/proyecto

"Inicia una sesión temporal como el usuario felipe"
su - felipe -c "id && cat /srv/proyecto/prueba_miguel.txt"

"Ejecuta el comando de lectura cat suplantando directamente al usuario invitado"
sudo -u invitado cat /srv/proyecto/prueba_miguel.txt
```

**Evidencias:**
### Usuarios

![Usuarios creados](img/Sprint2/usuarios%20y%20grupo/id_nombre.jpeg)

Muestra la fecha con el comando `date` y con id muestra cada usuario y sus grupos 

### Grupo Proyecto

![Grupo proyecto](img/Sprint2/usuarios%20y%20grupo/grupo_proyecto.jpeg)

Aparecen los integrantes del grupo `proyecto`

### Permisos del directorio

![Permisos del directorio](img/Sprint2/usuarios%20y%20grupo/permisos_carpeta.jpeg)

Se ve el grupo `proyecto` y aparecen los permisos `rwxrws---`

### Accesos permitido y denegado 

![Acceso permitido](img/Sprint2/usuarios%20y%20grupo/prueba_crear_leer.jpeg)

Muestra que el usuario `Felipe` tiene permitido mostrar el contenido en la pantalla con el comando `cat /srv/proyecto/prueba_miguel.txt` 

![Acceso acceso denegado](img/Sprint2/usuarios%20y%20grupo/prueba_invitado.jpeg)

Muestra que el usuario `Invitado` no tiene permitido mostrar el contenido en la pantalla con el comando `cat /srv/proyecto/prueba_miguel.txt` 

--- 

## 2. sudo y permisos {#s2-2}

**Qué hicimos:** Probamos dos usuarios con distintos privilegios: `faver`, con permisos de administrador mediante `sudo`, y `invitado`, sin esos permisos. Comprobamos que `faver` puede ejecutar comandos administrativos y que a `luis` se le niega. Además, usamos `chmod` y `chown` sobre un archivo de prueba.

**Comandos**
```bash
date

"Verifica si tu usuario actual tiene permisos para ejecutar comandos como superusuario root"
sudo whoami

"Modifica los permisos de acceso"
sudo chmod

"Cambia el usuario propietario y/o el grupo dueño de un archivo o directorio."
sudo chown

"Lista los archivos y subcarpetas dentro del directorio actual en formato largo"
ls -l
```

**Evidencias:**
### Sudo permitido

![Usuario con sudo](img/Sprint2/sudo%20y%20permisos/sudo_whoami_root.png)

En la imagen vemos con el comando `sudo whoami` que el usuario `faver` tiene permisos de administrador porque devuelve `root`

### Sudo negado

![Usuario sin permisos sudo](img/Sprint2/sudo%20y%20permisos/sudo_whoami_denegado.png)

En esta imagen vemos un caso distinto con el usuario `invitado` el cual no tiene permisos de administrador

### Cambio de propietario de archivo

![Cambio de propietario](img/Sprint2/sudo%20y%20permisos/sudo_chown.png)

Se crea el archivo `prueba.txt` con el comando `sudo touch` dentro de la carpeta /srv/proyecto/prueba y luego cambiamos el propietario del archivo con `chown` 

### Cambio de permisos a un usuario 

![Cambio de permisos](img/Sprint2/sudo%20y%20permisos/sudo_chmod.png)

En la imagen se ejecuta el comando `sudo cdmod 640`, el cual asigna lectura y escritura (6) al propietario, solo lectura (4) al grupo, y ningun permiso (0) al resto de usuarios sobre un archivo. 

---

## 3. Firewall {#s2-3}

**Qué hicimos:** Activamos `firewalld` en Rocky Linux con SSH permitido y lo demás negado. Levantamos un servidor de prueba en el puerto 8080 y, desde Linux Mint, comprobamos que `curl` no respondía con el puerto cerrado. Después abrimos el 8080 y repetimos la prueba, que ya respondió.

**Comandos**
```bash
date
"Activar el firewall con SSH permitido y el resto bloqueado"
sudo systemctl enable --now firewalld
sudo firewall-cmd --set-default-zone=public
sudo firewall-cmd --permanent --add-service=ssh
sudo firewall-cmd --reload
sudo firewall-cmd --list-all

"Levantar el servidor HTTP en el puerto 8080"
ip -4 addr
python3 -m http.server 8080

"Probar conexión desde la VM gráfica - Falla "
curl -i http://192.168.56.102:8080

"Abrir el puerto 8080 en el firewall"
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload
sudo firewall-cmd --list-all

"Probar conexión nuevamente desde la VM gráfica"
curl -i http://192.168.56.102:8080
```

**Evidencias:**

### Estado del firewall y reagla SSH
![Estado del firewall y regla SSH](img/Sprint2/firewall/shh_permitido_otro_negado.png)

Muestra la terminal de `g02-consola` donde se inicia y habilita el servicio firewalld, se establece la zona predeterminada en public, se confirma que el servicio SSH está permitido y se verifica la configuración activa mediante `--list-all`

### Levanta server en puerto 8080
![Levantar server en puerto 8080](img/Sprint2/firewall/levanta_server_8080.png)

Muestra en `g02-consola` la obtención de la dirección IP de la interfaz de red `192.168.56.102` y la ejecución de un servidor HTTP

### Prueba de conexión con el puerto cerrado
![Prueba de conexión con el puerto cerrado](img/Sprint2/firewall/curl_VMg_falla.png)

Muestra la terminal de la máquina `g02-grafica` ejecutando una petición curl hacia `192.168.56.102:8080`. La conexión falla (Failed to connect) porque el firewall de la consola mantiene bloqueado el puerto 8080.

### Regla del puerto 8080 habilitada
![Regla del puerto 8080 habilitada](img/Sprint2/firewall/abre_puerto.png)

Muestra nuevamente `g02-consola` agregando de forma permanente el puerto 8080/tcp a las reglas de firewalld, recargando el servicio y confirmando en la salida de `--list-all` que 8080/tcp ya aparece habilitado junto con ssh.

### Respuesta del servidor con curl 
![Respuesta del servidor con curl](img/Sprint2/firewall/curl_responde.png)

Muestra en `g02-grafica` la repetición del comando curl hacia `192.168.56.102:8080`, obteniendo esta vez una respuesta exitosa `HTTP/1.0 200 OK` y visualizando el código HTML con el listado del directorio del servidor.

---

## 4. Llave SSH y actualización {#s2-4}

**Qué hicimos:** Desde Linux Mint generamos un par de llaves SSH, copiamos la pública a Rocky Linux y entramos sin escribir la contraseña de la cuenta. Después actualizamos el sistema de Rocky.

**Comandos**
```bash
date

"Generar el par de llaves SSH en la VM gráfica"
ssh-keygen -t ed25519

"Actualizar el sistema y verificar paquetes"
sudo apt update && sudo apt upgrade -y
sudo dpkg --configure -a && sudo apt --fix-broken install -y
```

**Evidencias:**
### Generación de par de llaves SSH
![Generando par de llaves SSH](img/Sprint2/LLave%20SSH/generando_llaves_SSh.png)

Muestra en `g02-grafica` la creación del par de llaves Ed25519 `id_ed25519 privada` e `id_ed25519.pub` pública sin frase de paso mediante `ssh-keygen -t ed25519`.

### Copia la llave pública a la consola 
![actualizando el sistema](img/Sprint2/LLave%20SSH/actualizando_sistem1.png)

La imagen tambien muestra como se entra sin contraseña con la llave publica

### Actualización del sistema
![actualizando el sistema](img/Sprint2/LLave%20SSH/actualizando_sistem1.png)
![actualizando el sistema](img/Sprint2/LLave%20SSH/actualizando_sistem2.png)

Muestra la actualización completa de repositorios y paquetes del sistema con `apt update && apt upgrade -y`, finalizando con la actualización de `initramfs` y `grub` y verificando con `dpkg` y `apt --fix-broken` que no quedaron paquetes rotos ni pendientes.

---

## 5. Script gráfico {#s2-5}

**Qué hicimos:** En Linux Mint escribimos un script en Bash que realiza una tarea útil con archivos y que incluye una función, un `if`, un ciclo y comentarios. Lo ejecutamos desde un lanzador `.desktop` con ícono, en el menú de aplicaciones o en el escritorio. El script permitirá seleccionar una carpeta mediante una ventana grafica y crear un respaldo .tar.gz

<a href="https://github.com/M1GU3L10R/proyecto-so-g02/blob/main/Scripts/script_grafico.sh" target="_blank" rel="noopener noreferrer" style="display: inline-block; padding: 12px 24px; background-color: #c1121f; color: #ffffff; text-decoration: none; border-radius: 6px; font-weight: bold; font-family: sans-serif;">
  ▶ Ver código del script grafico en el repositorio
</a>

**Comandos**
```bash
date

"Instalar y verificar dependencias"
sudo apt install zenity tar
zenity --version
tar --version

"Visualizar el código del script en Bash"
cd ~/sprint2/scripts
cat -n script_grafico.sh

"Asignar permisos de ejecución al script"
chmod +x script_grafico.sh
ls -lh

"Crear carpeta y archivos de prueba"
mkdir -p ~/Documentos/prueba_sprint2
echo "Archivo de prueba número uno" > ~/Documentos/prueba_sprint2/archivo1.txt
echo "Archivo de prueba número dos" > ~/Documentos/prueba_sprint2/archivo2.txt
ls -l ~/Documentos/prueba_sprint2

"Ejecutar el script y probar la interfaz gráfica"
cd ~/sprint2/scripts
./script_grafico.sh

"Verificar el respaldo comprimido generado"
ls -lh ~/Documentos/*respaldo*.tar.gz
tar -tzf ~/Documentos/prueba_sprint2_respaldo_*.tar.gz

"Crear el lanzador .desktop para el menú/escritorio"
mkdir -p ~/.local/share/applications
mousepad ~/.local/share/applications/respaldo-grafico.desktop
```

**Evidencias:**

### Instalando y verificando herramientas
![instalando y verificando herramientas](img/Sprint2/script%20grafico/descargando_dependencias.png)

Confirma que los paquetes `zenity` para ventanas gráficas y `tar` para la compresión. están instalados y actualizados en el sistema.

### Código del script de grafica
![Código del script de consola](img/Sprint2/script%20grafico/script_img1.png)
![Código del script de consola](img/Sprint2/script%20grafico/script_img2.png)

Muestra el `script_grafico.sh`

### Permisos de ejecucion
![permisos de ejecucion](img/Sprint2/script%20grafico/permisos_del_archivo.png)

Muestra la aplicación de `chmod +x script_grafico.sh` y la comprobación con `ls -lh` de que el script cuenta con permisos de ejecución `-rwxrwxr-x`.

### Creando archivos de prueba 
![archivos de prueba](img/Sprint2/script%20grafico/preparando_carpetas_de_prueba.png)

Muestra la creación de la carpeta `~/Documentos/prueba_sprint2` junto con dos archivos de texto `archivo1.txt y archivo2.txt` para probar el respaldo.

### Seleccion de carpeta y realizando el respaldo
![seleccion de carpeta](img/Sprint2/script%20grafico/seleccionando_carpeta.png)
![respaldo completado](img/Sprint2/script%20grafico/respaldo_completado.png)

Muestra la ejecución de `./script_grafico.sh` abriendo primero el selector gráfico de `Zenity` para elegir la carpeta `prueba_sprint2` y, tras aceptar, desplegando la ventana `Respaldo completado` con la ruta del `.tar.gz` creado y el conteo de 2 archivos.

### Verificación del archivo comprimido
![archivo comprimido y contenido](img/Sprint2/script%20grafico/resultado_script.png)

Verifica desde la terminal la existencia del archivo `prueba_sprint2_respaldo_20261208_162306.tar.gz`

### Configuración del archivo lanzador .desktop
![archivo directo grafico](img/Sprint2/script%20grafico/configura_mousepad_para_icono.png)

Muestra la creación y edición de `respaldo-grafico.desktop` en `~/.local/share/applications` mediante Mousepad

### Archivo directo grafico
![archivo directo grafico](img/Sprint2/script%20grafico/acceso_directo_respaldo.png)

Evidencia el acceso directo `Respaldo gráfico` con su ícono en el escritorio y la ventana de selección de carpetas abierta directamente al ejecutarlo sin usar la terminal.

---

## 6. Script de consola {#s2-6}

**Qué hicimos:** 

<a href="https://github.com/M1GU3L10R/proyecto-so-g02/blob/main/Scripts/script_consola.sh" target="_blank" rel="noopener noreferrer" style="display: inline-block; padding: 12px 24px; background-color: #c1121f; color: #ffffff; text-decoration: none; border-radius: 6px; font-weight: bold; font-family: sans-serif;">
  ▶ Ver código del script de consola en el repositorio
</a>

**Comandos**
```bash
"Probar validación de error al ejecutar sin argumentos"
date
./scripts/backup_proyecto.sh
echo "codigo de salida: $?"

"Preparar directorio origen, ejecutar respaldo con argumento y verificar éxito"
date
sudo mkdir -p /srv/proyecto && echo "prueba" | sudo tee /srv/proyecto/prueba.txt >/dev/null
./scripts/backup_proyecto.sh /tmp/backups
echo "codigo de salida: $?"
ls -lh /tmp/backups
```

**Evidencias:**
### Validación de error y código de salida distinto de cero
![caso que falla](img/Sprint2/script%20consola/cap1.jpeg)

Muestra la ejecución de ./scripts/backup_proyecto.sh sin argumentos; el script valida la falta del parámetro, imprime un mensaje de error claro con su modo de uso y devuelve un código de salida 1.

### Ejecución exitosa de la copia de seguridad
![caso que funciona](img/Sprint2/script%20consola/cap2.jpeg)

Muestra la creación de /srv/proyecto con un archivo de prueba y la ejecución del script pasando /tmp/backups como argumento; genera la copia comprimida (.tar.gz), confirma el éxito, devuelve código de salida 0 y verifica el respaldo con ls -lh.

---

## 7. Procesos {#s2-7}

**Qué hicimos:** En Rocky Linux consultamos procesos, vimos su consumo de recursos y su jerarquía, los finalizamos, cambiamos su prioridad y leímos información desde `/proc`. También generamos procesos en los estados R, S, T y Z.

**comandos**
```bash
"consultar consumo de recursos"
date
top

pstree
pgrep bash
pgrep -a bash

kill
pkill sleep

nice
renice -n 15 -p 2350

ps -eo pid,stat,comm
python3 zombie.py &
ps -eo pid,ppid,stat,comm
```

**Evidencias:**
### Lista procesos
![evidencia lista procesos](img/Sprint2/procesos/lista-proceso.png)


Muestra la lista de los procesos dentro de la VM-consola

### Consumo de recursos
![evidencia comando top](img/Sprint2/procesos/top.png)


Muestra el consumo de recursos Permite observar en tiempo real:
- %CPU: porcentaje de CPU utilizado.
- %MEM: porcentaje de memoria utilizado.
- PID: identificador del proceso.
- PR: prioridad.
- NI: valor de prioridad Nice.


### Jerarquia
![evidencia comando pstree and pgrep](img/Sprint2/procesos/pstree&pgrep.png)


Esto permite visualizar las relaciones entre procesos padres e hijos.


### Finalizar procesos
![evidencia comando kill](img/Sprint2/procesos/pkill.png)


Muestra la finalizacion de un proceso como prueba.


### Prioridad de procesos
![evidencia comando nice and renice](img/Sprint2/procesos/nice&renice.png)

Muestra primero la prioridad que tiene un proceso al inicio y luego como se cambia la prioridad.


### Incluyendo identificador proceso padre
![evidencia comando ps -eo pid,stat,comm](img/Sprint2/procesos/ps.png)


### Zombie
![evidencia comando zombie](img/Sprint2/procesos/zombie.png)


Muestra la creación de un proceso zombie.


### Proceso zombie
![evidencia comando lista zombie](img/Sprint2/procesos/lista-procesoZombie.png)


Muestra la lista de procesos cuando ya se ha creado el proceso zombie.

---

## 8. Docker Engine {#s2-8}

**Qué hicimos:** Instalamos Docker Engine en la VM de consola, habilitamos el servicio y ejecutamos `hello-world`. Agregamos el usuario al grupo `docker`, cerramos sesión y volvimos a entrar para usar Docker sin `sudo`. Por último, consultamos dónde guarda Docker sus datos.

**Comandos:**
```bash
“Versión de Docker”
date
docker version

“Prueba de ejecución de contenedor ”
docker run hello-world


“Espacio en disco de la ruta de datos ”
df -h /var/lib/docker


“Ubicación donde Docker guarda sus datos ” 
docker info | grep "Docker Root Dir"
```

**Evidencias:**
### Versión docker
![caso que funciona](img/Sprint2/docker/docker_version.png)


Muestra la verificación de la instalación correcta de Docker Engine (versión 29.10.2), detallando tanto la información del cliente como del servidor y confirmando que el usuario faver tiene permisos para comunicarse con el servicio sin usar sudo. 


### Prueba Hello-World
![caso que funciona](img/Sprint2/docker/hello_world_docker.png)


Evidencia la descarga y ejecución exitosa del contenedor de prueba hello-world desde Docker Hub, confirmando que el demonio de Docker puede descargar imágenes, crear contenedores y mostrar su salida en la terminal.


### Análisis de disco donde se almacena docker
![caso que funciona](img/Sprint2/docker/donde_se_monto_docker.png)
Evidencia la descarga y ejecución exitosa del contenedor de prueba hello-world desde Docker Hub, confirmando que el demonio de Docker puede descargar imágenes, crear contenedores y mostrar su salida en la terminal.


### Info general sistema docker
![caso que funciona](img/Sprint2/docker/info_docker.png)


Filtra la información general del sistema Docker para identificar y confirmar la ruta exacta en el sistema de archivos donde se guardan las imágenes, contenedores y volúmenes (/var/lib/docker).

---

## 9. Código del Sprint 2 {#s2-9}

**Qué hicimos:** Guardamos el código que el docente publicó en el campus en el archivo `codigo_sprint2.txt`, en el home del usuario principal de las dos VMs, y lo mostramos con `cat` y `date`.

**Comandos (en cada VM):**
```bash
date 

echo "ND02-RKJB" > codigo_sprint2.txt
cat codigo_sprint2.txt

```

**Evidencias:**
### Códigos del sprint 2 en la vm grafica
![caso que funciona](img/Sprint2/codigo_sprint2/codigo_sprint2_grafico.png)

### Códigos del sprint 2 en la vm consola
![caso que funciona](img/Sprint2/codigo_sprint2/codigo_sprint2_consola.png)

---
