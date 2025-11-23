# Albuaves 🦅

Albuaves es un pequeño proyecto que busca simular una **Solución Software basada en la arquitectura Cliente-Servidor**. Utiliza una base de datos `SQLite` para la persistencia, una API REST en PHP para servir los datos, y un cliente en Java para consumirlos.

## 📂 Estructura del Proyecto

* **`db/`**: Base de datos SQLite (`albuaves.db`).
* **`php/`**: Código fuente del servidor API Rest (PHP).
* **`imgs/`**: Imágenes de las aves.
* **`java/`**: Cliente Java.
* **`libs/`**: Librerías necesarias (driver JSON).
* **`run-api-server.sh`**: Script de arranque del servidor.

## ⚙️ Software Requerido

* sqlitebrowser (Opcional, para editar la BD)
* php-sqlite3 (Obligatorio, para que PHP pueda acceder a la BD)

### Comandos para la instalación en máquinas de desarrollo
```bash
sudo apt update
sudo apt install sqlitebrowser php-sqlite3
```

## 🚀 Puesta en marcha del Servidor

El script `run-api-server.sh` inicia el servidor web con la configuración necesaria para ser accesible externamente (IP `0.0.0.0`) y para cargar las imágenes correctamente (`-t .`).

### 1. Iniciar el servidor

Ejecuta el siguiente comando desde la carpeta raíz del proyecto:
```bash
./run-api-server.sh
```

El servidor quedará activo en el puerto 9191. No cierres la terminal mientras el servidor esté en funcionamiento.

### 2. Acceso desde otros equipos (Web)

Para que tus compañeros puedan acceder, necesitan tu dirección IP local.

* Abre una nueva terminal y averigua tu IP con: `hostname -I`
* La URL de acceso será:
```
http://<TU_IP>:9191/php/api.php
```

⚠️ **IMPORTANTE - Red Virtual (VirtualBox)**: Si tu IP es `10.0.2.15` (modo NAT), el acceso fallará. Debes cambiar la configuración de red de la máquina virtual a "Adaptador Puente" (Bridged Adapter) y reiniciar para obtener una IP accesible en la red de clase (ej. `192.168.x.x`).

## ☕ Cliente Java (Consola)

El cliente Java accede a la base de datos para realizar búsquedas.

### Compilación y Ejecución

Para compilar y ejecutar el cliente Java (usando la librería en `libs/`), utiliza el script facilitado:
```bash
./BuscadorAvesCompiler.sh
```

## 🔗 URLs de interés

* **JSON.org**: [https://www.json.org/](https://www.json.org/)
* **Página de GitHub de la librería JSON para Java**: [https://github.com/stleary/JSON-java](https://github.com/stleary/JSON-java)
