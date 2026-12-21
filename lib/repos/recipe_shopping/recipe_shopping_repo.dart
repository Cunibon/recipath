import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:recipath/data/recipe_shopping_data/recipe_shopping_data.dart';
import 'package:recipath/repos/abstract/local_repo.dart';

abstract class RecipeShoppingRepo extends LocalRepo<RecipeShoppingData> {
  RecipeShoppingRepo(super.db);

  Future<IMap<String, RecipeShoppingData>> getForId(String recipeId);
}
