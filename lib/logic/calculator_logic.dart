import 'package:math_expressions/math_expressions.dart';
import 'dart:math' as math;

import 'base_n_logic.dart';
import '../models/calc_mode.dart';


class CalculatorLogic {
  List<String> history = [];
  String expression = '';
  String result = '0';

  String angleMode = 'DEG';

  double ans = 0;
  double memory = 0;


  CalcMode currentMode = CalcMode.comp;

  final BaseNLogic baseN = BaseNLogic();

  void input(String value) {
    if (currentMode == CalcMode.baseN) {
      if (value == '&' || value == '|' || value == '⊕') {
        expression += value;
        return;
      }

      if (value.length == 1 &&
          !baseN.isValidDigit(value.toUpperCase()) &&
          value != '&' &&
          value != '|' &&
          value != '⊕') {
        return;
      }
    }

    if (result == '0' && expression.isEmpty) {
      result = '';
    }

    expression += value;
  }

  void memoryAdd() {
    memory += double.tryParse(result) ?? 0;
  }

  void memorySubtract() {
    memory -= double.tryParse(result) ?? 0;
  }

  void memoryClear() {
    memory = 0;
  }

  void memoryRecall() {
    expression = memory.toString();
    result = memory.toString();
  }

  void clearAll() {
    expression = '';
    result = '0';
  }

  void deleteLast() {
    if (expression.isNotEmpty) {
      expression = expression.substring(0, expression.length - 1);
    }
  }

  void setMode(CalcMode mode) {
    currentMode = mode;

    clearAll();
  }

  void convertBase(String toBase) {
    result = baseN.convert(
      expression.isEmpty ? '0' : expression,

      baseN.currentBase,
      toBase,
    );

    expression = result;

    baseN.setBase(toBase);
  }

  void toggleAngleMode() {
    if (angleMode == 'DEG') {
      angleMode = 'RAD';
    } else if (angleMode == 'RAD') {
      angleMode = 'GRAD';
    } else {
      angleMode = 'DEG';
    }
  }

  void calculate() {
    try {
      if (currentMode == CalcMode.baseN) {
        _calculateBaseN();
        return;
      }

      if (expression.contains('nCr')) {

        List<String> parts =
        expression.split('nCr');

        int n =
        double.parse(parts[0].trim()).toInt();

        int r =
        double.parse(parts[1].trim()).toInt();

        result = _nCr(n, r).toString();

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('nPr')) {

        List<String> parts =
        expression.split('nPr');

        int n =
        double.parse(parts[0].trim()).toInt();

        int r =
        double.parse(parts[1].trim()).toInt();

        result = _nPr(n, r).toString();
        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('y√x')) {

        List<String> parts =
        expression.split('y√x');

        double y =
        double.parse(parts[0].trim());

        double x =
        double.parse(parts[1].trim());

        result = _format(
          math.pow(
            x,
            1 / y,
          ).toDouble(),
        );

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('HCF')) {

        List<String> parts =
        expression.split('HCF');

        int answer =
        int.parse(parts[0].trim());

        for (int i = 1;
        i < parts.length;
        i++) {

          answer = _hcf(
            answer,
            int.parse(parts[i].trim()),
          );
        }

        result = answer.toString();

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('LCM')) {

        List<String> parts =
        expression.split('LCM');

        int answer =
        int.parse(parts[0].trim());

        for (int i = 1;
        i < parts.length;
        i++) {

          answer = _lcm(
            answer,
            int.parse(parts[i].trim()),
          );
        }

        result = answer.toString();

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('+') &&
          expression.endsWith('%')) {

        List<String> parts =
        expression
            .replaceAll('%', '')
            .split('+');

        double a =
        double.parse(parts[0].trim());

        double b =
        double.parse(parts[1].trim());

        result = _format(
          a + (a * b / 100),
        );

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('-') &&
          expression.endsWith('%')) {

        List<String> parts =
        expression
            .replaceAll('%', '')
            .split('-');

        double a =
        double.parse(parts[0].trim());

        double b =
        double.parse(parts[1].trim());

        result = _format(
          a - (a * b / 100),
        );

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('×') &&
          expression.endsWith('%')) {

        List<String> parts =
        expression
            .replaceAll('%', '')
            .split('×');

        double a =
        double.parse(parts[0].trim());

        double b =
        double.parse(parts[1].trim());

        result = _format(
          a * (b / 100),
        );

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('÷') &&
          expression.endsWith('%')) {

        List<String> parts =
        expression
            .replaceAll('%', '')
            .split('÷');

        double a =
        double.parse(parts[0].trim());

        double b =
        double.parse(parts[1].trim());

        result = _format(
          a / (b / 100),
        );

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.endsWith('%')) {

        double value = double.parse(
          expression
              .replaceAll('%', '')
              .trim(),
        );

        result = _format(value / 100);

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('Σ')) {

        List<String> parts =
        expression.split('Σ');

        int start =
        int.parse(parts[0].trim());

        int end =
        int.parse(parts[1].trim());

        int sum = 0;

        for (int i = start;
        i <= end;
        i++) {

          sum += i;
        }

        result = sum.toString();

        history.add(
          '$expression = $result',
        );

        return;
      }

      if (expression.contains('Π')) {

        List<String> parts =
        expression.split('Π');

        int start =
        int.parse(parts[0].trim());

        int end =
        int.parse(parts[1].trim());

        int product = 1;

        for (int i = start;
        i <= end;
        i++) {

          product *= i;
        }

        result = product.toString();

        history.add(
          '$expression = $result',
        );

        return;
      }

      String exp = expression;

      exp = exp
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('π', '${math.pi}')
          .replaceAll('Ans', ans.toString());

      Parser parser = Parser();

      Expression parsedExp = parser.parse(exp);

      ContextModel cm = ContextModel();

      double eval = parsedExp.evaluate(EvaluationType.REAL, cm);

      ans = eval;

      result = _format(eval);

      history.add(
        '$expression = $result',
      );

    } catch (e) {
      result = 'Error';
    }
  }

  void _calculateBaseN() {
    try {
      // AND
      if (expression.contains('&')) {
        List<String> parts = expression.split('&');

        result = baseN.bitwiseOperation(
          parts[0].trim().toUpperCase(),

          parts[1].trim().toUpperCase(),

          'AND',
        );

        expression = result;
        return;
      }

      // OR
      if (expression.contains('|')) {
        List<String> parts = expression.split('|');

        result = baseN.bitwiseOperation(
          parts[0].trim().toUpperCase(),

          parts[1].trim().toUpperCase(),

          'OR',
        );

        expression = result;
        return;
      }

      // XOR
      if (expression.contains('⊕')) {
        List<String> parts = expression.split('⊕');

        result = baseN.bitwiseOperation(
          parts[0].trim().toUpperCase(),

          parts[1].trim().toUpperCase(),

          'XOR',
        );

        expression = result;
        return;
      }

      int value;

      switch (baseN.currentBase) {
        case 'BIN':
          value = int.parse(expression, radix: 2);

          break;

        case 'OCT':
          value = int.parse(expression, radix: 8);

          break;

        case 'HEX':
          value = int.parse(expression, radix: 16);

          break;

        default:
          value = int.parse(expression);
      }

      result = value.toString();
    } catch (e) {
      result = 'Error';
    }
  }





  void applyFunction(String fn) {
    try {

      double value;

      try {

        String exp = expression.isNotEmpty
            ? expression
            : result;

        exp = exp
            .replaceAll('×', '*')
            .replaceAll('÷', '/')
            .replaceAll('π', '${math.pi}');

        Parser parser = Parser();

        Expression parsedExp =
        parser.parse(exp);

        ContextModel cm =
        ContextModel();

        value = parsedExp.evaluate(
          EvaluationType.REAL,
          cm,
        );

      } catch (_) {

        value =
            double.tryParse(result) ?? 0;
      }

      double res = 0;

      switch (fn) {
        case 'sin':
          res = math.sin(_toRadians(value));

          break;

        case 'cos':
          res = math.cos(_toRadians(value));

          break;

        case 'tan':
          res = math.tan(_toRadians(value));

          break;

        case 'cot':
          res = 1 / math.tan(_toRadians(value));
          break;

        case 'sec':
          res = 1 / math.cos(_toRadians(value));
          break;

        case 'cosec':
          res = 1 / math.sin(_toRadians(value));
          break;

        case 'sinh':
          res = _sinh(value);
          break;

        case 'cosh':
          res = _cosh(value);
          break;

        case 'tanh':
          res = _tanh(value);
          break;

        case 'cosech':
          res = 1 / _sinh(value);
          break;

        case 'sech':
          res = 1 / _cosh(value);
          break;

        case 'coth':
          res = _cosh(value) / _sinh(value);
          break;

        case 'sin⁻¹':
          res = _fromRadians(math.asin(value));

          break;

        case 'cos⁻¹':
          res = _fromRadians(math.acos(value));

          break;

        case 'tan⁻¹':
          res = _fromRadians(math.atan(value));

          break;

        case 'log':
          res = math.log(value) / math.ln10;

          break;

        case 'ln':
          res = math.log(value);

          break;

        case '10ˣ':
          res = math.pow(10, value).toDouble();

          break;

        case 'eˣ':
          res = math.exp(value);

          break;

        case '√':
          res = math.sqrt(value);

          break;

        case 'x²':
          res = value * value;

          break;

        case '1/x':
          res = 1 / value;

          break;

        case 'n!':
          res = _factorial(value.toInt()).toDouble();

          break;

        case 'Abs':
          res = value.abs();

          break;

        default:
          return;
      }

      result = _format(res);
      history.add(
        '$fn($value) = $result',
      );
      expression = result;

    } catch (e) {
      result = 'Math Error';
    }
  }

  double _toRadians(double value) {
    if (angleMode == 'DEG') {
      return value * math.pi / 180;
    }

    if (angleMode == 'GRAD') {
      return value * math.pi / 200;
    }

    return value;
  }

  double _fromRadians(double value) {
    if (angleMode == 'DEG') {
      return value * 180 / math.pi;
    }

    if (angleMode == 'GRAD') {
      return value * 200 / math.pi;
    }

    return value;
  }

  int _factorial(int n) {
    if (n <= 1) {
      return 1;
    }

    return n * _factorial(n - 1);
  }

  int _nCr(int n, int r) {

    if (r < 0 || r > n) {
      return 0;
    }

    return _factorial(n) ~/
        (_factorial(r) *
            _factorial(n - r));
  }

  int _nPr(int n, int r) {

    if (r < 0 || r > n) {
      return 0;
    }

    return _factorial(n) ~/
        _factorial(n - r);
  }

  int _hcf(int a, int b) {

    while (b != 0) {

      int temp = b;

      b = a % b;

      a = temp;
    }

    return a.abs();
  }

  int _lcm(int a, int b) {

    return (a * b).abs() ~/
        _hcf(a, b);
  }

  double _sinh(double x) {
    return (math.exp(x) - math.exp(-x)) / 2;
  }

  double _cosh(double x) {
    return (math.exp(x) + math.exp(-x)) / 2;
  }

  double _tanh(double x) {
    return _sinh(x) / _cosh(x);
  }

  double numericalDerivative(
      String expr,
      double x,
      ) {
    const double h = 0.000001;

    double fx1 =
    _evaluateWithX(expr, x + h);

    double fx2 =
    _evaluateWithX(expr, x - h);

    return (fx1 - fx2) /
        (2 * h);
  }

  double numericalIntegral(
      String expr,
      double a,
      double b,
      ) {
    const int n = 1000;

    double h = (b - a) / n;

    double sum = 0;

    for (int i = 0;
    i < n;
    i++) {

      double x1 =
          a + i * h;

      double x2 =
          x1 + h;

      sum +=
          (_evaluateWithX(
            expr,
            x1,
          ) +
              _evaluateWithX(
                expr,
                x2,
              )) *
              h /
              2;
    }

    return sum;
  }

  double _evaluateWithX(
      String expr,
      double x,
      ) {
    expr = expr
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll(
      'π',
      '${math.pi}',
    );

    Parser parser = Parser();

    Expression e =
    parser.parse(expr);

    ContextModel cm =
    ContextModel();

    cm.bindVariable(
      Variable('x'),
      Number(x),
    );

    return e.evaluate(
      EvaluationType.REAL,
      cm,
    );
  }

  String _format(double value) {

    if (value.isNaN ||
        value.isInfinite) {
      return 'Math Error';
    }

    double absValue =
    value.abs();

    // Scientific notation for
    // very large or very small numbers

    if ((absValue >= 1e10) ||
        (absValue > 0 &&
            absValue < 1e-6)) {

      return value
          .toStringAsExponential(8)
          .replaceAll('e+', 'E+')
          .replaceAll('e-', 'E-');
    }

    if (value % 1 == 0) {
      return value
          .toInt()
          .toString();
    }

    return value
        .toStringAsFixed(10)
        .replaceAll(
        RegExp(r'0+$'),
        '')
        .replaceAll(
        RegExp(r'\.$'),
        '');
  }
}
