# 📱 App de Gestión Estudiantil – ECCI

Esta aplicación móvil fue desarrollada en Flutter (Dart) y diseñada con base en prototipos creados en Figma. Su objetivo es centralizar diferentes herramientas y módulos útiles para los estudiantes, ofreciendo una experiencia moderna, intuitiva y responsiva.


## 📌 Requisitos del Sistema
Software necesario

Flutter 3.x o superior

Dart 3.x

Android Studio o VS Code con extensiones de Flutter

Git instalado

SDK de Android configurado

Java JDK (incluido con Android Studio)

Plataformas soportadas

✅ Android

✅ iOS

⚠️ Web (compilación disponible, pero ajustada para móvil)

⚠️ Desktop (Windows, Linux, macOS – no optimizada)


## 📥 Instalación del Proyecto

Clona el repositorio:

git clone https://github.com/lauravaguevarabo-dotcom/mi_app.git


Entra a la carpeta:

cd mi_app


Instala las dependencias:

flutter pub get


Ejecuta la app:

flutter run


## 🚀 Build para Producción
Android (APK o AppBundle)

Para generar un APK:

flutter build apk --release


APK generado:
build/app/outputs/flutter-apk/app-release.apk

Para AppBundle (Play Store):

flutter build appbundle --release

iOS
flutter build ios --release


(Requiere macOS + Xcode)


## 📂 Estructura del Proyecto
mi_app/
│
├── lib/
│   ├── main.dart
│   └── screens/
│       ├── inicio_widget.dart
│       ├── inicio1_widget.dart
│       ├── login_widget.dart
│       ├── register_widget.dart
│       ├── gestionadministrativa_widget.dart
│       ├── gestionpagos_widget.dart
│       ├── gestioncertificados_widget.dart
│       ├── calificaciones_widget.dart
│       ├── historialacademico_widget.dart
│       ├── horario_widget.dart
│       ├── materiaprofe_widget.dart
│       ├── recursosvirtuales_widget.dart
│       ├── ubicacionsalones_widget.dart
│       ├── perfilestudiante_widget.dart
│       ├── notificaciones_widget.dart
│       └── …
│
├── assets/
│   └── images/
│       ├── iconos
│       ├── logos
│       ├── fondos
│       └── vectores
│
├── pubspec.yaml
└── README.md

## 🖥️ Pantallas Implementadas
Autenticación

✔ Inicio

✔ Pantalla de bienvenida

✔ Login (Iniciar sesión)

✔ Registro

Módulos académicos

✔ Calificaciones

✔ Historial académico

✔ Horario

✔ Materias y profesores

Módulos administrativos

✔ Gestión administrativa

✔ Pagos

✔ Certificados

Servicios adicionales

✔ Recursos virtuales

✔ Ubicación de salones

✔ Perfil del estudiante

✔ Notificaciones

## 🎨 Paleta de Colores (ECCI)
Color	Hex	Uso
Azul institucional	#00457A	Títulos, íconos, botones
Azul claro	#4FA3D1	Detalles, resaltados
Gris claro	#F3F3F3	Fondos secundarios
Blanco	#FFFFFF	Fondos y tarjetas
Negro suave	#2A2A2A	Texto

## 🔤 Tipografías

Mukta Mahee (principal)

Roboto (soporte general del sistema)

Tamaños entre 16–22 para textos destacados

Peso regular & semi-bold según jerarquía

## 📱 Responsividad

La aplicación está optimizada para:

📲 Teléfonos Android

📱 iPhones

Ajuste automático usando:

MediaQuery

SizedBox flexibles

Positioned calibrados

LayoutBuilder donde es necesario

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
