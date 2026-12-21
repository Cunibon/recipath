import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:recipath/data/grocery_data/grocery_data.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/data/recipe_version_data.dart';

class RecipeVersionHistoryScreenData {
  RecipeVersionHistoryScreenData({
    required this.versions,
    required this.groceryMap,
  });

  final IList<RecipeVersionData> versions;
  final IMap<String, GroceryData> groceryMap;
}
