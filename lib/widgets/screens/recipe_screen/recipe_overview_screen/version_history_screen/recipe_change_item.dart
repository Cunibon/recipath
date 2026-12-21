import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipath/data/grocery_data/grocery_data.dart';
import 'package:recipath/data/ingredient_data/ingredient_data.dart';
import 'package:recipath/data/recipe_data/recipe_change.dart';
import 'package:recipath/data/recipe_step_data/recipe_step_data.dart';
import 'package:recipath/data/unit_enum.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/widgets/providers/double_number_format_notifier.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/recipe_change_entry.dart';

class RecipeChangeItem extends ConsumerWidget {
  const RecipeChangeItem({
    required this.change,
    required this.groceryMap,
    super.key,
  });

  final RecipeChange change;
  final IMap<String, GroceryData> groceryMap;

  static String formatOptional(int? value, {String suffix = ""}) =>
      value == null ? "–" : "$value$suffix";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localization = AppLocalizations.of(context)!;
    final unitLocalized = localizeUnits(localization);
    final doubleNumberFormat = ref.watch(doubleNumberFormatProvider);

    return switch (change) {
      TitleChanged(:final before, :final after) => RecipeChangeEntry(
        title: localization.titleChanged,
        before: before,
        after: after,
      ),
      ServingsChanged(:final before, :final after) => RecipeChangeEntry(
        title: localization.servingsChanged,
        before: formatOptional(before),
        after: formatOptional(after),
      ),
      ImageChanged() => RecipeChangeEntry(title: localization.imageChanged),
      StepAdded(:final stepNumber, :final step) => RecipeChangeEntry(
        title: localization.stepAdded(stepNumber),
        after: step.toReadable(
          groceries: groceryMap,
          unitLocalized: unitLocalized,
          doubleNumberFormat: doubleNumberFormat,
        ),
      ),
      StepRemoved(:final stepNumber, :final step) => RecipeChangeEntry(
        title: localization.stepRemoved(stepNumber),
        before: step.toReadable(
          groceries: groceryMap,
          unitLocalized: unitLocalized,
          doubleNumberFormat: doubleNumberFormat,
        ),
      ),
      StepDescriptionChanged(:final stepNumber, :final before, :final after) =>
        RecipeChangeEntry(
          title: localization.stepDescriptionChanged(stepNumber),
          before: before,
          after: after,
        ),
      StepDurationChanged(:final stepNumber, :final before, :final after) =>
        RecipeChangeEntry(
          title: localization.stepDurationChanged(stepNumber),
          before: formatOptional(before, suffix: "min"),
          after: formatOptional(after, suffix: "min"),
        ),
      IngredientAdded(:final stepNumber, :final ingredient) =>
        RecipeChangeEntry(
          title: localization.ingredientAdded(stepNumber),
          after: ingredient.toReadable(
            grocery: groceryMap[ingredient.groceryId]!,
            unitLocalized: unitLocalized,
            doubleNumberFormat: doubleNumberFormat,
          ),
        ),
      IngredientRemoved(:final stepNumber, :final ingredient) =>
        RecipeChangeEntry(
          title: localization.ingredientRemoved(stepNumber),
          before: ingredient.toReadable(
            grocery: groceryMap[ingredient.groceryId]!,
            unitLocalized: unitLocalized,
            doubleNumberFormat: doubleNumberFormat,
          ),
        ),
      IngredientAmountChanged(:final stepNumber, :final before, :final after) =>
        RecipeChangeEntry(
          title: localization.ingredientAmountChanged(stepNumber),
          before: before.toReadable(
            grocery: groceryMap[before.groceryId]!,
            unitLocalized: unitLocalized,
            doubleNumberFormat: doubleNumberFormat,
          ),
          after: after.toReadable(
            grocery: groceryMap[after.groceryId]!,
            unitLocalized: unitLocalized,
            doubleNumberFormat: doubleNumberFormat,
          ),
        ),
    };
  }
}
