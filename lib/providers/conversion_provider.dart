import 'package:flutter/material.dart';
import '../models/unit.dart';
import '../models/unit_category.dart';
import '../services/conversion_service.dart';

/// Provider for managing conversion state
class ConversionProvider extends ChangeNotifier {
  final ConversionService _conversionService = ConversionService();

  // Current category
  UnitCategory? _category;

  // Selected units
  Unit? _fromUnit;
  Unit? _toUnit;

  // Input and result values
  String _inputText = '';
  double? _result;
  String _formula = '';

  // History of conversions (optional feature)
  final List<ConversionResult> _history = [];
  static const int _maxHistoryItems = 20;

  // Getters
  UnitCategory? get category => _category;
  Unit? get fromUnit => _fromUnit;
  Unit? get toUnit => _toUnit;
  String get inputText => _inputText;
  double? get result => _result;
  String get formula => _formula;
  List<ConversionResult> get history => List.unmodifiable(_history);

  double? get inputValue => double.tryParse(_inputText);

  bool get canConvert =>
    _fromUnit != null &&
    _toUnit != null &&
    inputValue != null;

  /// Set the current category and initialize units
  void setCategory(UnitCategory category) {
    _category = category;
    // Default to first two units
    if (category.units.isNotEmpty) {
      _fromUnit = category.units.first;
      _toUnit = category.units.length > 1
          ? category.units[1]
          : category.units.first;
    }
    _inputText = '';
    _result = null;
    _formula = '';
    notifyListeners();
  }

  /// Set the source unit
  void setFromUnit(Unit unit) {
    _fromUnit = unit;
    _performConversion();
    notifyListeners();
  }

  /// Set the target unit
  void setToUnit(Unit unit) {
    _toUnit = unit;
    _performConversion();
    notifyListeners();
  }

  /// Set the input text value
  void setInputText(String text) {
    _inputText = text;
    _performConversion();
    notifyListeners();
  }

  /// Swap source and target units
  void swapUnits() {
    if (_fromUnit != null && _toUnit != null) {
      final temp = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = temp;
      _performConversion();
      notifyListeners();
    }
  }

  /// Clear the current conversion
  void clear() {
    _inputText = '';
    _result = null;
    _formula = '';
    notifyListeners();
  }

  /// Perform the conversion calculation
  void _performConversion() {
    final input = inputValue;

    if (input == null || _fromUnit == null || _toUnit == null) {
      _result = null;
      _formula = '';
      return;
    }

    final conversionResult = _conversionService.performConversion(
      value: input,
      fromUnit: _fromUnit!,
      toUnit: _toUnit!,
    );

    _result = conversionResult.outputValue;
    _formula = conversionResult.formula;
  }

  /// Add current conversion to history
  void addToHistory() {
    if (_result != null && _fromUnit != null && _toUnit != null) {
      final conversionResult = ConversionResult(
        inputValue: inputValue!,
        outputValue: _result!,
        fromUnit: _fromUnit!,
        toUnit: _toUnit!,
        formula: _formula,
      );

      _history.insert(0, conversionResult);

      // Limit history size
      if (_history.length > _maxHistoryItems) {
        _history.removeLast();
      }

      notifyListeners();
    }
  }

  /// Clear conversion history
  void clearHistory() {
    _history.clear();
    notifyListeners();
  }

  /// Get formatted result string
  String getFormattedResult(int decimalPlaces) {
    if (_result == null) return '—';
    return _conversionService.formatResult(_result!, decimalPlaces);
  }

  /// Get all available categories
  List<UnitCategory> get allCategories => _conversionService.categories;

  /// Quick convert without changing state (for preview)
  double? quickConvert(double value, Unit from, Unit to) {
    try {
      return _conversionService.convert(
        value: value,
        fromUnit: from,
        toUnit: to,
      );
    } catch (e) {
      return null;
    }
  }
}
