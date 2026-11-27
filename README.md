# Observatori

Archived source and release material for Observatori, an interactive multimedia installation built around a Shiva 3D multitouch “Mesa” application with marker-based games and video playback, plus Adobe Flash/AIR companion experiences (`ObservatoriFer`, `Deshielo`, `Huella`, `Mediateca`, `ajuste_pantallas`). Visual Studio C++ helpers such as `SensorMio`, documentation, configuration files and retained third-party sources are included for historical and educational context.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of the project may have been edited or removed. Private paths, signing values and other sensitive metadata were replaced with `XXX-XXX-XXX`; build artefacts were excluded.

## Requirements / How to run

- Original environment: Windows, Shiva 3D / S3DClient for `.stk` scenes, Visual Studio C++ for native helpers (ARToolKit, FLTK, GLT, clsocket), and Adobe Flash / Flash Builder / AIR 2.6 for ActionScript 3 `.as`, `.fla` and AIR applications.
- No automated build script is provided. Open the source projects with their original toolchains if you want to rebuild them. Prebuilt material is under `FINAL/release/`, notably `FINAL/release/mesa/Mesa/` and `FINAL/release/mesa/VideoPlayer/`.
- AIR signing data was anonymized. Rebuild and sign any AIR package with your own certificate before running it.
- `pantallas.xml` files contain local display configuration; adjust them to your own screen setup.

## Third-party material

Third-party code and documentation retained for context include MPlayer, ARToolKit, FLTK, clsocket, GLT, GreenSock and the Adobe AIR runtime. Their original notices are preserved where present.

## Excluded material

Clearly intermediate Visual Studio build folders, IDE state and files larger than 100 MB are ignored or moved to Releases as described below. No copy of another cubensis project is published here; legitimate third-party `refs/` / `ref/` content was kept.

## Disclaimer

The software and assets are provided “as is”, without warranty of any kind. No liability is accepted for errors, losses or damages resulting from their use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

> **Large files / multimedia assets**: files larger than 100 MB are not stored in this repository due to size. Download `observatori-assets-01.zip` through `observatori-assets-11.zip` from the **Releases** tab and extract all volumes into the project root, preserving the folder structure.

---

# Observatori

Material de archivo y versiones de entrega de Observatori, una instalación multimedia interactiva construida alrededor de una aplicación Shiva 3D multitáctil (“Mesa”) con juegos basados en marcadores y reproducción de vídeo, además de experiencias complementarias en Adobe Flash/AIR (`ObservatoriFer`, `Deshielo`, `Huella`, `Mediateca`, `ajuste_pantallas`). Se incluyen utilidades C++ de Visual Studio como `SensorMio`, documentación, archivos de configuración y fuentes de terceros conservadas como contexto histórico y educativo.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas. Las rutas privadas, los valores de firma y otros metadatos sensibles se sustituyeron por `XXX-XXX-XXX`; los artefactos de compilación se excluyeron.

## Requisitos / Cómo ejecutar

- Entorno original: Windows, Shiva 3D / S3DClient para escenas `.stk`, Visual Studio C++ para utilidades nativas (ARToolKit, FLTK, GLT, clsocket) y Adobe Flash / Flash Builder / AIR 2.6 para aplicaciones ActionScript 3 (`.as`, `.fla`, AIR).
- No se proporciona un script de compilación automático. Abre los proyectos fuente con sus herramientas originales si deseas reconstruirlos. El material precompilado está en `FINAL/release/`, especialmente `FINAL/release/mesa/Mesa/` y `FINAL/release/mesa/VideoPlayer/`.
- Los datos de firma AIR se anonimizaron. Reconstruye y firma cualquier paquete AIR con tu propio certificado antes de ejecutarlo.
- Los archivos `pantallas.xml` contienen configuración local de pantallas; ajústalos a tu propia configuración.

## Material de terceros

El código y la documentación de terceros conservados como contexto incluyen MPlayer, ARToolKit, FLTK, clsocket, GLT, GreenSock y el entorno de ejecución de Adobe AIR. Sus avisos originales se mantuvieron cuando estaban presentes.

## Material excluido

Las carpetas intermedias de compilación de Visual Studio, el estado del IDE y los archivos de más de 100 MB se ignoraron o se movieron a Releases, según se indica más abajo. No se publica ninguna copia de otro proyecto de cubensis; el contenido legítimo de `refs/` / `ref/` de terceros se conservó.

## Aviso

El software y los recursos se proporcionan «tal cual», sin ningún tipo de garantía. No se asume responsabilidad por errores, pérdidas o daños derivados de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

> **Archivos grandes / recursos multimedia**: los archivos de más de 100 MB no se incluyen en este repositorio por su tamaño. Descarga `observatori-assets-01.zip` hasta `observatori-assets-11.zip` desde la pestaña **Releases** y extrae todos los volúmenes en la raíz del proyecto, manteniendo la estructura de carpetas.
