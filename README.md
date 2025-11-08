# LogiRapid 🚚

Aplicación multiplataforma de entregas rápidas y seguras desarrollada con React Native.

## 📱 Estado del Proyecto

### ✅ Android - FUNCIONANDO
- Proyecto compilado exitosamente
- App ejecutándose en emulador
- Tiempo de build: 7m 36s
- Todas las dependencias instaladas

### ⚠️ iOS - LISTO PARA COMPILAR
- Código configurado al 100%
- Ruby 3.4.7 instalado ✅
- CocoaPods 1.16.2 instalado ✅
- **Requiere:** Xcode completo (no solo Command Line Tools)
- Una vez instalado Xcode: ejecutar `cd ios && pod install`

# Getting Started

## Step 1: Start Metro

First, you will need to run **Metro**, the JavaScript build tool for React Native.

To start the Metro dev server, run the following command from the root of your React Native project:

```sh
# Using npm
npm start

# OR using Yarn
yarn start
```

## Step 2: Build and run your app

With Metro running, open a new terminal window/pane from the root of your React Native project, and use one of the following commands to build and run your Android or iOS app:

### Android

```sh
# Using npm
npm run android

# OR using Yarn
yarn android
```

### iOS

For iOS, remember to install CocoaPods dependencies (this only needs to be run on first clone or after updating native deps).

The first time you create a new project, run the Ruby bundler to install CocoaPods itself:

```sh
bundle install
```

Then, and every time you update your native dependencies, run:

```sh
bundle exec pod install
```

For more information, please visit [CocoaPods Getting Started guide](https://guides.cocoapods.org/using/getting-started.html).

```sh
# Using npm
npm run ios

# OR using Yarn
yarn ios
```

If everything is set up correctly, you should see your new app running in the Android Emulator, iOS Simulator, or your connected device.

This is one way to run your app — you can also build it directly from Android Studio or Xcode.

## Step 3: Modify your app

Now that you have successfully run the app, let's make changes!

Open `App.tsx` in your text editor of choice and make some changes. When you save, your app will automatically update and reflect these changes — this is powered by [Fast Refresh](https://reactnative.dev/docs/fast-refresh).

When you want to forcefully reload, for example to reset the state of your app, you can perform a full reload:

- **Android**: Press the <kbd>R</kbd> key twice or select **"Reload"** from the **Dev Menu**, accessed via <kbd>Ctrl</kbd> + <kbd>M</kbd> (Windows/Linux) or <kbd>Cmd ⌘</kbd> + <kbd>M</kbd> (macOS).
- **iOS**: Press <kbd>R</kbd> in iOS Simulator.

## Congratulations! :tada:

You've successfully run and modified your React Native App. :partying_face:

### Now what?

- If you want to add this new React Native code to an existing application, check out the [Integration guide](https://reactnative.dev/docs/integration-with-existing-apps).
- If you're curious to learn more about React Native, check out the [docs](https://reactnative.dev/docs/getting-started).

# Troubleshooting

If you're having issues getting the above steps to work, see the [Troubleshooting](https://reactnative.dev/docs/troubleshooting) page.

# 📚 Documentación LogiRapid

- **[README_SETUP.md](./README_SETUP.md)** - Guía completa de instalación y configuración
- **[IOS_SETUP_GUIDE.md](./IOS_SETUP_GUIDE.md)** - Guía específica para iOS y Xcode

## 🎨 Pantallas Implementadas

### 1. Splash Screen ✅
- Gradiente azul corporativo moderno
- Animaciones suaves de entrada (fade-in + escala)
- Logo "LR" estilizado
- Transición automática (2.5s)
- Ubicación: `src/screens/SplashScreen.tsx`

### 2. Login Screen ✅
- Header con gradiente
- Inputs con efectos de focus
- Botones con gradientes
- Diseño responsive
- Ubicación: `src/screens/LoginScreen.tsx`

## 🏗️ Arquitectura

```
src/
├── screens/           # Pantallas de la aplicación
│   ├── SplashScreen.tsx
│   └── LoginScreen.tsx
├── navigation/        # Navegación
│   └── AppNavigator.tsx
└── components/        # Componentes (futuro)
```

## 🔧 Stack Tecnológico

- **React Native:** 0.82.1
- **React Navigation:** Stack Navigator
- **React Native Reanimated:** Animaciones
- **Linear Gradient:** Gradientes
- **TypeScript:** Type safety

## 🎨 Paleta de Colores

- Primary: `#1E40AF` (Azul profundo)
- Accent: `#3B82F6` (Azul brillante)
- Background: `#F9FAFB` (Gris claro)

## 🚀 Inicio Rápido

### Android
```bash
npx react-native run-android
```

### iOS (Después de instalar Xcode)
```bash
cd ios && pod install && cd ..
npx react-native run-ios
```

# Learn More

To learn more about React Native, take a look at the following resources:

- [React Native Website](https://reactnative.dev) - learn more about React Native.
- [Getting Started](https://reactnative.dev/docs/environment-setup) - an **overview** of React Native and how setup your environment.
- [Learn the Basics](https://reactnative.dev/docs/getting-started) - a **guided tour** of the React Native **basics**.

---

**LogiRapid** - Desarrollado con ❤️ usando React Native
**Estado:** ✅ Android Funcionando | ⚠️ iOS Requiere Xcode
