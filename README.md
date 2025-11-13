# The Simpsons App 💛💙💛

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/Status-En%20desarrollo-orange?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)

**The Simpsons App** es una aplicación desarrollada en **Flutter + Dart**  
con el espíritu amarillo, el humor irreverente y todo el amor por Springfield 🍩💥  
Su objetivo es aprender, experimentar y crear una app multiplataforma de personajes de *Los Simpsons*, consumiendo la API pública y aplicando buenas prácticas de diseño y arquitectura en Flutter.

------------------------------------------------------------------------

## 🚀 Tecnologías utilizadas

- 💙 **Flutter 3.24+**
- 🦋 **Dart**
- 🧩 **Material Design 3**
- 🌐 **HTTP Package**
- 🖼️ **Cached Network Image**
- ⏳ **Flutter Spinkit**
- 📱 **iOS / Android / Web Compatible**

------------------------------------------------------------------------

## ✨ Funcionalidades principales

- 🧠 **Consumo de API** pública de personajes desde `https://thesimpsonsapi.com/api/characters`
- 🖼️ **Grilla de personajes** con cards visuales y nombres
- 🍩 **Placeholder de imagen** con rosquilla cuando falla la carga
- ⏳ **Animación de carga personalizada** con `SpinKit`
- 📄 **Pantalla de detalle** de personaje (en desarrollo)
- 🧱 **Arquitectura limpia** con `models`, `services` y `widgets` reutilizables
- 🎨 **Diseño cartoon-style**, colores Simpsons y sombra tipo caricatura
- 🧠 **Preparada para futuras features:** favoritos, búsqueda y paginación

------------------------------------------------------------------------

## 📂 Estructura del proyecto

lib/
├── models/  
│   └── character.dart  
├── services/  
│   └── api_service.dart  
├── widgets/  
│   └── network_image_with_placeholder.dart  
├── screens/  
│   ├── characters_list_screen.dart  
│   └── character_detail_screen.dart  
├── theme/ *(pendiente de crear)*  
│   └── app_theme.dart *(para definir colores globales y fuentes)*  
└── main.dart  

assets/
└── images/  
  └── donut.jpg 🍩 (imagen fallback para errores de red)

------------------------------------------------------------------------

## 🔧 Instalación y ejecución

```bash
# Clonar el repositorio
git clone https://github.com/matias-spinelli/simpsons_flutter_app.git

# Entrar al directorio
cd simpsons_flutter_app

# Instalar dependencias
flutter pub get

# Ejecutar en modo desarrollo
flutter run
```

💡 Tip: si estás en macOS, podés abrir el simulador con
open -a Simulator antes de ejecutar el proyecto.

------------------------------------------------------------------------

## ☁️ API utilizada

La app consume datos desde:
👉 https://thesimpsonsapi.com/api/characters

Ejemplo de endpoint paginado:
https://thesimpsonsapi.com/api/characters?page=1

------------------------------------------------------------------------

## 🎨 Diseño y estilo

Inspirado en el mundo amarillo de Los Simpsons:

Amarillo: #FFEB3B

Azul: #2196F3

Rojo: #F44336

Blanco: #FFFFFF

Próximas mejoras visuales:

Fondo de cielo con nubes ☁️

Animaciones de entrada para las cards

Botón “Volver” con forma de donut 🍩

------------------------------------------------------------------------

## 🌟 Créditos

Proyecto creado por **Matías Spinelli**
([@matias-spinelli](https://github.com/matias-spinelli))\
Desarrollado con amor por Los Simpsons, como parte del proceso de aprendizaje y práctica en **Flutter**.

------------------------------------------------------------------------

## 📜 Licencia

MIT License © 2025

🍩 “If something’s hard to do, then it’s not worth doing.” — Homer J. Simpson