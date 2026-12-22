import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:recipath/data/recipe_data/recipe_change.dart';
import 'package:recipath/data/recipe_data/recipe_data.dart';

class RecipeVersionData {
  RecipeVersionData({
    required this.recipeData,
    required this.versionNumber,
    this.changes,
  });

  final RecipeData recipeData;
  final int versionNumber;
  final IList<RecipeChange>? changes;
}
