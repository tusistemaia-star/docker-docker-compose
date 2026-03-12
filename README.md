# Docker & Docker Compose Installer para Ubuntu 24.04

Este repositorio contiene un script de automatización (`install_docker.sh`) diseñado para instalar de forma rápida, segura y oficial **Docker Engine** y el plugin de **Docker Compose** en servidores con Ubuntu 24.04.

El script realiza los siguientes pasos:
1. Actualiza la lista de paquetes del sistema.
2. Instala los prerrequisitos necesarios (ca-certificates, curl, gnupg).
3. Añade la llave GPG oficial y el repositorio de Docker.
4. Instala la última versión estable de Docker y Docker Compose.
5. Habilita y arranca el servicio de Docker.

## 🚀 Instrucciones de Instalación

Sigue estos simples pasos en la terminal de tu servidor Ubuntu para ejecutar el script:

### 1. Clonar este repositorio (Opcional)
Si tienes `git` instalado, puedes clonar el repositorio completo:
```bash
git clone https://github.com/tusistemaia-star/docker-docker-compose.git
cd docker-docker-compose
```

### 2. Descargar el script directamente (Recomendado)
Si no quieres descargar todo el repositorio, puedes bajar únicamente el script ejecutable:
```bash
curl -O https://raw.githubusercontent.com/tusistemaia-star/docker-docker-compose/main/install_docker.sh
```

### 3. Dar permisos de ejecución
Antes de ejecutar el script, debes otorgarle permisos de ejecución:
```bash
chmod +x install_docker.sh
```

### 4. Ejecutar el script
El script requiere permisos de superusuario (root) para poder instalar los paquetes en el sistema. Ejecútalo usando `sudo`:
```bash
sudo ./install_docker.sh
```

¡Listo! Al finalizar, el script te confirmará la versión instalada de Docker y Docker Compose.

---
**Nota:** Si deseas utilizar los comandos de Docker sin tener que anteponer `sudo` cada vez, el script te mostrará al final las instrucciones para agregar tu usuario al grupo `docker`.
