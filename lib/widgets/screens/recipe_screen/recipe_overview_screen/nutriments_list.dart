import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipath/data/grocery_data/grocery_data.dart';
import 'package:recipath/data/ingredient_data/ingredient_data.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/widgets/providers/double_number_format_notifier.dart';
import 'package:recipath/widgets/screens/dashboard_screen/charts/kcal_chart/providers/nutriment_enum.dart';
import 'package:recipath/widgets/screens/grocery_screen/providers/grocery_notifier.dart';

class NutrimentsList extends ConsumerWidget {
  const NutrimentsList({required this.ingredients, this.servings, super.key});

  final IList<IngredientData> ingredients;
  final int? servings;

  static Map<Nutriments, double> aggregateNutriments(
    IList<IngredientData> ingredients,
    IMap<String, GroceryData> groceryMap,
  ) {
    final Map<Nutriments, double> aggregatedNutriments = {};

    for (final ingredient in ingredients) {
      final grocery = groceryMap[ingredient.groceryId]!;

      final gramValue = grocery.convertToGram(
        ingredient.amount,
        ingredient.unit,
      );

      final additiveValue = gramValue / 100;

      final nutrients = grocery.getNutrients();

      for (final entry in nutrients.entries) {
        if (entry.value == null) continue;

        final currentValue = aggregatedNutriments.putIfAbsent(
          entry.key,
          () => 0,
        );

        aggregatedNutriments[entry.key] =
            currentValue + additiveValue * entry.value!;
      }
    }

    return aggregatedNutriments;
  }

  static String buildString({
    required AppLocalizations localization,
    required NumberFormat doubleNumberFormat,
    required Map<Nutriments, double> aggregatedNutriments,
    required int? servings,
  }) {
    final localizedNutriments = localizeNutriments(localization);

    final nutrimentBuffer = StringBuffer();

    nutrimentBuffer.writeln("${localization.nutriments}:");

    for (final entry in aggregatedNutriments.entries) {
      nutrimentBuffer.writeln(
        "● ${localizedNutriments[entry.key]}: ${doubleNumberFormat.format(entry.value)}",
      );
    }

    if (servings != null) {
      nutrimentBuffer.writeln("\n${localization.perServing}:");

      for (final entry in aggregatedNutriments.entries) {
        nutrimentBuffer.writeln(
          "● ${localizedNutriments[entry.key]}: ${doubleNumberFormat.format(entry.value / servings)}",
        );
      }
    }

    return nutrimentBuffer.toString().trimRight();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localization = AppLocalizations.of(context)!;
    final doubleNumberFormat = ref.watch(doubleNumberFormatProvider);

    final groceryMap = ref.watch(groceryProvider).value!;

    final Map<Nutriments, double> aggregatedNutriments = aggregateNutriments(
      ingredients,
      groceryMap,
    );

    return Text(
      buildString(
        localization: localization,
        doubleNumberFormat: doubleNumberFormat,
        aggregatedNutriments: aggregatedNutriments,
        servings: servings,
      ),
    );
  }
}
