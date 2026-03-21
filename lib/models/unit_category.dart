import 'package:flutter/material.dart';
import 'unit.dart';

/// Represents a category of units (e.g., Length, Weight, etc.)
class UnitCategory {
  final String id;
  final String nameKey;
  final IconData icon;
  final Color color;
  final List<Unit> units;
  final String baseUnitId; // The base unit for this category

  const UnitCategory({
    required this.id,
    required this.nameKey,
    required this.icon,
    required this.color,
    required this.units,
    required this.baseUnitId,
  });

  Unit get baseUnit => units.firstWhere((u) => u.id == baseUnitId);
}

/// All available unit categories with their units
class UnitCategories {
  static final List<UnitCategory> categories = [
    // ==================== LENGTH ====================
    // Base unit: Meter (m)
    UnitCategory(
      id: 'length',
      nameKey: 'length',
      icon: Icons.straighten,
      color: Colors.blue,
      baseUnitId: 'meter',
      units: const [
        // Metric
        Unit(id: 'meter', nameKey: 'meter', symbol: 'm', toBase: 1),
        Unit(id: 'kilometer', nameKey: 'kilometer', symbol: 'km', toBase: 1000),
        Unit(
          id: 'centimeter',
          nameKey: 'centimeter',
          symbol: 'cm',
          toBase: 0.01,
        ),
        Unit(
          id: 'millimeter',
          nameKey: 'millimeter',
          symbol: 'mm',
          toBase: 0.001,
        ),
        // Imperial
        Unit(id: 'mile', nameKey: 'mile', symbol: 'mi', toBase: 1609.344),
        Unit(id: 'yard', nameKey: 'yard', symbol: 'yd', toBase: 0.9144),
        Unit(id: 'foot', nameKey: 'foot', symbol: 'ft', toBase: 0.3048),
        Unit(id: 'inch', nameKey: 'inch', symbol: 'in', toBase: 0.0254),
      ],
    ),

    // ==================== WEIGHT/MASS ====================
    // Base unit: Kilogram (kg)
    UnitCategory(
      id: 'weight',
      nameKey: 'weight',
      icon: Icons.fitness_center,
      color: Colors.green,
      baseUnitId: 'kilogram',
      units: const [
        // Metric
        Unit(id: 'kilogram', nameKey: 'kilogram', symbol: 'kg', toBase: 1),
        Unit(id: 'gram', nameKey: 'gram', symbol: 'g', toBase: 0.001),
        Unit(
          id: 'milligram',
          nameKey: 'milligram',
          symbol: 'mg',
          toBase: 0.000001,
        ),
        Unit(
          id: 'ton',
          nameKey: 'ton',
          symbol: 't',
          toBase: 1000,
        ), // Metric ton
        // Imperial
        Unit(
          id: 'pound',
          nameKey: 'pound',
          symbol: 'lb',
          toBase: 0.45359237,
        ), // Exact definition
        Unit(
          id: 'ounce',
          nameKey: 'ounce',
          symbol: 'oz',
          toBase: 0.028349523125,
        ), // 1/16 pound
      ],
    ),

    // ==================== TEMPERATURE ====================
    // Special handling - not factor-based
    UnitCategory(
      id: 'temperature',
      nameKey: 'temperature',
      icon: Icons.thermostat,
      color: Colors.orange,
      baseUnitId: 'celsius',
      units: const [
        Unit(
          id: 'celsius',
          nameKey: 'celsius',
          symbol: '°C',
          toBase: 1,
          isTemperature: true,
        ),
        Unit(
          id: 'fahrenheit',
          nameKey: 'fahrenheit',
          symbol: '°F',
          toBase: 1,
          isTemperature: true,
        ),
        Unit(
          id: 'kelvin',
          nameKey: 'kelvin',
          symbol: 'K',
          toBase: 1,
          isTemperature: true,
        ),
      ],
    ),

    // ==================== AREA ====================
    // Base unit: Square Meter (m²)
    UnitCategory(
      id: 'area',
      nameKey: 'area',
      icon: Icons.square_foot,
      color: Colors.purple,
      baseUnitId: 'squareMeter',
      units: const [
        // Metric
        Unit(
          id: 'squareMeter',
          nameKey: 'squareMeter',
          symbol: 'm²',
          toBase: 1,
        ),
        Unit(
          id: 'squareCentimeter',
          nameKey: 'squareCentimeter',
          symbol: 'cm²',
          toBase: 0.0001,
        ),
        Unit(
          id: 'squareKilometer',
          nameKey: 'squareKilometer',
          symbol: 'km²',
          toBase: 1000000,
        ),
        Unit(id: 'hectare', nameKey: 'hectare', symbol: 'ha', toBase: 10000),
        // Imperial
        Unit(
          id: 'squareFoot',
          nameKey: 'squareFoot',
          symbol: 'ft²',
          toBase: 0.09290304,
        ), // Exact: 0.3048²
        Unit(
          id: 'squareYard',
          nameKey: 'squareYard',
          symbol: 'yd²',
          toBase: 0.83612736,
        ), // Exact: 0.9144²
        Unit(
          id: 'squareInch',
          nameKey: 'squareInch',
          symbol: 'in²',
          toBase: 0.00064516,
        ), // Exact: 0.0254²
        Unit(
          id: 'acre',
          nameKey: 'acre',
          symbol: 'ac',
          toBase: 4046.8564224,
        ), // Exact: 43560 ft²
      ],
    ),

    // ==================== VOLUME ====================
    // Base unit: Liter (L)
    UnitCategory(
      id: 'volume',
      nameKey: 'volume',
      icon: Icons.local_drink,
      color: Colors.cyan,
      baseUnitId: 'liter',
      units: const [
        // Metric
        Unit(id: 'liter', nameKey: 'liter', symbol: 'L', toBase: 1),
        Unit(
          id: 'milliliter',
          nameKey: 'milliliter',
          symbol: 'mL',
          toBase: 0.001,
        ),
        Unit(
          id: 'cubicMeter',
          nameKey: 'cubicMeter',
          symbol: 'm³',
          toBase: 1000,
        ),
        Unit(
          id: 'cubicCentimeter',
          nameKey: 'cubicCentimeter',
          symbol: 'cm³',
          toBase: 0.001,
        ),
        // US Customary
        Unit(
          id: 'gallon',
          nameKey: 'gallon',
          symbol: 'gal',
          toBase: 3.785411784,
        ), // US gallon exact
        Unit(
          id: 'quart',
          nameKey: 'quart',
          symbol: 'qt',
          toBase: 0.946352946,
        ), // 1/4 gallon
        Unit(
          id: 'pint',
          nameKey: 'pint',
          symbol: 'pt',
          toBase: 0.473176473,
        ), // 1/8 gallon
        Unit(
          id: 'cup',
          nameKey: 'cup',
          symbol: 'cup',
          toBase: 0.2365882365,
        ), // 1/16 gallon
        Unit(
          id: 'fluidOunce',
          nameKey: 'fluidOunce',
          symbol: 'fl oz',
          toBase: 0.0295735295625,
        ), // 1/128 gallon
      ],
    ),

    // ==================== SPEED ====================
    // Base unit: Meter per Second (m/s)
    UnitCategory(
      id: 'speed',
      nameKey: 'speed',
      icon: Icons.speed,
      color: Colors.red,
      baseUnitId: 'meterPerSecond',
      units: const [
        Unit(
          id: 'meterPerSecond',
          nameKey: 'meterPerSecond',
          symbol: 'm/s',
          toBase: 1,
        ),
        Unit(
          id: 'kilometerPerHour',
          nameKey: 'kilometerPerHour',
          symbol: 'km/h',
          toBase: 0.27777777777778,
        ), // 1000/3600
        Unit(
          id: 'milePerHour',
          nameKey: 'milePerHour',
          symbol: 'mph',
          toBase: 0.44704,
        ), // Exact: 1609.344/3600
        Unit(
          id: 'knot',
          nameKey: 'knot',
          symbol: 'kn',
          toBase: 0.51444444444444,
        ), // 1852/3600 (nautical mile/hour)
        Unit(
          id: 'footPerSecond',
          nameKey: 'footPerSecond',
          symbol: 'ft/s',
          toBase: 0.3048,
        ), // Exact
      ],
    ),

    // ==================== TIME ====================
    // Base unit: Second (s)
    UnitCategory(
      id: 'time',
      nameKey: 'time',
      icon: Icons.schedule,
      color: Colors.pink,
      baseUnitId: 'second',
      units: const [
        Unit(id: 'second', nameKey: 'second', symbol: 's', toBase: 1),
        Unit(
          id: 'millisecond',
          nameKey: 'millisecond',
          symbol: 'ms',
          toBase: 0.001,
        ),
        Unit(id: 'minute', nameKey: 'minute', symbol: 'min', toBase: 60),
        Unit(id: 'hour', nameKey: 'hour', symbol: 'h', toBase: 3600),
        Unit(id: 'day', nameKey: 'day', symbol: 'd', toBase: 86400),
        Unit(id: 'week', nameKey: 'week', symbol: 'wk', toBase: 604800),
        Unit(
          id: 'month',
          nameKey: 'month',
          symbol: 'mo',
          toBase: 2629746,
        ), // Average month (365.2425/12 days)
        Unit(
          id: 'year',
          nameKey: 'year',
          symbol: 'yr',
          toBase: 31556952,
        ), // Average year (365.2425 days)
      ],
    ),

    // ==================== DIGITAL DATA ====================
    // Base unit: Byte (B)
    UnitCategory(
      id: 'data',
      nameKey: 'data',
      icon: Icons.storage,
      color: Colors.blueGrey,
      baseUnitId: 'byte',
      units: const [
        Unit(id: 'bit', nameKey: 'bit', symbol: 'b', toBase: 0.125), // 1/8 byte
        Unit(id: 'byte', nameKey: 'byte', symbol: 'B', toBase: 1),
        // Binary (IEC) - powers of 1024
        Unit(
          id: 'kilobyte',
          nameKey: 'kilobyte',
          symbol: 'KB',
          toBase: 1024,
        ), // 2^10
        Unit(
          id: 'megabyte',
          nameKey: 'megabyte',
          symbol: 'MB',
          toBase: 1048576,
        ), // 2^20
        Unit(
          id: 'gigabyte',
          nameKey: 'gigabyte',
          symbol: 'GB',
          toBase: 1073741824,
        ), // 2^30
        Unit(
          id: 'terabyte',
          nameKey: 'terabyte',
          symbol: 'TB',
          toBase: 1099511627776,
        ), // 2^40
        Unit(
          id: 'petabyte',
          nameKey: 'petabyte',
          symbol: 'PB',
          toBase: 1125899906842624,
        ), // 2^50
      ],
    ),
  ];

  /// Get a category by its ID
  static UnitCategory? getCategoryById(String id) {
    try {
      return categories.firstWhere((cat) => cat.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get a unit by its ID across all categories
  static Unit? getUnitById(String unitId) {
    for (final category in categories) {
      try {
        return category.units.firstWhere((u) => u.id == unitId);
      } catch (_) {
        continue;
      }
    }
    return null;
  }
}
