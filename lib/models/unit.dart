/// Represents a unit of measurement
class Unit {
  final String id;
  final String nameKey;
  final String symbol;
  final double toBase; // Factor to convert to base unit
  final bool isTemperature;

  const Unit({
    required this.id,
    required this.nameKey,
    required this.symbol,
    required this.toBase,
    this.isTemperature = false,
  });

  /// Converts a value from one unit to another
  static double convert({
    required double value,
    required Unit from,
    required Unit to,
  }) {
    if (from.id == to.id) return value;

    if (from.isTemperature && to.isTemperature) {
      return _convertTemperature(value, from.id, to.id);
    }

    // Convert to base unit, then to target unit
    final baseValue = value * from.toBase;
    return baseValue / to.toBase;
  }

  /// Special temperature conversion using proper formulas
  static double _convertTemperature(double value, String fromId, String toId) {
    if (fromId == toId) return value;

    // First convert to Celsius
    double celsius;
    switch (fromId) {
      case 'celsius':
        celsius = value;
        break;
      case 'fahrenheit':
        // °C = (°F - 32) × 5/9
        celsius = (value - 32) * 5 / 9;
        break;
      case 'kelvin':
        // °C = K - 273.15
        celsius = value - 273.15;
        break;
      default:
        celsius = value;
    }

    // Then convert from Celsius to target
    switch (toId) {
      case 'celsius':
        return celsius;
      case 'fahrenheit':
        // °F = °C × 9/5 + 32
        return celsius * 9 / 5 + 32;
      case 'kelvin':
        // K = °C + 273.15
        return celsius + 273.15;
      default:
        return celsius;
    }
  }

  /// Generates a formula string for the conversion
  static String getFormula(Unit from, Unit to) {
    if (from.id == to.id) {
      return '1 ${from.symbol} = 1 ${to.symbol}';
    }

    if (from.isTemperature && to.isTemperature) {
      return _getTemperatureFormula(from.id, to.id);
    }

    final factor = from.toBase / to.toBase;

    // Format the factor nicely
    String factorStr;
    if (factor >= 1000000) {
      factorStr = factor.toStringAsExponential(4);
    } else if (factor == factor.roundToDouble()) {
      factorStr = factor.toInt().toString();
    } else {
      factorStr = factor
          .toStringAsFixed(6)
          .replaceAll(RegExp(r'0+$'), '')
          .replaceAll(RegExp(r'\.$'), '');
    }

    return '1 ${from.symbol} = $factorStr ${to.symbol}';
  }

  /// Returns the proper mathematical formula for temperature conversions
  static String _getTemperatureFormula(String fromId, String toId) {
    if (fromId == toId) return '';

    // Celsius to others
    if (fromId == 'celsius' && toId == 'fahrenheit') {
      return '°F = °C × 9/5 + 32';
    } else if (fromId == 'celsius' && toId == 'kelvin') {
      return 'K = °C + 273.15';
    }
    // Fahrenheit to others
    else if (fromId == 'fahrenheit' && toId == 'celsius') {
      return '°C = (°F - 32) × 5/9';
    } else if (fromId == 'fahrenheit' && toId == 'kelvin') {
      return 'K = (°F - 32) × 5/9 + 273.15';
    }
    // Kelvin to others
    else if (fromId == 'kelvin' && toId == 'celsius') {
      return '°C = K - 273.15';
    } else if (fromId == 'kelvin' && toId == 'fahrenheit') {
      return '°F = (K - 273.15) × 9/5 + 32';
    }

    return '';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Unit && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
