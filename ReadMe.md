# SuperNotes

SuperNotes es una aplicación desarrollada con **SwiftUI** como proyecto de aprendizaje para explorar la creación de interfaces modernas, el manejo de estado y la organización de una aplicación siguiendo una estructura modular.

El proyecto implementa un flujo de autenticación, creación de notas y diferentes componentes reutilizables, además de varios ejemplos para experimentar con controles y animaciones de SwiftUI.

## Características

- Flujo de creación de cuenta.
- Pantallas de autenticación.
- Creación de notas.
- Componentes reutilizables.
- Navegación entre vistas.
- Modelos para representar usuarios y notas.
- Prácticas de controles y animaciones de SwiftUI.

## Tecnologías

- Swift
- SwiftUI
- Firebase (configuración mediante `GoogleService-Info.plist`)
- Swift Package Manager

## Estructura del proyecto

```
SuperNotes
├── AppInfo                # Configuración global de la aplicación
├── CreateAcountView       # Flujo de registro de usuarios
├── Extras                 # Ejemplos y prácticas de SwiftUI
├── Models                 # Modelos de datos
├── NCreateNote            # Creación y edición de notas
├── Views                  # Vistas principales de la aplicación
├── Assets.xcassets        # Recursos gráficos
└── SuperNotesApp.swift    # Punto de entrada de la aplicación
```

## Conceptos practicados

- Arquitectura modular.
- Manejo de estado con SwiftUI.
- Binding y comunicación entre vistas.
- Navegación.
- Componentes reutilizables.
- Formularios.
- Validación de datos.
- TextField y TextEditor.
- Animaciones.
- Gestos.
- Alertas.
- Pickers.
- Organización de un proyecto SwiftUI.

## Capturas

Las imágenes del proyecto se encuentran en la carpeta:

```
imagenes/
```

Puedes agregarlas aquí utilizando Markdown:

```md
![Pantalla principal](imagenes/IMG_0184.png)

![Creación de cuenta](imagenes/IMG_0185.png)
```

## Cómo ejecutar el proyecto

1. Clona el repositorio.
2. Abre `SuperNotes.xcodeproj` en Xcode.
3. Espera a que Xcode resuelva las dependencias de Swift Package Manager.
4. Configura Firebase si deseas utilizar los servicios asociados.
5. Ejecuta el proyecto en un simulador o dispositivo físico.

## Estado del proyecto

🚧 Proyecto de aprendizaje en desarrollo. El objetivo es explorar SwiftUI, mejorar la organización del código y experimentar con nuevas funcionalidades antes de convertirlo en una aplicación más completa.