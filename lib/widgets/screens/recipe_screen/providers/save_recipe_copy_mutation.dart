import 'package:bound_mutation/bound_mutation.dart';
import 'package:recipath/application/recipe_modifier/recipe_modifier_notifier.dart';
import 'package:recipath/application/recipe_tag_modifier/recipe_tag_modifier_notifier.dart';
import 'package:recipath/data/recipe_data/recipe_data.dart';
import 'package:recipath/data/recipe_tag_data/recipe_tag_data.dart';
import 'package:recipath/providers/app_localizations_notifier.dart';
import 'package:recipath/widgets/screens/recipe_screen/providers/tags_per_recipe_notifier.dart';

final saveRecipeCopyMutation = BoundMutation<RecipeData, RecipeData>((
  tsx,
  data,
) async {
  final localization = tsx.get(appLocalizationsProvider);
  final tagsPerRecipe = await tsx.get(tagsPerRecipeProvider.future);

  final newData = data.copyWithNewId().copyWith(
    title: "${data.title} (${localization.copy})",
    archived: false,
  );

  await tsx.get(recipeModifierProvider).add(newData);

  final tagModifier = tsx.get(recipeTagModifierProvider);
  for (final tag in tagsPerRecipe[data.id] ?? const {}) {
    await tagModifier.add(RecipeTagData(recipeId: newData.id, tagId: tag.id));
  }

  return newData;
});
