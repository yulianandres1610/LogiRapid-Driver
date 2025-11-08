#!/bin/bash

# Script de configuración para iOS - LogiRapid
# Este script instala las dependencias necesarias para ejecutar la app en iOS

echo "🚀 Configurando proyecto LogiRapid para iOS..."

# Verificar si Ruby está instalado
if ! command -v ruby &> /dev/null; then
    echo "❌ Ruby no está instalado. Por favor instala Ruby primero."
    exit 1
fi

echo "✓ Ruby version: $(ruby -v)"

# Verificar versión de Ruby (necesita >= 3.1.0)
RUBY_VERSION=$(ruby -v | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1)
REQUIRED_VERSION="3.1.0"

echo "Versión actual de Ruby: $RUBY_VERSION"
echo "Versión requerida: >= $REQUIRED_VERSION"

# Verificar si CocoaPods está instalado
if ! command -v pod &> /dev/null; then
    echo "⚠️  CocoaPods no está instalado."
    echo "📥 Intentando instalar CocoaPods..."

    # Intentar instalar con gem
    gem install cocoapods --user-install

    if [ $? -eq 0 ]; then
        echo "✓ CocoaPods instalado exitosamente"

        # Agregar al PATH si no está
        if [[ ":$PATH:" != *":$HOME/.gem/ruby"* ]]; then
            echo "export PATH=\$HOME/.gem/ruby/$(ruby -v | grep -oE '[0-9]+\.[0-9]+' | head -1).0/bin:\$PATH" >> ~/.zshrc
            echo "Por favor ejecuta: source ~/.zshrc"
        fi
    else
        echo "❌ Error instalando CocoaPods."
        echo "Por favor instala Ruby >= 3.1.0 o usa Homebrew:"
        echo "  brew install ruby"
        echo "  brew install cocoapods"
        exit 1
    fi
else
    echo "✓ CocoaPods version: $(pod --version)"
fi

# Instalar pods
echo ""
echo "📦 Instalando dependencias de iOS (Pods)..."
cd "$(dirname "$0")"

# Limpiar caché si existe
if [ -d "Pods" ]; then
    echo "Limpiando instalación anterior..."
    rm -rf Pods
    rm -rf Podfile.lock
fi

# Instalar pods
pod install

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Configuración completada exitosamente!"
    echo ""
    echo "📱 Para ejecutar la app en iOS:"
    echo "  npx react-native run-ios"
    echo ""
    echo "O abre el workspace en Xcode:"
    echo "  open LogiRapid.xcworkspace"
else
    echo "❌ Error instalando pods."
    exit 1
fi
