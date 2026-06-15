class BaseNLogic {

  String currentBase = 'DEC';

  void setBase(String base) {

    currentBase = base;
  }

  bool isValidDigit(String value) {

    switch (currentBase) {

      case 'BIN':

        return [
          '0',
          '1',
        ].contains(value);

      case 'OCT':

        return [
          '0','1','2','3',
          '4','5','6','7',
        ].contains(value);

      case 'HEX':

        return RegExp(
          r'^[0-9A-F]$',
        ).hasMatch(value);

      default:

        return RegExp(
          r'^[0-9]$',
        ).hasMatch(value);
    }
  }

  String convert(
      String value,
      String from,
      String to,
      ) {

    try {

      int decimal;

      switch (from) {

        case 'BIN':

          decimal = int.parse(
            value,
            radix: 2,
          );

          break;

        case 'OCT':

          decimal = int.parse(
            value,
            radix: 8,
          );

          break;

        case 'HEX':

          decimal = int.parse(
            value,
            radix: 16,
          );

          break;

        default:

          decimal = int.parse(value);
      }

      switch (to) {

        case 'BIN':

          return decimal
              .toRadixString(2);

        case 'OCT':

          return decimal
              .toRadixString(8);

        case 'HEX':

          return decimal
              .toRadixString(16)
              .toUpperCase();

        default:

          return decimal.toString();
      }

    } catch (e) {

      return 'Error';
    }
  }

  String bitwiseOperation(
      String a,
      String b,
      String op,
      ) {

    try {

      int x = int.parse(
        a,
        radix: _radix(),
      );

      int y = int.parse(
        b,
        radix: _radix(),
      );

      int result;

      switch (op) {

        case 'AND':

          result = x & y;
          break;

        case 'OR':

          result = x | y;
          break;

        case 'XOR':

          result = x ^ y;
          break;

        default:

          return 'Error';
      }

      return result
          .toRadixString(
        _radix(),
      )
          .toUpperCase();

    } catch (e) {

      return 'Error';
    }
  }

  int _radix() {

    switch (currentBase) {

      case 'BIN':
        return 2;

      case 'OCT':
        return 8;

      case 'HEX':
        return 16;

      default:
        return 10;
    }
  }
}