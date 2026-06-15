import 'dart:math' as math;

class EquationLogic {

  static String solveQuadratic(
      double a,
      double b,
      double c,
      ) {

    double discriminant =
        b * b - 4 * a * c;

    if (discriminant < 0) {
      return 'No Real Roots';
    }

    double x1 =
        (-b + math.sqrt(discriminant))
            / (2 * a);

    double x2 =
        (-b - math.sqrt(discriminant))
            / (2 * a);

    return 'x₁ = $x1\nx₂ = $x2';
  }
}