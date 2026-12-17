# IMC

Aplicación para calcular el índice de masa corporal.

---

## Requisitos Previos

* **Processing 3.5.4** (con el modo **Android Mode** instalado desde el gestor de modos).
  https://github.com/processing/processing/releases/download/processing-0270-3.5.4/processing-3.5.4-windows64.zip
* Dispositivo Android con **Opciones para desarrolladores** y **Depuración por USB** activadas.
* Conexión a internet durante la primera compilación para que Gradle descargue las dependencias necesarias.

---

## Configuración del Entorno (Solución de errores de compilación)

Las versiones de **Android Mode en Processing** utilizan una versión antigua de Gradle y compilan por defecto contra **Android 11 (SDK 30)**. Esto provoca fallos de licencias no aceptadas, búsqueda en repositorios obsoletos e incompatibilidad con versiones recientes de `androidx`.

Antes de compilar el proyecto en Windows, realiza estos **3 pasos de configuración**:

### Paso 1: Aceptar manualmente las licencias del Android SDK

Si la instalación de Processing no incluye `sdkmanager.bat` y Gradle falla indicando que faltan aceptar las licencias de `Build-Tools`:

1. Abre la carpeta del SDK de Android que utiliza Processing:
   C:\Users\<TU_USUARIO>\Documents\Processing\android\sdk
2. Crea una carpeta llamada **licenses** (si no existe).
3. Dentro de la carpeta `licenses`, crea un archivo de texto sin extensión llamado exactamente **android-sdk-license** (comprueba en Windows que no tenga la extensión `.txt` oculta).
4. Ábrelo con el Bloc de notas, pega el siguiente código hash de aceptación de Google y guarda los cambios:
   24333f8a63b6825ea9c5514f83c2829b004d1fee

### Paso 2: Configurar repositorios y versiones compatibles en Gradle

Para evitar que Gradle busque dependencias en servidores obsoletos (`repo.gradle.org`) y forzar el uso de librerías `androidx` compatibles con **SDK 30**:

1. Abre la carpeta de configuración global de Gradle ejecutando `%USERPROFILE%\.gradle` en el cuadro Ejecutar de Windows (`Win + R`).
2. Crea un archivo llamado **init.gradle** (sin extensión `.txt`).
3. Pega el siguiente contenido completo y guarda el archivo:

    allprojects {
        buildscript {
            repositories {
                google()
                mavenCentral()
            }
        }
        repositories {
            google()
            mavenCentral()
        }
        configurations.all {
            resolutionStrategy {
                force 'androidx.appcompat:appcompat:1.3.1'
                force 'androidx.appcompat:appcompat-resources:1.3.1'
                force 'androidx.core:core:1.6.0'
                force 'androidx.core:core-ktx:1.6.0'
                force 'androidx.activity:activity:1.3.1'
                force 'androidx.lifecycle:lifecycle-viewmodel:2.3.1'
                force 'androidx.lifecycle:lifecycle-viewmodel-savedstate:2.3.1'
                force 'androidx.lifecycle:lifecycle-runtime:2.3.1'
                force 'androidx.lifecycle:lifecycle-livedata-core:2.3.1'
                force 'androidx.lifecycle:lifecycle-process:2.3.1'
                force 'androidx.savedstate:savedstate:1.1.0'
                force 'androidx.annotation:annotation-experimental:1.1.0'
                force 'androidx.startup:startup-runtime:1.0.0'
                force 'androidx.emoji2:emoji2:1.0.0'
                force 'androidx.emoji2:emoji2-views-helper:1.0.0'
            }
        }
    }

### Paso 3: Autorizar la instalación por USB en el móvil Android

1. Conecta el teléfono al ordenador mediante cable USB.
2. En el móvil, entra en **Ajustes > Opciones para desarrolladores** y activa:
   * **Depuración por USB**
   * **Instalar vía USB** *(obligatorio en dispositivos Xiaomi, Redmi o POCO)*
3. Desactiva temporalmente **Verificar aplicaciones por USB** (si aparece en las opciones de desarrollador).
4. Al ejecutar el sketch por primera vez, si aparece un bloqueo de **Google Play Protect**, pulsa en **Más detalles** y selecciona **Instalar de todas formas**.

---

## Cómo ejecutar el proyecto

1. Clona o descarga este repositorio en tu equipo.
2. Abre el archivo principal `.pde` con **Processing**.
3. En el menú superior derecho de Processing, cambia el modo de **Java** a **Android**.
4. Pulsa el botón **Run** (`Ctrl + R`) para compilar e instalar la aplicación en tu dispositivo.

---

## Estructura del Proyecto

* `nombre_proyecto.pde`: Código fuente principal del sketch en Processing.
* `AndroidManifest.xml`: Configuración de permisos y propiedades de la aplicación Android (se genera automáticamente al compilar).
* `data/`: Recursos multimedia utilizados por el sketch (imágenes, fuentes, sonidos, etc.).

---

## Solución de problemas adicionales

* **La consola de Processing corta los mensajes de error:** Puedes leer el registro completo de errores abriendo la carpeta `%APPDATA%\Processing\console` en Windows y revisando el archivo `stderr` más reciente.
* **Errores tras actualizar librerías:** Si Gradle vuelve a descargar archivos dañados, elimina el contenido de `%USERPROFILE%\.gradle\caches` con Processing cerrado y vuelve a compilar.
