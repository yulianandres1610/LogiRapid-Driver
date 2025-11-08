# LogiRapid - Aplicación Multiplataforma

Aplicación de entregas rápidas y seguras desarrollada con React Native.

## Requisitos Previos

### Generales
- Node.js >= 18
- npm >= 8

### Para Android
- Java JDK (incluido en Android Studio)
- Android Studio con Android SDK
- Emulador Android o dispositivo físico

### Para iOS (solo macOS)
- Xcode >= 14
- CocoaPods
- Ruby >= 3.1.0
- Simulador iOS o dispositivo físico

## Instalación

### 1. Instalar dependencias de Node

```bash
npm install
```

### 2. Configuración para Android

#### Verificar instalación de Android Studio
```bash
# Verificar que Android Studio esté instalado
ls -la "/Applications/Android Studio.app"
```

#### Configurar variables de entorno
Agrega estas líneas a tu `~/.zshrc` o `~/.bash_profile`:

```bash
export ANDROID_HOME=~/Library/Android/sdk
export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
export PATH=$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools
```

Luego ejecuta:
```bash
source ~/.zshrc  # o source ~/.bash_profile
```

#### Verificar configuración
```bash
# Verificar Java
java -version

# Verificar ADB
adb devices

# Listar emuladores disponibles
$ANDROID_HOME/emulator/emulator -list-avds
```

### 3. Configuración para iOS

#### Opción A: Usando el script automático (Recomendado)
```bash
cd ios
./setup-ios.sh
```

#### Opción B: Configuración manual

##### Actualizar Ruby (si es necesario)
```bash
# Verificar versión actual
ruby -v

# Si es menor a 3.1.0, instalar con Homebrew
brew install ruby
brew install cocoapods
```

##### Instalar CocoaPods
```bash
# Con gem (si Ruby >= 3.1.0)
gem install cocoapods

# O con Homebrew
brew install cocoapods
```

##### Instalar dependencias de iOS
```bash
cd ios
pod install
cd ..
```

## Ejecutar la Aplicación

### Android

#### Iniciar emulador
```bash
# Listar emuladores
$ANDROID_HOME/emulator/emulator -list-avds

# Iniciar emulador específico
$ANDROID_HOME/emulator/emulator -avd <nombre-del-emulador> &
```

#### Ejecutar la app
```bash
# En una nueva terminal
npx react-native run-android
```

### iOS

#### Ejecutar en simulador
```bash
npx react-native run-ios
```

#### Ejecutar en dispositivo específico
```bash
# iPhone 15 Pro
npx react-native run-ios --simulator="iPhone 15 Pro"

# iPad
npx react-native run-ios --simulator="iPad Pro (12.9-inch)"
```

#### Abrir en Xcode
```bash
open ios/LogiRapid.xcworkspace
```

## Estructura del Proyecto

```
LogiRapid/
├── android/                 # Código nativo Android
├── ios/                     # Código nativo iOS
│   ├── setup-ios.sh        # Script de configuración iOS
│   └── LogiRapid/
│       ├── AppDelegate.swift
│       └── LaunchScreen.storyboard
├── src/
│   ├── screens/            # Pantallas de la app
│   │   ├── SplashScreen.tsx
│   │   └── LoginScreen.tsx
│   ├── navigation/         # Configuración de navegación
│   │   └── AppNavigator.tsx
│   └── components/         # Componentes reutilizables
├── App.tsx                 # Componente raíz
├── index.js               # Punto de entrada
└── package.json
```

## Características Implementadas

### Splash Screen Moderno
- Animaciones suaves de fade-in y escala
- Gradiente azul corporativo
- Logo "LR" estilizado
- Transición automática al Login

### Login Screen
- Diseño moderno con gradientes
- Campos de entrada con efectos de focus
- Validación de formularios
- Botones con degradados
- Opción de recuperación de contraseña
- Registro de nuevos usuarios

## Solución de Problemas

### Android

#### Error: "Unable to locate a Java Runtime"
```bash
export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
```

#### Error: "adb: command not found"
```bash
export PATH=$PATH:$ANDROID_HOME/platform-tools
```

#### Limpiar build de Android
```bash
cd android
./gradlew clean
cd ..
```

### iOS

#### Error: "Command not found: pod"
```bash
# Instalar CocoaPods
brew install cocoapods

# O con gem
gem install cocoapods --user-install
```

#### Limpiar build de iOS
```bash
cd ios
pod deintegrate
pod install
cd ..
```

#### Error de firma de código
Abre el proyecto en Xcode y configura tu equipo de desarrollo:
1. Abre `ios/LogiRapid.xcworkspace`
2. Selecciona el proyecto LogiRapid
3. En la pestaña "Signing & Capabilities"
4. Selecciona tu equipo de desarrollo

## Scripts Útiles

```bash
# Limpiar caché de React Native
npm start -- --reset-cache

# Limpiar todo y reinstalar
rm -rf node_modules
rm -rf ios/Pods
rm -rf android/build
npm install
cd ios && pod install && cd ..

# Ver logs de Android
npx react-native log-android

# Ver logs de iOS
npx react-native log-ios
```

## Dependencias Principales

- **React Native**: 0.82.1
- **React Navigation**: Stack Navigator
- **React Native Reanimated**: Animaciones fluidas
- **React Native Gesture Handler**: Gestos táctiles
- **React Native Linear Gradient**: Gradientes modernos
- **React Native Splash Screen**: Pantalla de carga
- **React Native Safe Area Context**: Áreas seguras

## Soporte

Para problemas o preguntas, consulta la documentación oficial:
- [React Native](https://reactnative.dev/)
- [React Navigation](https://reactnavigation.org/)
- [Android Studio](https://developer.android.com/studio)
- [Xcode](https://developer.apple.com/xcode/)

---

Desarrollado con ❤️ para LogiRapid
