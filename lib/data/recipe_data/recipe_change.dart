import 'package:recipath/data/ingredient_data/ingredient_data.dart';
import 'package:recipath/data/recipe_step_data/recipe_step_data.dart';

sealed class RecipeChange {
  const RecipeChange();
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

class StepDescriptionChanged extends RecipeChange {
  const StepDescriptionChanged({
    required this.stepNumber,
    required this.before,
    required this.after,
  });

  final int stepNumber;
  final String before;
  final String after;
}

class StepDurationChanged extends RecipeChange {
  const StepDurationChanged({
    required this.stepNumber,
    required this.before,
    required this.after,
  });

  final int stepNumber;
  final int? before;
  final int? after;
}

class IngredientAdded extends RecipeChange {
  const IngredientAdded({required this.stepNumber, required this.ingredient});

  final int stepNumber;
  final IngredientData ingredient;
}

class IngredientRemoved extends RecipeChange {
  const IngredientRemoved({required this.stepNumber, required this.ingredient});

  final int stepNumber;
  final IngredientData ingredient;
}

class IngredientAmountChanged extends RecipeChange {
  const IngredientAmountChanged({
    required this.stepNumber,
    required this.before,
    required this.after,
  });

  final int stepNumber;
  final IngredientData before;
  final IngredientData after;
}
