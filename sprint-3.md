# Sprint 3 · Cierre

[Volver al inicio](./){: .volver}

## Video (máximo 5 minutos)

<a href="https://youtu.be/n8eqc1wNbLc" target="_blank" rel="noopener noreferrer" style="display: inline-block; padding: 12px 24px; background-color: #c1121f; color: #ffffff; text-decoration: none; border-radius: 6px; font-weight: bold; font-family: sans-serif;">
  ▶ Ver Video Sprint 3 en YouTube
</a>


## Referencia, adaptación y evidencias

1. **Referencia del docente:**

   [Consultar documento PDF](https://campusvirtual.univalle.edu.co/moodle/pluginfile.php/5371733/mod_resource/content/1/Proyecto%20Final%20Sistemas%20Operativos%202026%20Sem_2_V11.pdf)

   [Consultar proyecto de referencia](https://joalcasta-uv.github.io/so-proyecto-final-demo/sprint-3.html)

2. **Lo que investigamos y adaptamos:** El ejemplo pedagógico utiliza Alpine Linux (`apk`, `adduser -D` y shell `sh`), mientras que para el Grupo 02 adaptamos el `Dockerfile` a la distribución oficial asignada **Debian 13 Trixie** (`debian:trixie-slim`), usando `apt-get` con `DEBIAN_FRONTEND=noninteractive`, creando el usuario sin privilegios mediante `useradd -m -s /bin/bash estudiante` y ejecutando las sesiones interactivas con `bash`. Asimismo, en `g02-consola` (Rocky Linux) ajustamos la memoria de arranque de Minikube (`--memory=1600mb`) y utilizamos `minikube kubectl --` para gestionar el clúster local con los recursos disponibles de la máquina virtual.

3. **Evidencias:** los cuatro puntos del sprint (Dockerfile, contenedor, Docker Hub y Kubernetes/Minikube) junto con el código del sprint y el video de sustentación. Todas las capturas de terminal muestran el *prompt* (`faver@g02-consola`) y la salida del comando `date`.

**Datos del entorno y despliegue:**

1. `g02-consola` (Rocky Linux): usuario principal `faver`, directorio de trabajo `~/proyecto-docker`.
2. Imagen base y etiqueta local: `debian:trixie-slim` -> `g02-debian:latest`.
3. Repositorio público en Docker Hub: `https://hub.docker.com/r/faveribarguen/g02-debian`.
4. Despliegue en Kubernetes (Minikube): `g02-deployment` (escalado de 2 a 4 réplicas).

---

## Puntos del sprint

## 1. Dockerfile {#s3-1}

**Qué hicimos:** Partimos de la imagen base oficial asignada al Grupo 02 (`debian:trixie-slim`). Mediante `apt-get` instalamos `git`, `curl`, `nano` y `gcc`, limpiamos la caché del gestor de paquetes y creamos el usuario sin privilegios `estudiante` estableciendo `/home/estudiante` como directorio de trabajo.

**Comandos**
```bash
"Construye la imagen local etiquetada como g02-debian"
docker build -t g02-debian .

"Lista las imágenes locales para verificar su creación y tamaño"
docker images g02-debian
```

**Evidencias:**
### Dockerfile en el repositorio

![Dockerfile en el repositorio](img/Sprint3/dockerfile/Captura_01_Dockerfile_repositorio.jpeg)

Muestra la fecha con el comando `date`, la ruta del proyecto y el contenido del archivo `Dockerfile` configurado para el Grupo 02.

### Construcción de la imagen

![Construcción de la imagen](img/Sprint3/dockerfile/Captura_02_docker_build_y_images.jpeg)

Muestra la construcción finalizada de la imagen y la salida de `docker images` confirmando la creación de `g02-debian:latest`.

---

## 2. Contenedor {#s3-2}

**Qué hicimos:** Ejecutamos un contenedor interactivo en segundo plano llamado `g02` a partir de la imagen `g02-debian` y comprobamos su ciclo de vida e inspección con los comandos `run`, `ps`, `exec`, `logs`, `inspect`, `stop` y `rm`.

**Comandos**
```bash
"Crea y arranca el contenedor g02 con una terminal en segundo plano"
docker run -idt --name g02 g02-debian

"Lista todos los contenedores, activos y detenidos"
docker ps -a

"Abre una sesión interactiva bash dentro del contenedor en ejecución"
docker exec -it g02 bash

"Muestra lo que el contenedor escribió en su salida estándar"
docker logs g02

"Muestra la configuración completa del contenedor (red, usuario, rutas)"
docker inspect g02

"Detiene el contenedor g02"
docker stop g02

"Elimina el contenedor detenido"
docker rm g02
```

**Evidencias:**
### Creación, listado y ejecución interna (`run`, `ps`, `exec`)

![run ps exec](img/Sprint3/contenedor/Captura_03_docker_run_ps_exec.jpeg)

Muestra el arranque del contenedor `g02`, su estado activo en `docker ps -a` y el ingreso a su terminal `bash` como el usuario `estudiante`.

### Registros e inspección (`logs`, `inspect`)

![logs e inspect](img/Sprint3/contenedor/Captura_04_docker_logs_y_inspect.jpeg)

Muestra la consulta de salida con `docker logs g02` y los parámetros de configuración interna con `docker inspect g02`.

### Detención y eliminación (`stop`, `rm`)

![stop y rm](img/Sprint3/contenedor/Captura_05_docker_stop_y_rm.jpeg)

Muestra la detención del contenedor con `docker stop g02`, su eliminación con `docker rm g02` y la verificación en `docker ps -a`.

---

## 3. Docker Hub {#s3-3}

**Qué hicimos:** Iniciamos sesión en Docker Hub, etiquetamos la imagen como `faveribarguen/g02-debian:1.0` y la publicamos en un repositorio público con su `README` documentado. Luego borramos la copia local y la descargamos nuevamente desde el registro remoto.

**Comandos**
```bash
"Inicia sesión en Docker Hub"
docker login

"Etiqueta la imagen con el formato usuario/nombre:versión"
docker tag g02-debian faveribarguen/g02-debian:1.0

"Publica la imagen en Docker Hub"
docker push faveribarguen/g02-debian:1.0

"Elimina la copia local de la imagen"
docker rmi faveribarguen/g02-debian:1.0

"Descarga nuevamente la imagen desde Docker Hub"
docker pull faveribarguen/g02-debian:1.0
```

**Evidencias:**
### Publicación de la imagen (`push`)

![Docker push](img/Sprint3/dockerhub/Captura_06_docker_push.jpeg)

Muestra el inicio de sesión exitoso y la subida completa de todas las capas hacia `faveribarguen/g02-debian:1.0`.

### Página pública en Docker Hub

![Página pública Docker Hub](img/Sprint3/dockerhub/Captura_07_dockerhub_pagina_publica.jpeg)

Muestra el repositorio público en Docker Hub con la URL visible y la etiqueta `1.0` publicada.

### Descarga desde Docker Hub (`pull`)

![Docker pull](img/Sprint3/dockerhub/Captura_08_docker_pull.jpeg)

Muestra la descarga limpia de `faveribarguen/g02-debian:1.0` desde Docker Hub y su verificación con `docker images`.

### README de la imagen

![README Docker Hub](img/Sprint3/dockerhub/Captura_09_dockerhub_readme.jpeg)

Muestra el `README` indicando el nombre del grupo (Grupo 02), la distribución base (`debian:trixie-slim`), las herramientas instaladas y el comando `docker run` para usarla.

---

## 4. Kubernetes

**Qué hicimos:** En la máquina virtual de consola (`g02-consola`), iniciamos un clúster local de Kubernetes usando Minikube con el driver de Docker. Desplegamos nuestra imagen personalizada (`faveribarguen/g02-debian:1.0`) mediante un manifiesto `deployment.yaml` con 2 réplicas iniciales manteniendo los contenedores activos con `sleep infinity`. Luego verificamos el entorno interno ejecutando comandos dentro de uno de los pods, escalamos el despliegue a 4 réplicas y comprobamos la autorrecuperación del clúster al eliminar manualmente un pod.

- **Enlace al YAML:** [deployment-g04.yaml](https://github.com/orejuela-ex/Proyecto-SO-g04/blob/main/deployment-g04.yaml)

**Comandos**
```bash
"Inicia el clúster local con el driver de Docker (sin sudo)"
minikube start --driver=docker

"Verifica que el nodo del clúster esté activo"
minikube kubectl -- get nodes

"Aplica el manifiesto para crear el Deployment"
minikube kubectl -- apply -f deployment.yaml

"Lista los pods desplegados con información extendida"
minikube kubectl -- get pods -o wide

"Ingresa a la terminal interactiva de un pod y valida las herramientas instaladas"
minikube kubectl -- exec -it g02-deployment-5df957d546-pw8x8 -- sh
git --version
whoami
exit

"Escala el número de réplicas del Deployment a 4"
minikube kubectl -- scale deployment g02-deployment --replicas=4

"Elimina un pod para probar la autorrecuperación y verifica el estado"
minikube kubectl -- delete pod g02-deployment-5df957d546-9sddn
minikube kubectl -- get pods
```

**Evidencias:**

### Estado del nodo en Minikube

![Nodo Ready](img/Sprint3/kubernetes/Captura_10_kubectl_get_nodes.png)

Muestra la ejecución de `minikube kubectl -- get nodes`, confirmando que el nodo `minikube` con rol `control-plane` se encuentra en estado `Ready`.

### Despliegue inicial con 2 réplicas

![Nodo Ready](img/Sprint3/kubernetes/Captura_10_kubectl_get_nodes.png)

Muestra la creación del Deployment con apply -f deployment.yaml, el listado inicial de las 2 réplicas con get pods -o wide y el ingreso interactivo al pod g02-deployment-5df957d546-pw8x8 mediante exec -it, comprobando la versión de Git (git version 2.47.3) y la ejecución con el usuario estudiante.


### Verificación dentro del contenedor

![Pods iniciales](img/Sprint3/kubernetes/Captura_11_deployment_exec_pod.png)

Muestra el escalado del despliegue g02-deployment a 4 réplicas mediante scale deployment --replicas=4 y el comando get pods confirmando los 4 pods activos en estado Running (1/1).


### Escalado a 4 réplicas y autorrecuperación

![Comandos dentro del pod](img/Sprint3/kubernetes/Captura_12_kubectl_scale_replicas.png)

![Escalado a 4 réplicas](img/Sprint3/kubernetes/Captura_13_kubectl_delete_pod_recreacion.png)

Muestra los 4 pods en ejecución antes y después de eliminar manualmente el pod g02-deployment-5df957d546-9sddn, evidenciando que el ReplicaSet del Deployment recrea automáticamente un nuevo pod (g02-deployment-5df957d546-n8nlq) para mantener las 4 réplicas deseadas.


## 5. Código del Sprint 3

**Qué hicimos:** Guardamos el código que el docente publicó en el campus en el archivo `codigo_sprint3.txt`, en el home del usuario principal de las dos VMs, y lo mostramos con `cat` y `date`.

**Comandos (en cada VM):**
```bash
date 

echo "ND02-BXTF" > codigo_sprint3.txt
cat codigo_sprint3.txt

```

**Evidencias:**
### Códigos del sprint 3 en la vm grafica
![caso que funciona](img/Sprint3/codigo_sprint/codigo_sprint3_grafico.png)

### Códigos del sprint 3 en la vm consola
![caso que funciona](img/Sprint3/codigo_sprint/codigo_sprint3_consola.jpeg)

