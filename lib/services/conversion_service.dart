import '../models/unit.dart';
import '../models/unit_category.dart';

/// Service class for handling unit conversions
class ConversionService {
  // Singleton instance
  static final ConversionService _instance = ConversionService._internal();
  factory ConversionService() => _instance;
  ConversionService._internal();

  /// Convert a value from one unit to another
  double convert({
    required double value,
    required Unit fromUnit,
    required Unit toUnit,
  }) {
    return Unit.convert(value: value, from: fromUnit, to: toUnit);
  }

  /// Get the conversion formula string
  String getFormula({
    required Unit fromUnit,
    required Unit toUnit,
  }) {
    return Unit.getFormula(fromUnit, toUnit);
  }

  /// Get all categories
  List<UnitCategory> get categories => UnitCategories.categories;

  /// Get a specific category by ID
  UnitCategory? getCategoryById(String categoryId) {
    return UnitCategories.getCategoryById(categoryId);
  }

  /// Get a specific unit by ID
  Unit? getUnitById(String unitId) {
    return UnitCategories.getUnitById(unitId);
  }

  /// Convert and return both result and formula
  ConversionResult performConversion({
    required double value,
    required Unit fromUnit,
    required Unit toUnit,
    int decimalPlaces = 4,
  }) {
    final result = convert(
      value: value,
      fromUnit: fromUnit,
      toUnit: toUnit,
    );

    final formula = getFormula(
      fromUnit: fromUnit,
      toUnit: toUnit,
    );

    return ConversionResult(
      inputValue: value,
      outputValue: result,
      fromUnit: fromUnit,
      toUnit: toUnit,
      formula: formula,
    );
  }

  /// Format the result with proper decimal places
  String formatResult(double value, int decimalPlaces) {
    if (value.isNaN || value.isInfinite) {
      return '—';
    }

    // Handle very large or very small numbers
    if (value.abs() >= 1e10 || (value.abs() < 1e-6 && value != 0)) {
      return value.toStringAsExponential(decimalPlaces);
    }

    final formatted = value.toStringAsFixed(decimalPlaces);

    // Remove trailing zeros after decimal point
    if (formatted.contains('.')) {
      String result = formatted.replaceAll(RegExp(r'0+$'), '');
      if (result.endsWith('.')) {
        result = result.substring(0, result.length - 1);
      }
      return result;
    }

    return formatted;
  }
}

/// Result of a conversion operation
class ConversionResult {
  final double inputValue;
  final double outputValue;
  final Unit fromUnit;
  final Unit toUnit;
  final String formula;

  const ConversionResult({
    required this.inputValue,
    required this.outputValue,
    required this.fromUnit,
    required this.toUnit,
    required this.formula,
  });

  /// Get formatted output string
  String getFormattedOutput(int decimalPlaces) {
    return ConversionService().formatResult(outputValue, decimalPlaces);
  }

  /// Get full conversion string (e.g., "100 m = 0.1 km")
  String getFullConversionString(int decimalPlaces) {
    final formattedInput = ConversionService().formatResult(inputValue, decimalPlaces);
    final formattedOutput = ConversionService().formatResult(outputValue, decimalPlaces);
    return '$formattedInput ${fromUnit.symbol} = $formattedOutput ${toUnit.symbol}';
  }
}
