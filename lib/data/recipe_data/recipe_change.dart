import 'package:recipath/data/ingredient_data/ingredient_data.dart';
import 'package:recipath/data/recipe_step_data/recipe_step_data.dart';

sealed class RecipeChange {
  const RecipeChange();
}

sealed class StepChange extends RecipeChange {
  const StepChange({required this.stepNumber});

  final int stepNumber;
}

class TitleChanged extends RecipeChange {
  const TitleChanged({required this.before, required this.after});

  final String before;
  final String after;
}

class ServingsChanged extends RecipeChange {
  const ServingsChanged({required this.before, required this.after});

  final int? before;
  final int? after;
}

class ImageChanged extends RecipeChange {
  const ImageChanged();
}

class StepAdded extends RecipeChange {
  const StepAdded({required this.stepNumber, required this.step});

  final int stepNumber;
  final RecipeStepData step;
}

class StepRemoved extends RecipeChange {
  const StepRemoved({required this.stepNumber, required this.step});

  final int stepNumber;
  final RecipeStepData step;
}

class StepDescriptionChanged extends StepChange {
  const StepDescriptionChanged({
    required super.stepNumber,
    required this.before,
    required this.after,
  });

  final String before;
  final String after;
}

class StepDurationChanged extends StepChange {
  const StepDurationChanged({
    required super.stepNumber,
    required this.before,
    required this.after,
  });

  final int? before;
  final int? after;
}

class IngredientAdded extends StepChange {
  const IngredientAdded({required super.stepNumber, required this.ingredient});

  final IngredientData ingredient;
}

class IngredientRemoved extends StepChange {
  const IngredientRemoved({
    required super.stepNumber,
    required this.ingredient,
  });

  final IngredientData ingredient;
}

class IngredientAmountChanged extends StepChange {
  const IngredientAmountChanged({
    required super.stepNumber,
    required this.before,
    required this.after,
  });

  final IngredientData before;
  final IngredientData after;
}

extension RecipeChangeGrouping on Iterable<RecipeChange> {
  List<List<RecipeChange>> groupByStep() {
    final groups = <List<RecipeChange>>[];

    for (final change in this) {
      final previous = groups.lastOrNull?.last;

      if (change is StepChange &&
          previous is StepChange &&
          previous.stepNumber == change.stepNumber) {
        groups.last.add(change);
      } else {
        groups.add([change]);
      }
    }

    return groups;
  }
}
