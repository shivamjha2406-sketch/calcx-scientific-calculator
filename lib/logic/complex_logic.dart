import 'dart:math';

class ComplexNumber {

  final double real;
  final double imag;

  const ComplexNumber(
      this.real,
      this.imag,
      );

  String polarForm() {

    double r = modulus();

    double theta =
    argumentDegrees();

    return
      'r = ${_clean(r)}\n'
          'θ = ${_clean(theta)}°';
  }

  static ComplexNumber fromPolar(
      double r,
      double thetaDeg,
      ) {

    double theta =
        thetaDeg * pi / 180;

    return ComplexNumber(
      r * cos(theta),
      r * sin(theta),
    );
  }

  String eulerForm() {

    double r =
    modulus();

    double theta =
    atan2(
      imag,
      real,
    );

    return
      '${_clean(r)}e^(i${theta.toStringAsFixed(6)})';
  }

  ComplexNumber add(
      ComplexNumber other,
      ) {
    return ComplexNumber(
      real + other.real,
      imag + other.imag,
    );
  }

  ComplexNumber subtract(
      ComplexNumber other,
      ) {
    return ComplexNumber(
      real - other.real,
      imag - other.imag,
    );
  }

  ComplexNumber multiply(
      ComplexNumber other,
      ) {
    return ComplexNumber(
      real * other.real -
          imag * other.imag,

      real * other.imag +
          imag * other.real,
    );
  }

  ComplexNumber divide(
      ComplexNumber other,
      ) {
    double denominator =
        other.real * other.real +
            other.imag * other.imag;

    return ComplexNumber(
      (real * other.real +
          imag * other.imag) /
          denominator,

      (imag * other.real -
          real * other.imag) /
          denominator,
    );
  }

  ComplexNumber conjugate() {
    return ComplexNumber(
      real,
      -imag,
    );
  }

  double modulus() {
    return sqrt(
      real * real +
          imag * imag,
    );
  }

  double argumentDegrees() {
    return atan2(
      imag,
      real,
    ) *
        180 /
        pi;
  }

  ComplexNumber swapReIm() {
    return ComplexNumber(
      imag,
      real,
    );
  }

  ComplexNumber power(
      int n,
      ) {
    double r = modulus();
    double theta =
    atan2(imag, real);

    double rn =
    pow(r, n).toDouble();

    double angle =
        theta * n;

    return ComplexNumber(
      rn * cos(angle),
      rn * sin(angle),
    );
  }

  List<ComplexNumber> roots(
      int n,
      ) {
    List<ComplexNumber> result =
    [];

    double r = modulus();
    double theta =
    atan2(imag, real);

    double rootR =
    pow(r, 1 / n).toDouble();

    for (
    int k = 0;
    k < n;
    k++
    ) {
      double angle =
          (theta +
              2 * pi * k) /
              n;

      result.add(
        ComplexNumber(
          rootR * cos(angle),
          rootR * sin(angle),
        ),
      );
    }

    return result;
  }

  String format() {

    if (imag.abs() < 1e-10) {
      return _clean(real);
    }

    if (real.abs() < 1e-10) {

      if (imag == 1) {
        return 'i';
      }

      if (imag == -1) {
        return '-i';
      }

      return '${_clean(imag)}i';
    }

    String re =
    _clean(real);

    String im =
    _clean(imag.abs());

    if (imag > 0) {
      return '$re + ${im}i';
    }

    return '$re - ${im}i';
  }

  static String _clean(
      double value,
      ) {
    if (value.abs() < 1e-10) {
      value = 0;
    }

    if (value % 1 == 0) {
      return value
          .toInt()
          .toString();
    }

    return value
        .toStringAsFixed(6)
        .replaceAll(
      RegExp(r'0+$'),
      '',
    )
        .replaceAll(
      RegExp(r'\.$'),
      '',
    );
  }
}
class ComplexEvaluator {

  static ComplexNumber evaluate(
      String expression,
      ) {

    expression =
        expression.replaceAll(' ', '');

    int firstClose =
    expression.indexOf(')');

    if (firstClose == -1) {
      return parseComplex(expression);
    }

    String left =
    expression.substring(
      0,
      firstClose + 1,
    );

    String operator =
    expression[
    firstClose + 1];

    String right =
    expression.substring(
      firstClose + 2,
    );

    ComplexNumber a =
    parseComplex(left);

    ComplexNumber b =
    parseComplex(right);

    switch (operator) {

      case '+':
        return a.add(b);

      case '-':
        return a.subtract(b);

      case '×':
        return a.multiply(b);

      case '÷':
        return a.divide(b);

      default:
        throw Exception(
          'Invalid operator',
        );
    }
  }



  static ComplexNumber parseComplex(
      String text,
      ) {

    text =
        text.replaceAll('(', '')
            .replaceAll(')', '')
            .replaceAll(' ', '');

    int plus =
    text.lastIndexOf('+');

    int minus =
    text.lastIndexOf('-');

    int split =
    plus > 0
        ? plus
        : minus;
    if (text.contains('∠')) {

      List<String> parts =
      text.split('∠');

      double r =
      double.parse(parts[0]);

      String angleText =
      parts[1].trim();

      double theta;

      if (angleText == 'π') {

        theta = pi;

      } else if (angleText == 'π/2') {

        theta = pi / 2;

      } else if (angleText == '2π') {

        theta = 2 * pi;

      } else {

        theta =
            double.parse(angleText)
                * pi / 180;
      }

      return ComplexNumber(
        r * cos(theta),
        r * sin(theta),
      );
    }

    if (text.endsWith('i')) {

      if (split > 0) {

        double real =
        double.parse(
            text.substring(
                0,
                split));

        String imagText =
        text.substring(
          split,
          text.length - 1,
        );

        if (imagText == '+') {
          imagText = '1';
        }

        if (imagText == '-') {
          imagText = '-1';
        }

        double imag =
        double.parse(imagText);

        return ComplexNumber(
          real,
          imag,
        );
      }

      return ComplexNumber(
        0,
        double.parse(
          text.substring(
            0,
            text.length - 1,
          ),
        ),
      );
    }

    return ComplexNumber(
      double.parse(text),
      0,
    );
  }
}