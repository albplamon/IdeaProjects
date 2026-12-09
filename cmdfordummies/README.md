# CMD for Dummies

**Aprende a utilizar la línea de comandos de Windows de forma sencilla, práctica y segura.**

CMD for Dummies es un proyecto educativo desarrollado como parte del Proyecto Intermodular de **2.º de Desarrollo de Aplicaciones Multiplataforma (DAM)**. Su objetivo es facilitar el aprendizaje de los comandos básicos de la consola de Windows mediante una aplicación interactiva, visual y adaptada a usuarios principiantes.

La aplicación contará con una terminal simulada, una biblioteca de comandos, tutoriales interactivos y una mascota virtual que acompañará al usuario durante sus primeros pasos.

---

## Objetivos del proyecto

- Facilitar el aprendizaje de los comandos básicos de CMD.
- Ofrecer un entorno sencillo e intuitivo para practicar.
- Explicar el funcionamiento de los comandos mediante ejemplos.
- Guiar a los usuarios principiantes mediante tutoriales interactivos.
- Proporcionar una experiencia de aprendizaje progresiva y segura.

## Funcionalidades previstas

### Terminal simulada

Un entorno que imita el funcionamiento de la consola de Windows y permite practicar comandos sin modificar el sistema operativo real.

### Biblioteca de comandos

Un catálogo organizado por categorías que incluye explicaciones, sintaxis y ejemplos de uso.

### Modo principiante

Un modo guiado que incorpora explicaciones, pistas y una mascota virtual para ayudar al usuario.

### Modo avanzado

Un entorno de práctica sin asistencia constante, pensado para usuarios que ya conocen los fundamentos.

### Tutoriales interactivos

Pequeñas actividades guiadas para aprender a utilizar los comandos mediante ejercicios prácticos.

## Tecnologías

| Tecnología | Utilización |
|---|---|
| Flutter | Desarrollo de la interfaz de usuario. |
| Dart | Lenguaje de programación principal. |
| Visual Studio Code | Entorno de desarrollo. |
| Git y GitHub | Control de versiones y seguimiento del proyecto. |
| Figma | Diseño y prototipado de la interfaz. |

## Arquitectura prevista

El proyecto se organizará en diferentes componentes para separar la interfaz, la lógica de la terminal y la gestión de los tutoriales.

- **Interfaz:** pantallas y componentes visuales desarrollados con Flutter.
- **Motor de terminal:** interpretación y ejecución simulada de comandos.
- **Parser:** análisis de los comandos introducidos por el usuario.
- **Validador:** comprobación de comandos y argumentos.
- **Sistema de archivos virtual:** gestión de archivos y directorios ficticios.
- **Tutoriales:** control de las actividades interactivas.
- **Mascota virtual:** asistencia y orientación durante el aprendizaje.

> **Seguridad:** CMD for Dummies no ejecutará comandos reales de Windows. Todas las operaciones se realizarán dentro de un sistema de archivos virtual controlado por la aplicación.

## Estado del proyecto

El desarrollo se divide en diferentes hitos:

- [x] **Hito 1 – Análisis y contexto:** definición del problema, público objetivo, objetivos y alcance inicial.
- [ ] **Hito 2 – Análisis y diseño:** requisitos, casos de uso, arquitectura, modelo de datos, prototipo y planificación.
- [ ] **Hito 3 – Implementación:** desarrollo de la aplicación y sus funcionalidades.
- [ ] **Hito 4 – Pruebas y documentación:** validación, corrección de errores y documentación final.

*El proyecto se encuentra actualmente en la fase de análisis y diseño. Las funcionalidades descritas son objetivos de desarrollo, no características ya implementadas.*

## Autor

**Alberto Planelles Monllor**

Ciclo Formativo de Grado Superior en Desarrollo de Aplicaciones Multiplataforma (DAM).

Curso académico 2026/2027.

---

*CMD for Dummies – Aprender comandos nunca había sido tan sencillo.*