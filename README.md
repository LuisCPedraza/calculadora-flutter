# Calculadora en Flutter

App móvil hecha con **Flutter** que implementa una **calculadora básica** con interfaz tipo “calculadora de teléfono”.

## Tecnologías

- **Lenguaje:** Dart
- **Framework/UI:** Flutter (Material)
- **Plataformas:** Android / iOS / Web / Desktop (según tu instalación de Flutter)

## Librerías utilizadas

- `flutter/material.dart` (widgets, tema y componentes UI)

No se usan paquetes externos adicionales.

## Qué hace la calculadora

- Entrada de números (`0–9`) y decimal (`.`)
- Operaciones: **+**, **−**, **×**, **÷**
- **C** (limpiar todo)
- **+/-** (cambiar signo)
- **%** (porcentaje)
- **=** (calcular)

## Cómo funciona (resumen)

La pantalla principal es `CalculatorScreen` en [lib/screens/calculator_screen.dart](lib/screens/calculator_screen.dart).

- El método `_buttonPressed()` recibe el texto del botón y deriva a la acción correcta.
- Se mantienen dos estados principales:
	- `_currentNumber`: número que el usuario está escribiendo.
	- `_num1` y `_operandNotifier`: primer operando y operador seleccionado.
- Para actualizar el display se usan `ValueNotifier<String>`:
	- `_outputNotifier`: lo que se muestra (resultado o número actual).
	- `_operandNotifier`: operador actual (cuando aplica).

### Métodos principales

- `_handleNumber(String)`: construye el número (dígitos y decimal).
- `_handleOperand(String)`: guarda el operador y prepara el siguiente número.
- `_calculate({bool isFinalCalculation = true})`: ejecuta la operación seleccionada.
- `_calculatePercentage()`: aplica porcentaje según el contexto.
- `_toggleSign()`: cambia el signo del número actual.
- `_clear()`: reinicia la calculadora.

## Ejecutar el proyecto

- `flutter pub get`
- `flutter run`

## Calidad

- `flutter analyze` sin issues
- Test de widget: [test/widget_test.dart](test/widget_test.dart) (ejemplo: `2 + 3 = 5`)
