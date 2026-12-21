import 'package:bound_mutation/bound_mutation.dart';
import 'package:recipath/application/recipe_modifier/recipe_modifier_notifier.dart';
import 'package:recipath/application/recipe_tag_modifier/recipe_tag_modifier_notifier.dart';
import 'package:recipath/data/recipe_data/recipe_data.dart';
import 'package:recipath/data/recipe_tag_data/recipe_tag_data.dart';
import 'package:recipath/widgets/screens/recipe_screen/providers/tags_per_recipe_notifier.dart';
import 'package:recipath/widgets/screens/recipe_screen/providers/timer_notifier.dart';

class SaveRecipeInput {
  SaveRecipeInput({
    required this.initialData,
    required this.data,
    required this.isNew,
  });

  final RecipeData initialData;
  final RecipeData data;
  final bool isNew;
}

final saveRecipeMutation = BoundMutation<RecipeData?, SaveRecipeInput>((
  tsx,
  input,
) async {
  final initialData = input.initialData;
  final data = input.data;

  if (input.isNew ||
      initialData.steps.length == data.steps.length &&
          initialData.diffIngredients(data).isEmpty) {
    await tsx.get(recipeModifierProvider).add(data);
    return null;
  }

  if (data == initialData) return null;

  final newData = data.copyWithNewId();
  final tagsPerRecipe = await tsx.get(tagsPerRecipeProvider.future);

  await tsx
      .get(recipeModifierProvider)
      .replace(newData: newData, oldData: initialData);

  tsx
      .get(timerProvider.notifier)
      .moveTimer(newData: newData, oldData: initialData);

  final tagModifier = tsx.get(recipeTagModifierProvider);
  for (final tag in tagsPerRecipe[initialData.id] ?? const {}) {
    await tagModifier.add(RecipeTagData(recipeId: newData.id, tagId: tag.id));
  }

  return newData;
});
