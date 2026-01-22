import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:calculadora/controladores/calculadora_controlador.dart';
import 'package:calculadora/widgets/math_result.dart';
import 'package:calculadora/widgets/cal_button.dart';

class PantallaCalculadora extends StatelessWidget {
  final calculatorCtrl = Get.put(CalculadoraControlador());

  PantallaCalculadora({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 104, 102, 102),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              // 1. ÁREA DE RESULTADOS (Ocupa el espacio superior necesario)
              // Usamos Flexible para que el historial y el resultado se compriman si es necesario
              Flexible(
                flex: 2,
                child: Container(
                  alignment: Alignment.bottomRight,
                  child: MathResults(),
                ),
              ),

              const SizedBox(height: 10),

              // 2. SECCIÓN DE BOTONES (Ocupa el resto de la pantalla)
              Expanded(
                flex: 5,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment
                      .spaceEvenly, // Distribuye filas equitativamente
                  children: [
                    // FILA 2
                    _buildRow([
                      _buildBtn(
                        'C',
                        const Color.fromARGB(255, 206, 124, 17),
                        () => calculatorCtrl.resetAll(),
                      ),
                      _buildBtn(
                        '(',
                        const Color(0xFF4B4B4B),
                        () => calculatorCtrl.addParenthesis('('),
                      ),
                      _buildBtn(
                        ')',
                        const Color(0xFF4B4B4B),
                        () => calculatorCtrl.addParenthesis(')'),
                      ),
                      _buildBtn(
                        '/',
                        const Color(0xFF304F69),
                        () => calculatorCtrl.selectOperation('/'),
                      ),
                    ]),

                    // FILA 3
                    _buildRow([
                      _buildBtn(
                        '7',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('7'),
                      ),
                      _buildBtn(
                        '8',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('8'),
                      ),
                      _buildBtn(
                        '9',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('9'),
                      ),
                      _buildBtn(
                        'X',
                        const Color(0xFF304F69),
                        () => calculatorCtrl.selectOperation('X'),
                      ),
                    ]),

                    // FILA 4
                    _buildRow([
                      _buildBtn(
                        '4',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('4'),
                      ),
                      _buildBtn(
                        '5',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('5'),
                      ),
                      _buildBtn(
                        '6',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('6'),
                      ),
                      _buildBtn(
                        '-',
                        const Color(0xFF304F69),
                        () => calculatorCtrl.selectOperation('-'),
                      ),
                    ]),

                    // FILA 5
                    _buildRow([
                      _buildBtn(
                        '1',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('1'),
                      ),
                      _buildBtn(
                        '2',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('2'),
                      ),
                      _buildBtn(
                        '3',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('3'),
                      ),
                      _buildBtn(
                        '+',
                        const Color(0xFF304F69),
                        () => calculatorCtrl.selectOperation('+'),
                      ),
                    ]),

                    // FILA 6
                    _buildRow([
                      _buildBtn(
                        '0',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addNumber('0'),
                        big: true,
                      ),
                      _buildBtn(
                        '.',
                        const Color(0xFF616161),
                        () => calculatorCtrl.addDecimalPoint(),
                      ),
                      _buildBtn(
                        '^',
                        const Color(0xFF4B4B4B),
                        () => calculatorCtrl.selectOperation('^'),
                      ),
                      _buildBtn(
                        '=',
                        const Color(0xFF304F69),
                        () => calculatorCtrl.calculateResult(),
                      ),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Función auxiliar para crear filas uniformes
  Widget _buildRow(List<Widget> children) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: children
            .map(
              (child) => child is Spacer
                  ? child
                  : Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(
                          4.0,
                        ), // Espacio mínimo entre botones
                        child: child,
                      ),
                    ),
            )
            .toList(),
      ),
    );
  }

  // Función auxiliar para el botón
  Widget _buildBtn(
    String text,
    Color color,
    VoidCallback fn, {
    bool big = false,
  }) {
    return CalculatorButton(
      text: text,
      bgColor: color,
      onPressed: fn,
      big: big,
    );
  }
}
