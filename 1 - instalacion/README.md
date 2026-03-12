# curso-Docker-de-principiante-a-experto
Curso 'Docker, de principiante a experto' de Udemy https://www.udemy.com/course/docker-de-principiante-a-experto

- - -

## Introducción

![Arquitectura de Docker](./img/arquitecturaDocker.png)

### Imagenes

Las imágenes de Docker es un 'paquete' que contiene todo lo necesario para que funcione una aplicación.
Las capas que dispone son:

- **Capa 1 - `FROM`**: Un mini sistema operativo (Debian, Ubuntu...)
- **Capa 2 - `RUN`**: Qué vamos a usar del sistema operativo (Apache, etc...) usando comandos de máquina reales
- **Capa 3 - `CMD`**: Linea que ejecutamos. Esto es lo que va a levantar el servicio

![Capas](./img/capasImagenes.jpg)

Estas capas son de solo lectura (Read Only - RO), y se definen en el archivo DOCKERFILE. 
Un DOCKERFILE es un archivo de texto plano que define las distintas capas del contenedor

```dockerfile
FROM centos:7						Instala centos7
RUN  yum -y install httpd			Instala apache
CMD	["apachedtl","-DFOREGROUND"]	Arranca apache en primer plano
```

Es muy importante que el servicio que arranque se quede en primer plano.

### Contenedores

Un contenedor es una capa adicional que trae una ejecución en tiempo real de las capas de la imagen

![Capas](./img/contenedorSample.jpg)

Mientras el CMD funcione, el contenedor va a funcionar. 
La diferencia es que esta nueva capa SÍ es de escritura (RW).
No obstante todos los cambios que vamos a hacer sobre la capa 4 son volátiles, por lo que las configuraciones
deberán realizarse en las imagenes (capas 1,2,3)

Un contenedor dispone: 
- De las capas inferiores de las **imagenes**
- **Volúmenes** que permiten establecer persistencia y guardar datos
- **Redes** para lograr comunicar contenedores entre sí

![Capas](./img/contenedorSample1.jpg)

## Instalacion

Instalar Docker: `Config file `/lib/systemd/system/docker.service`


<p>

```bash
# Instalar Docker

Config file /lib/systemd/system/docker.service

# CentOS
---------

    # Utilidades
    sudo yum install -y yum-utils device-mapper-persistent-data lvm2

    # Agregar el repo de docker
    sudo yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo

    # Instalar docker
    sudo yum install docker-ce -y
    # Iniciar el servicio

    sudo systemctl start docker
    # Iniciarlo con el sistema

    sudo systemctl enable docker
    # Agregar usuario al grupo docker 

    whoami # Saber el nombre de tu usuario
    sudo usermod -aG docker nombre_de_salida_en_whoami

    # Salir de la sesión
    exit

    # Iniciar de nuevo con el usuario y probar 
    docker run hello-world

# Fedora 
---------

# La instalación es igual que en CentOS, solo deben modificar la url del repo, porque los pasos son idénticos

    # Utilidades
    sudo yum install -y yum-utils device-mapper-persistent-data lvm2

    # Agregar el repo de docker
    sudo yum-config-manager --add-repo https://download.docker.com/linux/fedora/docker-ce.repo

    # Instalar docker
    sudo yum install docker-ce -y

    # Iniciarlo con el sistema
    sudo systemctl enable docker

    # Agregar usuario al grupo docker 
    whoami # Saber el nombre de tu usuario
    sudo usermod -aG docker nombre_de_salida_en_whoami

    # Salir de la sesión
    exit

    # Iniciar de nuevo con el usuario y probar 
    docker run hello-world

# Ubuntu
---------

    # Actualiza los repos
    sudo apt-get update

    # Instala utilidades
    sudo apt-get install apt-transport-https ca-certificates curl software-properties-common -y

    # Agregar el gpg 
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -

    # Agregar el repo
    sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable"

    # Actualizar de nuevo
    sudo apt-get update

    # Instalar docker
    sudo apt-get install docker-ce

    # Iniciarlo con el sistema
    sudo systemctl enable docker

    # Agregar usuario al grupo docker 
    whoami # Saber el nombre de tu usuario
    sudo usermod -aG docker nombre_de_salida_en_whoami

    # Salir de la sesión
    exit

    # Iniciar de nuevo con el usuario y probar 
    docker run hello-world


# Debian
---------

    # Actualiza los repos
    sudo apt-get update

    # Instala utilidades
    sudo apt-get install apt-transport-https ca-certificates curl gnupg2 software-properties-common -y

    # Agregar el gpg 
    curl -fsSL https://download.docker.com/linux/debian/gpg | sudo apt-key add -

    # Agregar el repo
    sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/debian $(lsb_release -cs) stable"

    # Actualizar de nuevo
    sudo apt-get update

    # Instalar docker
    sudo apt-get install docker-ce

    # Iniciarlo con el sistema
    sudo systemctl enable docker

    # Agregar usuario al grupo docker 
    whoami 
    
    # Saber el nombre de tu usuario
    sudo usermod -aG docker nombre_de_salida_en_whoami

    # Salir de la sesión
    exit

    # Iniciar de nuevo con el usuario y probar 
    docker run hello-world

```

</p>

## Comandos básicos de docker

<p>

```bash
Options:
      --config string      Location of client config files (default "/home/dreamgenics/.docker")
  -c, --context string     Name of the context to use to connect to the daemon (overrides DOCKER_HOST env var and default
                           context set with "docker context use")
  -D, --debug              Enable debug mode
  -H, --host list          Daemon socket(s) to connect to
  -l, --log-level string   Set the logging level ("debug"|"info"|"warn"|"error"|"fatal") (default "info")
      --tls                Use TLS; implied by --tlsverify
      --tlscacert string   Trust certs signed only by this CA (default "/home/dreamgenics/.docker/ca.pem")
      --tlscert string     Path to TLS certificate file (default "/home/dreamgenics/.docker/cert.pem")
      --tlskey string      Path to TLS key file (default "/home/dreamgenics/.docker/key.pem")
      --tlsverify          Use TLS and verify the remote
  -v, --version            Print version information and quit

Management Commands:
  builder     Manage builds
  config      Manage Docker configs
  container   Manage containers
  context     Manage contexts
  engine      Manage the docker engine
  image       Manage images
  network     Manage networks
  node        Manage Swarm nodes
  plugin      Manage plugins
  secret      Manage Docker secrets
  service     Manage services
  stack       Manage Docker stacks
  swarm       Manage Swarm
  system      Manage Docker
  trust       Manage trust on Docker images
  volume      Manage volumes

Commands:
  attach      Attach local standard input, output, and error streams to a running container
  build       Build an image from a Dockerfile
  commit      Create a new image from a container's changes
  cp          Copy files/folders between a container and the local filesystem
  create      Create a new container
  diff        Inspect changes to files or directories on a container's filesystem
  events      Get real time events from the server
  exec        Run a command in a running container
  export      Export a container's filesystem as a tar archive
  history     Show the history of an image
  images      List images
  import      Import the contents from a tarball to create a filesystem image
  info        Display system-wide information
  inspect     Return low-level information on Docker objects
  kill        Kill one or more running containers
  load        Load an image from a tar archive or STDIN
  login       Log in to a Docker registry
  logout      Log out from a Docker registry
  logs        Fetch the logs of a container
  pause       Pause all processes within one or more containers
  port        List port mappings or a specific mapping for the container
  ps          List containers
  pull        Pull an image or a repository from a registry
  push        Push an image or a repository to a registry
  rename      Rename a container
  restart     Restart one or more containers
  rm          Remove one or more containers
  rmi         Remove one or more images
  run         Run a command in a new container
  save        Save one or more images to a tar archive (streamed to STDOUT by default)
  search      Search the Docker Hub for images
  start       Start one or more stopped containers
  stats       Display a live stream of container(s) resource usage statistics
  stop        Stop one or more running containers
  tag         Create a tag TARGET_IMAGE that refers to SOURCE_IMAGE
  top         Display the running processes of a container
  unpause     Unpause all processes within one or more containers
  update      Update configuration of one or more containers
  version     Show the Docker version information
  wait        Block until one or more containers stop, then print their exit codes
```

</p>