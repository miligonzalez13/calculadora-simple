import 'package:get/get.dart';
import 'dart:math';
import 'package:math_expressions/math_expressions.dart';

class CalculadoraControlador extends GetxController {
  // Variables observables
  var mathResult = '0'.obs;

  // Formateo de resultados
  String _formatResult(double result) {
    if (result.isNaN || result.isInfinite) return 'Error';
    if (result == result.truncateToDouble()) {
      return result.truncate().toString();
    }
    return result
        .toStringAsFixed(9)
        .replaceAll(RegExp(r'0*$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  // 🔄 Reset general
  void resetAll() {
    mathResult.value = '0';
  }

  // ⌫ Borrar último carácter
  void deleteLastEntry() {
    if (mathResult.value.replaceAll('-', '').length > 1) {
      mathResult.value =
          mathResult.value.substring(0, mathResult.value.length - 1);
    } else {
      mathResult.value = '0';
    }
  }

  // ± Cambiar signo del número actual
  void changeNegativePositive() {
    if (mathResult.value.startsWith('-')) {
      mathResult.value = mathResult.value.replaceFirst('-', '');
    } else {
      mathResult.value = '-${mathResult.value}';
    }
  }

  // 🔢 Agregar número
  void addNumber(String number) {
    if (mathResult.value == '0' ||
        mathResult.value == 'Error' ||
        mathResult.value == '-0') {
      mathResult.value = number;
    } else {
      mathResult.value += number;
    }
  }

  // 🔹 Punto decimal
  void addDecimalPoint() {
    if (mathResult.value.endsWith('.') ||
        mathResult.value.contains(RegExp(r'\.\d*$'))) return;
    mathResult.value += '.';
  }

  // 🔹 Agregar paréntesis
  void addParenthesis(String parenthesis) {
    if (parenthesis == '(') {
      if (mathResult.value == '0') {
        mathResult.value = '(';
        return;
      }
      String last = mathResult.value.substring(mathResult.value.length - 1);
      if (RegExp(r'[0-9)]').hasMatch(last)) {
        mathResult.value += 'X('; // multiplicación implícita
      } else {
        mathResult.value += '(';
      }
    } else {
      // parenthesis == ')'
      mathResult.value += ')';
    }
  }

  // 🔹 Agregar operador o %
  void selectOperation(String operation) {
    if (mathResult.value == 'Error') return;
    String last = mathResult.value.substring(mathResult.value.length - 1);

    // No permitir operador consecutivo
    if (RegExp(r'[+\-Xx*/^%]').hasMatch(last)) {
      mathResult.value =
          mathResult.value.substring(0, mathResult.value.length - 1) +
              operation;
      return;
    }

    // No permitir operador justo después de '(' (excepto '-')
    if (last == '(' && operation != '-') return;

    mathResult.value += operation;
  }

  // 🔹 Elevar al cuadrado (agrega ^2)
  void squareValue() {
    if (mathResult.value == '0' || mathResult.value == 'Error') return;
    String last = mathResult.value.substring(mathResult.value.length - 1);
    if (RegExp(r'[0-9)]').hasMatch(last)) {
      mathResult.value += '^2';
    }
  }

  // 🧮 Evaluación de expresión completa
  void calculateResult() {
    try {
      String expression = mathResult.value;

      // Reemplazo de símbolos
      expression = expression.replaceAll('X', '*');
      expression = expression.replaceAll('x', '*');
      expression = expression.replaceAll(',', '.');
      expression = expression.replaceAll('%', '/100');

      // Multiplicaciones implícitas: 2( -> 2*(
      expression =
          expression.replaceAllMapped(RegExp(r'(\d)\('), (m) => '${m[1]}*(');
      expression = expression.replaceAll(')(', ')*(');

      // Quitar operadores finales sobrantes
      while (expression.isNotEmpty &&
          RegExp(r'[+\-*/^\.]$').hasMatch(expression)) {
        expression = expression.substring(0, expression.length - 1);
      }

      // Cierra paréntesis abiertos
      int openParens = '('.allMatches(expression).length;
      int closeParens = ')'.allMatches(expression).length;
      if (openParens > closeParens) {
        expression += ')' * (openParens - closeParens);
      }

      if (expression.isEmpty) {
        mathResult.value = '0';
        return;
      }

      // Parsear y evaluar
      Parser parser = Parser();
      Expression exp = parser.parse(expression);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      mathResult.value = _formatResult(eval);
    } catch (e) {
      mathResult.value = 'Error';
    }
  }
}
