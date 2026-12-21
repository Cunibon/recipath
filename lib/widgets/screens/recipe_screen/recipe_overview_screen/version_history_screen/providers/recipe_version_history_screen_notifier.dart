import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:recipath/data/recipe_data/recipe_data.dart';
import 'package:recipath/repos/recipe/full_recipe_repo_notifier.dart';
import 'package:recipath/widgets/screens/grocery_screen/providers/grocery_notifier.dart';
import 'package:recipath/data/recipe_data/recipe_data_diff.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/data/recipe_version_data.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/data/recipe_version_history_screen_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipe_version_history_screen_notifier.g.dart';

@riverpod
Future<RecipeVersionHistoryScreenData> recipeVersionHistoryScreenNotifier(
  Ref ref,
  String id,
) async {
  final recipeMap = await ref.watch(fullRecipeRepoProvider).get();

  final lineage = <RecipeData>[];
  RecipeData? current = recipeMap[id];
  while (current != null) {
    lineage.add(current);
    final parent = current.parent;
    current = parent == null ? null : recipeMap[parent];
  }

  final versions = [
    for (var i = 0; i < lineage.length; i++)
      RecipeVersionData(
        recipeData: lineage[i],
        versionNumber: lineage.length - i,
        changes: i + 1 < lineage.length
            ? lineage[i].diff(lineage[i + 1])
            : null,
      ),
  ];

  final groceryMap = await ref.watch(groceryProvider.future);

  return RecipeVersionHistoryScreenData(
    versions: versions.lock,
    groceryMap: groceryMap,
  );
}
