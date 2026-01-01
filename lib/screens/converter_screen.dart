import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../models/unit_category.dart';
import '../models/unit.dart';
import '../providers/settings_provider.dart';
import '../services/ad_service.dart';

class ConverterScreen extends StatefulWidget {
  final UnitCategory category;

  const ConverterScreen({super.key, required this.category});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController _inputController = TextEditingController();
  final AdService _adService = AdService();
  late Unit _fromUnit;
  late Unit _toUnit;
  double? _result;
  String _formula = '';

  @override
  void initState() {
    super.initState();
    _fromUnit = widget.category.units.first;
    _toUnit = widget.category.units.length > 1
        ? widget.category.units[1]
        : widget.category.units.first;
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  String _getUnitName(BuildContext context, String nameKey) {
    final l10n = AppLocalizations.of(context)!;
    final Map<String, String> unitNames = {
      'meter': l10n.meter,
      'kilometer': l10n.kilometer,
      'centimeter': l10n.centimeter,
      'millimeter': l10n.millimeter,
      'mile': l10n.mile,
      'yard': l10n.yard,
      'foot': l10n.foot,
      'inch': l10n.inch,
      'kilogram': l10n.kilogram,
      'gram': l10n.gram,
      'milligram': l10n.milligram,
      'pound': l10n.pound,
      'ounce': l10n.ounce,
      'ton': l10n.ton,
      'celsius': l10n.celsius,
      'fahrenheit': l10n.fahrenheit,
      'kelvin': l10n.kelvin,
      'squareMeter': l10n.squareMeter,
      'squareKilometer': l10n.squareKilometer,
      'squareFoot': l10n.squareFoot,
      'squareYard': l10n.squareYard,
      'acre': l10n.acre,
      'hectare': l10n.hectare,
      'liter': l10n.liter,
      'milliliter': l10n.milliliter,
      'cubicMeter': l10n.cubicMeter,
      'gallon': l10n.gallon,
      'quart': l10n.quart,
      'pint': l10n.pint,
      'cup': l10n.cup,
      'meterPerSecond': l10n.meterPerSecond,
      'kilometerPerHour': l10n.kilometerPerHour,
      'milePerHour': l10n.milePerHour,
      'knot': l10n.knot,
      'footPerSecond': l10n.footPerSecond,
      'second': l10n.second,
      'minute': l10n.minute,
      'hour': l10n.hour,
      'day': l10n.day,
      'week': l10n.week,
      'month': l10n.month,
      'year': l10n.year,
      'bit': l10n.bit,
      'byte': l10n.byte,
      'kilobyte': l10n.kilobyte,
      'megabyte': l10n.megabyte,
      'gigabyte': l10n.gigabyte,
      'terabyte': l10n.terabyte,
      'petabyte': l10n.petabyte,
    };
    return unitNames[nameKey] ?? nameKey;
  }

  String _getCategoryName(BuildContext context, String nameKey) {
    final l10n = AppLocalizations.of(context)!;
    switch (nameKey) {
      case 'length':
        return l10n.length;
      case 'weight':
        return l10n.weight;
      case 'temperature':
        return l10n.temperature;
      case 'area':
        return l10n.area;
      case 'volume':
        return l10n.volume;
      case 'speed':
        return l10n.speed;
      case 'time':
        return l10n.time;
      case 'data':
        return l10n.data;
      default:
        return nameKey;
    }
  }

  void _convert() {
    final input = double.tryParse(_inputController.text);
    if (input != null) {
      setState(() {
        _result = Unit.convert(value: input, from: _fromUnit, to: _toUnit);
        _formula = Unit.getFormula(_fromUnit, _toUnit);
      });
      // Record conversion for interstitial ad
      _adService.recordConversion();
    } else {
      setState(() {
        _result = null;
        _formula = '';
      });
    }
  }

  void _swapUnits() {
    setState(() {
      final temp = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = temp;
      _convert();
    });
  }

  void _copyResult() {
    if (_result != null) {
      final settings = context.read<SettingsProvider>();
      final formattedResult = _result!.toStringAsFixed(settings.decimalPlaces);
      Clipboard.setData(ClipboardData(text: formattedResult));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.copied),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();
    final categoryName = _getCategoryName(context, widget.category.nameKey);

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: widget.category.color.withOpacity(0.1),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.enterValue,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _inputController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        hintText: '0',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _inputController.clear();
                            setState(() {
                              _result = null;
                              _formula = '';
                            });
                          },
                        ),
                      ),
                      onChanged: (_) => _convert(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Unit Selection Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // From Unit
                    _UnitDropdown(
                      label: l10n.from,
                      value: _fromUnit,
                      units: widget.category.units,
                      getUnitName: (key) => _getUnitName(context, key),
                      onChanged: (unit) {
                        if (unit != null) {
                          setState(() {
                            _fromUnit = unit;
                            _convert();
                          });
                        }
                      },
                      color: widget.category.color,
                    ),
                    const SizedBox(height: 12),

                    // Swap Button
                    IconButton.filled(
                      onPressed: _swapUnits,
                      icon: const Icon(Icons.swap_vert),
                      style: IconButton.styleFrom(
                        backgroundColor: widget.category.color,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // To Unit
                    _UnitDropdown(
                      label: l10n.to,
                      value: _toUnit,
                      units: widget.category.units,
                      getUnitName: (key) => _getUnitName(context, key),
                      onChanged: (unit) {
                        if (unit != null) {
                          setState(() {
                            _toUnit = unit;
                            _convert();
                          });
                        }
                      },
                      color: widget.category.color,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Result Card
            Card(
              color: widget.category.color.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      l10n.result,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            _result != null
                                ? _result!.toStringAsFixed(settings.decimalPlaces)
                                : '—',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: widget.category.color,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        if (_result != null)
                          IconButton(
                            onPressed: _copyResult,
                            icon: const Icon(Icons.copy),
                            tooltip: l10n.copy,
                          ),
                      ],
                    ),
                    if (_result != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _toUnit.symbol,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: widget.category.color.withOpacity(0.7),
                            ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Formula Card
            if (_formula.isNotEmpty) ...[
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        l10n.formula,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _formula,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontFamily: 'monospace',
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _UnitDropdown extends StatelessWidget {
  final String label;
  final Unit value;
  final List<Unit> units;
  final String Function(String) getUnitName;
  final ValueChanged<Unit?> onChanged;
  final Color color;

  const _UnitDropdown({
    required this.label,
    required this.value,
    required this.units,
    required this.getUnitName,
    required this.onChanged,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<Unit>(
          value: value,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          items: units.map((unit) {
            return DropdownMenuItem(
              value: unit,
              child: Text('${getUnitName(unit.nameKey)} (${unit.symbol})'),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
