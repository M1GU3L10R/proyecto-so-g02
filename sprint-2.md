# Sprint 2 · Servicios

[Volver al inicio](./){: .volver}

## Video (máximo 4 minutos)

Video: pendiente de grabar y subir a YouTube.

<!--
Cuando tengan el video, borren la línea de arriba y descomenten este botón (cambien ID_DEL_VIDEO):

<a href="https://youtu.be/ID_DEL_VIDEO" target="_blank" rel="noopener noreferrer" style="display: inline-block; padding: 12px 24px; background-color: #c1121f; color: #ffffff; text-decoration: none; border-radius: 6px; font-weight: bold; font-family: sans-serif;">
  ▶ Ver Video Sprint 2 en YouTube
</a>
-->

## Referencia, adaptación y evidencias

1. **Referencia del docente:**

   [Consultar documento PDF del proyecto](https://campusvirtual.univalle.edu.co/moodle/pluginfile.php/5371733/mod_resource/content/1/Proyecto%20Final%20Sistemas%20Operativos%202026%20Sem_2_V11.pdf)

   [Consultar proyecto de referencia](https://joalcasta-uv.github.io/so-proyecto-final-demo/sprint-2.html)

   <mark>COMPLETAR</mark> (guías de la clase usadas: comandos de Linux y Docker)
2. **Lo que investigamos y adaptamos:** Los comandos de la VM de consola se adaptaron a Rocky Linux (familia Fedora/RHEL): gestor de paquetes `dnf`, firewall `firewalld` (`firewall-cmd`), grupo de administradores `wheel` y Docker Engine desde el repositorio de CentOS, porque Docker no lista Rocky como plataforma verificada. En Linux Mint (VM gráfica) se usaron los equivalentes de la familia Debian/Ubuntu (`apt` y grupo `sudo`). <mark>COMPLETAR</mark> (ajustar con sus palabras)
3. **Evidencias:** los ocho puntos siguientes y el código del sprint. Todas las capturas muestran el prompt y el comando `date`.

**Datos de las máquinas:**

1. `g02-consola` (Rocky Linux): usuario principal `faver`, IP de la red solo-anfitrión `192.168.56.102`.
2. `g02-grafica` (Linux Mint): usuario principal `miguel`, IP: <mark>COMPLETAR</mark>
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

**Comandos:**

```bash
date
sudo groupadd proyecto
sudo useradd -m -G proyecto miguel
sudo useradd -m -G proyecto luis
sudo usermod -aG proyecto faver
sudo passwd miguel
sudo passwd luis
sudo mkdir -p /srv/proyecto
sudo chown root:proyecto /srv/proyecto
sudo chmod 2770 /srv/proyecto
```

Verificación:

```bash
date
id miguel
id faver
id luis
getent group proyecto
ls -ld /srv/proyecto
```

Prueba de acceso permitido (miembro del grupo) y negado (usuario ajeno al grupo):

```bash
sudo -u luis touch /srv/proyecto/prueba_luis.txt
ls -l /srv/proyecto
sudo useradd -m invitado
sudo -u invitado ls /srv/proyecto
```

**Explicación:** `groupadd` crea el grupo y `useradd` los usuarios. Con `chown` el grupo `proyecto` queda como propietario del directorio y con `chmod 2770` el propietario y el grupo tienen lectura, escritura y ejecución, sin acceso para otros. El 2 activa el bit *setgid*, que hace que los archivos nuevos conserven el grupo del directorio. <mark>COMPLETAR</mark> (reescribir con sus palabras)

**Evidencias:**

![Usuarios creados y sus grupos](img/s2-01-usuarios-id.png)

![Grupo proyecto](img/s2-01-grupo-proyecto.png)

![Permisos del directorio](img/s2-01-permisos-directorio.png)

![Acceso permitido y acceso denegado](img/s2-01-pruebas-acceso.png)

---

## 2. sudo y permisos {#s2-2}

**Qué hicimos:** Probamos dos usuarios con distintos privilegios: `faver`, con permisos de administrador mediante `sudo`, y `luis`, sin esos permisos. Comprobamos que `faver` puede ejecutar comandos administrativos y que a `luis` se le niega. Además, usamos `chmod` y `chown` sobre un archivo de prueba.

**Grupo de administradores en Rocky Linux:** `wheel` (en Linux Mint es `sudo`).

**Comandos:**

```bash
date
id faver
id luis
sudo whoami
su - luis
sudo whoami
exit
```

Ejemplo de `chmod` y de `chown`:

```bash
touch archivo.txt
ls -l archivo.txt
chmod 640 archivo.txt
ls -l archivo.txt
sudo chown faver:proyecto archivo.txt
ls -l archivo.txt
```

**Explicación:** `sudo` ejecuta comandos con privilegios de administrador a los usuarios autorizados; en Rocky Linux lo son los del grupo `wheel`. `chmod` cambia los permisos de un archivo y `chown` cambia su propietario y grupo. <mark>COMPLETAR</mark> (reescribir con sus palabras)

**Evidencias:**

![Usuario con sudo](img/s2-02-sudo-permitido.png)

![Usuario sin permisos sudo](img/s2-02-sudo-denegado.png)

![Cambio de permisos y propietario](img/s2-02-chmod-chown.png)

---

## 3. Firewall {#s2-3}

**Qué hicimos:** Activamos `firewalld` en Rocky Linux con SSH permitido y lo demás negado. Levantamos un servidor de prueba en el puerto 8080 y, desde Linux Mint, comprobamos que `curl` no respondía con el puerto cerrado. Después abrimos el 8080 y repetimos la prueba, que ya respondió.

**Comandos en Rocky Linux:**

```bash
date
sudo systemctl enable --now firewalld
sudo firewall-cmd --state
sudo firewall-cmd --get-active-zones
sudo firewall-cmd --list-all
```

Si en la lista aparece un servicio distinto de `ssh` (por ejemplo `cockpit`), se quita para dejar solo SSH:

```bash
sudo firewall-cmd --permanent --remove-service=cockpit
sudo firewall-cmd --reload
```

Servidor de prueba (en una terminal que se deja abierta):

```bash
mkdir ~/web8080 && cd ~/web8080
echo "Servidor de prueba g02" > index.html
python3 -m http.server 8080
```

Desde otra terminal de Rocky, comprobar que el servidor escucha:

```bash
ss -tlnp | grep 8080
```

**Comandos en Linux Mint** (puerto cerrado, debe fallar):

```bash
date
curl -m 5 http://192.168.56.102:8080
```

**Comandos en Rocky Linux** (abrir el puerto):

```bash
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload
sudo firewall-cmd --list-all
```

**Comandos en Linux Mint** (puerto abierto, debe responder):

```bash
date
curl -m 5 http://192.168.56.102:8080
```

**Explicación:** El firewall controla qué conexiones de red pueden entrar a la máquina. Aunque el servidor estaba funcionando, no era accesible desde otra máquina mientras el firewall bloqueaba el puerto 8080; al agregar la regla `8080/tcp` la conexión pasó. <mark>COMPLETAR</mark> (reescribir con sus palabras)

**Evidencias:**

![Estado del firewall y regla SSH](img/s2-03-firewall-estado.png)

![Prueba de conexión con el puerto cerrado](img/s2-03-curl-bloqueado.png)

![Regla del puerto 8080 habilitada](img/s2-03-puerto-8080-abierto.png)

![Respuesta del servidor con curl](img/s2-03-curl-exitoso.png)

---

## 4. Llave SSH y actualización {#s2-4}

**Qué hicimos:** Desde Linux Mint generamos un par de llaves SSH, copiamos la pública a Rocky Linux y entramos sin escribir la contraseña de la cuenta. Después actualizamos el sistema de Rocky.

**Comandos en Linux Mint:**

```bash
date
ssh-keygen -t ed25519
ssh-copy-id faver@192.168.56.102
ssh faver@192.168.56.102
```

**Comandos en Rocky Linux (dentro de la sesión SSH):**

```bash
date
sudo dnf update -y
```

**Explicación:** La autenticación por llaves usa una llave pública guardada en el servidor y una privada que queda en el equipo cliente, lo que permite comprobar la identidad sin escribir la contraseña de la cuenta en cada conexión. <mark>COMPLETAR</mark> (reescribir con sus palabras)

**Evidencias:**

![Generación de las llaves SSH en Linux Mint](img/s2-04-llaves.png)

![Ingreso a Rocky Linux mediante llave SSH](img/s2-04-acceso-por-llave.png)

![Actualización del sistema completada](img/s2-04-actualizacion.png)

---

## 5. Script gráfico {#s2-5}

**Qué hicimos:** En Linux Mint escribimos un script en Bash que realiza una tarea útil con archivos y que incluye una función, un `if`, un ciclo y comentarios. Lo ejecutamos desde un lanzador `.desktop` con ícono, en el menú de aplicaciones o en el escritorio. <mark>COMPLETAR</mark> (qué hace el script)

**Código en el repositorio:** [scripts/script_grafico.sh](https://github.com/M1GU3L10R/proyecto-so-g02/blob/main/scripts/script_grafico.sh)

**Comandos:**

```bash
date
chmod +x ~/script_grafico.sh
mkdir -p ~/.local/share/applications
nano ~/.local/share/applications/miscript.desktop
```

Contenido del lanzador (`Exec` lleva la ruta completa del script):

```ini
[Desktop Entry]
Type=Application
Name=Mi script
Exec=/home/miguel/script_grafico.sh
Icon=utilities-terminal
Terminal=true
```

Para que la terminal no se cierre al terminar, el script termina con la instrucción `read`.

**Explicación:** La función agrupa instrucciones reutilizables, el `if` toma decisiones y el ciclo repite acciones. El archivo `.desktop` permite lanzar el script desde la interfaz gráfica. <mark>COMPLETAR</mark> (explicar qué hace cada parte de su script)

**Evidencias:**

![Código del script gráfico](img/s2-05-codigo.png)

![Lanzador con su ícono](img/s2-05-lanzador.png)

![Ejecución del script desde el ícono](img/s2-05-ejecucion-icono.png)

---

## 6. Script de consola {#s2-6}

**Qué hicimos:** En Rocky Linux escribimos un script en Bash que recibe un argumento, valida los datos, muestra mensajes claros y termina con un código de salida distinto de cero si falla. <mark>COMPLETAR</mark> (qué hace; sugerencia del proyecto: copia de seguridad de `/srv/proyecto`)

**Código en el repositorio:** [scripts/respaldo.sh](https://github.com/M1GU3L10R/proyecto-so-g02/blob/main/scripts/respaldo.sh)

**Comandos:**

```bash
date
chmod +x respaldo.sh
./respaldo.sh nombre_respaldo
echo $?
./respaldo.sh
echo $?
```

**Explicación:** La validación de argumentos evita ejecutar el script con datos incompletos, los mensajes informan el resultado y el código de salida indica si terminó bien (0) o con error (distinto de 0). <mark>COMPLETAR</mark> (reescribir con sus palabras)

**Evidencias:**

![Código del script de consola](img/s2-06-codigo.png)

![Ejecución exitosa](img/s2-06-exito.png)

![Ejecución fallida y código de salida](img/s2-06-fallo.png)

---

## 7. Procesos {#s2-7}

**Qué hicimos:** En Rocky Linux consultamos procesos, vimos su consumo de recursos y su jerarquía, los finalizamos, cambiamos su prioridad y leímos información desde `/proc`. También generamos procesos en los estados R, S, T y Z.

**Comandos para consultar procesos:**

```bash
date
sudo dnf install -y psmisc
ps aux | head
pstree
pgrep -a sshd
top
```

`pstree` viene en el paquete `psmisc`, que puede no estar instalado. `top` se cierra con `q`.

**Comandos para generar los estados R, S y T:**

```bash
sleep 300 &
yes > /dev/null &
sleep 400 &
ps -eo pid,stat,comm | grep -E "PID|sleep|yes"
kill -STOP PID_DEL_SEGUNDO_SLEEP
ps -eo pid,stat,comm | grep -E "PID|sleep|yes"
```

`sleep` queda en estado S, `yes` en R y el proceso detenido con `kill -STOP` en T.

**Comandos para `kill`, `nice`, `renice` y `/proc`:**

```bash
nice -n 10 sleep 500 &
renice 5 -p PID_DEL_SLEEP
kill PID_DEL_SLEEP
pkill yes
ls /proc | head
cat /proc/PID/status | head
```

**Programa para el estado Z** (`zombi.py`, tomado del documento del proyecto):

```python
import os
import time

padre = os.getpid()
hijo = os.fork()

if hijo == 0:
    os._exit(0)

print(f"Padre: {padre}       Hijo (zombi): {hijo}")
time.sleep(60)
```

```bash
python3 --version
python3 zombi.py
```

Mientras corre (60 segundos), en otra terminal:

```bash
date
ps -eo pid,ppid,stat,comm | grep -E "PID|Z"
```

**Explicación del programa, línea por línea:** <mark>COMPLETAR</mark> (en la sustentación se puede pedir explicar cada línea)

**Explicación de los estados:** `R` es en ejecución o listo para ejecutarse, `S` es en espera, `T` es detenido y `Z` es zombi: el hijo terminó, pero el padre no recogió su estado de salida. <mark>COMPLETAR</mark> (reescribir con sus palabras)

**Evidencias:**

![Consulta de procesos con ps, pstree y pgrep](img/s2-07-consulta.png)

![Monitoreo de procesos con top](img/s2-07-top.png)

![Finalización de procesos y modificación de prioridades](img/s2-07-kill-nice.png)

![Consulta de información en proc](img/s2-07-proc.png)

![Estados R, S y T](img/s2-07-estados.png)

![Proceso zombi en estado Z](img/s2-07-zombi.png)

---

## 8. Docker Engine {#s2-8}

**Qué hicimos:** Instalamos Docker Engine en la VM de consola, habilitamos el servicio y ejecutamos `hello-world`. Agregamos el usuario al grupo `docker`, cerramos sesión y volvimos a entrar para usar Docker sin `sudo`. Por último, consultamos dónde guarda Docker sus datos.

**Fuente oficial consultada:** Install Docker Engine on CentOS, [docs.docker.com/engine/install/centos](https://docs.docker.com/engine/install/centos/). Fecha de consulta: <mark>COMPLETAR</mark>. Docker no lista Rocky Linux como plataforma verificada; se usó la guía de CentOS por ser de la misma familia (RHEL). <mark>COMPLETAR</mark> (si el procedimiento funcionó sin cambios o qué se adaptó)

**Comandos de instalación** (según esa guía; verificar en la página los comandos vigentes antes de ejecutarlos):

```bash
date
sudo dnf -y install dnf-plugins-core
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker
sudo systemctl status docker
docker version
sudo docker run hello-world
```

**Comandos del grupo `docker`:**

```bash
sudo usermod -aG docker $USER
```

Después de cerrar sesión y volver a entrar:

```bash
date
id
docker ps
docker run hello-world
```

**Dónde guarda Docker sus datos:**

```bash
docker info --format '{{.DockerRootDir}}'
df -h /var/lib/docker
```

**Explicación:** Docker Engine permite crear y ejecutar contenedores, y `hello-world` comprueba que la instalación funciona. Pertenecer al grupo `docker` permite usar Docker sin `sudo`, pero equivale a ser administrador: por ejemplo, un usuario del grupo puede montar el sistema de archivos del equipo dentro de un contenedor y modificarlo. Por eso solo se asigna a usuarios de confianza y no es una medida de seguridad. <mark>COMPLETAR</mark> (reescribir con sus palabras)

**Evidencias:**

![Instalación de Docker Engine](img/s2-08-instalacion.png)

![Versión de Docker instalada](img/s2-08-version.png)

![Ejecución del contenedor hello-world](img/s2-08-hello-world.png)

![Usuario en el grupo docker](img/s2-08-grupo-docker.png)

![docker ps sin sudo](img/s2-08-docker-sin-sudo.png)

![Directorio de datos de Docker y espacio disponible](img/s2-08-root-dir.png)

---

## 9. Código del Sprint 2 {#s2-9}

**Qué hicimos:** Guardamos el código que el docente publicó en el campus en el archivo `codigo_sprint2.txt`, en el home del usuario principal de las dos VMs, y lo mostramos con `cat` y `date`.

**Comandos (en cada VM):**

```bash
echo "CODIGO_DEL_DOCENTE" > codigo_sprint2.txt
cat codigo_sprint2.txt && date
```

**Evidencias:**

![Código del Sprint 2 en g02-grafica](img/s2-09-codigo-grafica.png)

![Código del Sprint 2 en g02-consola](img/s2-09-codigo-consola.png)

---

## Errores y soluciones

**Error 1:** <mark>COMPLETAR</mark>

*Causa probable:* <mark>COMPLETAR</mark>

*Solución aplicada:* <mark>COMPLETAR</mark>

*Fuente consultada (título, enlace y fecha):* <mark>COMPLETAR</mark>

**Error 2:** <mark>COMPLETAR</mark>
