# 🌤 WeatherApp

Una aplicación del clima simple desarrollada con **SwiftUI**, usando arquitectura **MVVM** y buenas prácticas de Clean Code. Consume la API pública de [OpenWeatherMap](https://openweathermap.org/api) para obtener información en tiempo real del clima en cualquier ciudad del mundo.

---

## 🧠 Aprendizajes y tecnologías aplicadas

- SwiftUI + Combine
- Arquitectura MVVM
- Manejo de red con URLSession
- Decodificación de JSON
- Manejo de errores y estados (`loading`, `error`, `success`)
- Uso de `@StateObject` y `@Published`
- Organización del proyecto por carpetas
- Fondo visual personalizado (imagen `nube`)

---

## 📲 Funcionalidades

- Buscar clima por nombre de ciudad
- Mostrar:
  - Temperatura actual
  - Descripción del clima (en español)
  - País de la ciudad
- Indicador de carga (`ProgressView`)
- Manejo de errores con mensaje amigable
- Fondo ilustrativo con imagen de nubes

---

## 🧱 Estructura de carpetas


WeatherApp
├── Models/
│ └── WeatherModel.swift
├── Services/
│ └── WeatherService.swift
├── ViewModels/
│ └── WeatherViewModel.swift
├── Views/
│ └── WeatherView.swift
└── Assets.xcassets/
└── nube.png (imagen de fondo)








