# Guía de Configuración iOS - LogiRapid

## Estado Actual ✅

### Completado:
- ✅ Node.js y npm instalados
- ✅ Proyecto React Native creado
- ✅ Dependencias de npm instaladas
- ✅ Ruby 3.4.7 instalado vía Homebrew
- ✅ CocoaPods 1.16.2 instalado
- ✅ AppDelegate.swift configurado con Splash Screen
- ✅ LaunchScreen.storyboard diseñado
- ✅ Estructura de proyecto iOS lista

### Pendiente:
- ⚠️ **Xcode completo** - Actualmente solo tienes Command Line Tools
- ⚠️ Instalar pods de iOS (requiere Xcode)

## Instalación de Xcode

### Opción 1: Mac App Store (Recomendado)
1. Abre la Mac App Store
2. Busca "Xcode"
3. Descarga e instala (archivo grande ~15GB, puede tardar)
4. Abre Xcode una vez instalado
5. Acepta los términos y condiciones
6. Espera a que instale componentes adicionales

### Opción 2: Apple Developer
1. Visita https://developer.apple.com/download/
2. Descarga Xcode (requiere cuenta de Apple Developer)
3. Arrastra Xcode a la carpeta Applications
4. Abre Xcode y acepta términos

## Después de Instalar Xcode

### 1. Configurar Command Line Tools
```bash
# Seleccionar Xcode como herramientas de línea de comandos
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer

# Verificar la configuración
xcode-select -p
# Debería mostrar: /Applications/Xcode.app/Contents/Developer
```

### 2. Instalar Dependencias de iOS
```bash
cd ios
pod install
cd ..
```

Esto instalará todas las dependencias nativas de iOS incluyendo:
- React Native core
- React Navigation (gesture-handler, screens, safe-area-context)
- React Native Reanimated
- React Native Linear Gradient
- React Native Splash Screen
- React Native Worklets

### 3. Verificar Instalación
```bash
# Verificar que se creó el workspace
ls -la ios/*.xcworkspace

# Debería mostrar:
# LogiRapid.xcworkspace
```

## Ejecutar la App en iOS

### Usando el CLI
```bash
# Simulador por defecto (iPhone 15)
npx react-native run-ios

# Simulador específico
npx react-native run-ios --simulator="iPhone 15 Pro"
npx react-native run-ios --simulator="iPad Pro (12.9-inch)"

# Ver simuladores disponibles
xcrun simctl list devices
```

### Usando Xcode
```bash
# Abrir el proyecto en Xcode
open ios/LogiRapid.xcworkspace
```

**IMPORTANTE:** Siempre abre el archivo `.xcworkspace`, NO el `.xcodeproj`

Luego en Xcode:
1. Selecciona el simulador o dispositivo
2. Presiona `Cmd + R` para compilar y ejecutar

## Estructura de Archivos iOS Configurados

```
ios/
├── LogiRapid/
│   ├── AppDelegate.swift              ✅ Configurado con Splash Screen
│   ├── LaunchScreen.storyboard        ✅ Diseño moderno azul
│   ├── Info.plist
│   └── Images.xcassets/
├── LogiRapid.xcodeproj/
├── Podfile                            ✅ Configurado
├── setup-ios.sh                       ✅ Script de ayuda
└── Pods/                              ⚠️  Pendiente (requiere Xcode)
```

## Características iOS Implementadas

### LaunchScreen (Splash Nativo)
- Fondo azul corporativo (#1E40AF)
- Logo "LR" en blanco grande
- Título "LogiRapid"
- Tagline "Entregas Rápidas y Seguras"
- Versión en el footer
- Diseño centrado y responsive

### AppDelegate
- Integración de RNSplashScreen
- Configuración para mostrar/ocultar splash screen
- Soporte para New Architecture de React Native

## Solución de Problemas

### Error: "xcode-select: error: tool 'xcodebuild' requires Xcode"
**Solución:** Instala Xcode completo desde la Mac App Store

### Error: "xcrun: error: SDK 'iphoneos' cannot be located"
**Solución:**
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```

### Error: "Unable to find a specification for..."
**Solución:**
```bash
cd ios
pod repo update
pod install
```

### Error al compilar: "Signing for 'LogiRapid' requires a development team"
**Solución en Xcode:**
1. Abre `ios/LogiRapid.xcworkspace`
2. Selecciona el proyecto LogiRapid
3. En "Signing & Capabilities"
4. Activa "Automatically manage signing"
5. Selecciona tu equipo de desarrollo (cuenta de Apple)

### Limpiar Build de iOS
```bash
# Limpiar pods y reinstalar
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..

# Limpiar build de Xcode
cd ios
xcodebuild clean
cd ..
```

## Comparación Android vs iOS

| Aspecto | Android | iOS |
|---------|---------|-----|
| Estado | ✅ Funcionando | ⚠️  Requiere Xcode |
| Compilación | ✅ Exitosa (7m 36s) | Pendiente |
| Emulador | ✅ Running | Disponible post-Xcode |
| Splash Screen | ✅ Configurado | ✅ Configurado |
| Dependencias | ✅ Instaladas | Pendiente (pod install) |

## Próximos Pasos

1. **Instalar Xcode** desde Mac App Store
2. **Configurar Command Line Tools:**
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   ```
3. **Instalar Pods:**
   ```bash
   cd ios && pod install && cd ..
   ```
4. **Ejecutar la app:**
   ```bash
   npx react-native run-ios
   ```

## Scripts Rápidos

```bash
# Verificar estado de Xcode
xcodebuild -version

# Ver simuladores disponibles
xcrun simctl list devices available

# Abrir simulador manualmente
open -a Simulator

# Ejecutar en simulador específico
npx react-native run-ios --simulator="iPhone 15 Pro"

# Ver logs de iOS
npx react-native log-ios
```

## Recursos Útiles

- [Documentación oficial React Native - iOS](https://reactnative.dev/docs/environment-setup?platform=ios)
- [Configuración de Xcode](https://developer.apple.com/xcode/)
- [CocoaPods](https://cocoapods.org/)
- [Simuladores de iOS](https://developer.apple.com/documentation/xcode/running-your-app-in-simulator-or-on-a-device)

---

Una vez instales Xcode y ejecutes `pod install`, la app estará 100% lista para desarrollo multiplataforma. 🚀
