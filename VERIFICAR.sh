#!/bin/bash
# 🔍 VERIFICACIÓN DE ESTRUCTURA DEL PROYECTO

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║      VERIFICACIÓN DE 10 EJERCICIOS DE DART - COMPLETO         ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Colores
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Contador
EJERCICIOS_ENCONTRADOS=0
TOTAL_EJERCICIOS=10

echo "📂 Verificando archivos de ejercicios..."
echo ""

# Función para verificar archivo
verificar_archivo() {
    local archivo=$1
    local nombre=$2
    
    if [ -f "$archivo" ]; then
        echo -e "${GREEN}✅${NC} $nombre"
        ((EJERCICIOS_ENCONTRADOS++))
    else
        echo -e "${RED}❌${NC} $nombre - NO ENCONTRADO"
    fi
}

# Verificar ejercicios
verificar_archivo "lib/ejercicios/caluladora_imc.dart" "1. Calculadora de IMC"
verificar_archivo "lib/ejercicios/validador_contrasena.dart" "2. Validador de Contraseñas"
verificar_archivo "lib/ejercicios/lista_tareas.dart" "3. Lista de Tareas"
verificar_archivo "lib/ejercicios/conversor_temperaturas.dart" "4. Conversor de Temperaturas"
verificar_archivo "lib/ejercicios/analizador_texto.dart" "5. Analizador de Texto"
verificar_archivo "lib/ejercicios/carrito_compras.dart" "6. Carrito de Compras"
verificar_archivo "lib/ejercicios/generador_fibonacci.dart" "7. Generador Fibonacci"
verificar_archivo "lib/ejercicios/gestor_estudiantes.dart" "8. Gestor de Estudiantes"
verificar_archivo "lib/ejercicios/sistema_biblioteca.dart" "9. Sistema de Biblioteca"
verificar_archivo "lib/ejercicios/simulador_api.dart" "10. Simulador de API"

echo ""
echo "📦 Verificando archivos auxiliares..."
echo ""

verificar_archivo "lib/ejercicios/index.dart" "Index (exporta todos)"
verificar_archivo "bin/ejemplos_completos.dart" "Demo ejecutable"
verificar_archivo "bin/prueba_imc.dart" "Demo IMC"
verificar_archivo "test/caluladora_imc_test.dart" "Tests unitarios"

echo ""
echo "📚 Verificando documentación..."
echo ""

verificar_archivo "EJERCICIOS.md" "Documentación completa"
verificar_archivo "RESUMEN.md" "Resumen ejecutivo"
verificar_archivo "COMPLETADO.md" "Archivo de completación"

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                    RESULTADO DE VERIFICACIÓN                  ║"
echo "╠════════════════════════════════════════════════════════════════╣"
echo "║ Ejercicios encontrados: $EJERCICIOS_ENCONTRADOS / $TOTAL_EJERCICIOS"
echo "╚════════════════════════════════════════════════════════════════╝"

if [ "$EJERCICIOS_ENCONTRADOS" -eq "$TOTAL_EJERCICIOS" ]; then
    echo -e "${GREEN}✅ TODOS LOS EJERCICIOS ESTÁN COMPLETOS${NC}"
else
    echo -e "${RED}❌ FALTAN EJERCICIOS${NC}"
fi

echo ""
echo "🚀 Para ejecutar los ejemplos:"
echo "   dart bin/ejemplos_completos.dart"
echo ""
