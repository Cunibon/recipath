import 'package:recipath/data/recipe_data/recipe_change.dart';
import 'package:recipath/data/recipe_step_data/recipe_step_data.dart';

extension RecipeStepDataDiff on RecipeStepData {
  List<RecipeChange> diff(RecipeStepData older, {required int stepNumber}) {
    final changes = <RecipeChange>[
      if (older.description != description)
        StepDescriptionChanged(
          stepNumber: stepNumber,
          before: older.description,
          after: description,
        ),
      if (older.minutes != minutes)
        StepDurationChanged(
          stepNumber: stepNumber,
          before: older.minutes,
          after: minutes,
        ),
    ];

    final remaining = older.ingredients.toList();
    for (final ingredient in ingredients) {
      final index = remaining.indexWhere(
        (candidate) =>
            candidate.groceryId == ingredient.groceryId &&
            candidate.unit == ingredient.unit,
      );

      if (index == -1) {
        changes.add(
          IngredientAdded(stepNumber: stepNumber, ingredient: ingredient),
        );
        continue;
      }

      final match = remaining.removeAt(index);
      if (match.amount != ingredient.amount) {
        changes.add(
          IngredientAmountChanged(
            stepNumber: stepNumber,
            before: match,
            after: ingredient,
          ),
        );
      }
    }

    for (final ingredient in remaining) {
      changes.add(
        IngredientRemoved(stepNumber: stepNumber, ingredient: ingredient),
      );
    }

    return changes;
  }
}
