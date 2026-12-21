import 'package:go_router/go_router.dart';
import 'package:recipath/application_constants.dart';
import 'package:recipath/widgets/screens/grocery_screen/grocery_routes.dart';
import 'package:recipath/widgets/screens/recipe_screen/create_recipe_screen/create_recipe_screen.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/cooking_history_screen/recipe_item_history_screen.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/shopping_history_screen/recipe_item_shopping_screen.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/recipe_overview_screen.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/recipe_version_history_screen.dart';

abstract class RecipeRoutes {
  static GoRoute recipeOverview = GoRoute(
    path: "recipeOverview/:recipeId",
    builder: (context, state) =>
        RecipeOverviewScreen(recipeId: state.pathParameters["recipeId"]!),
    routes: [createRecipe, cookingHistory, shoppingHistory, versionHistory],
  );

  static GoRoute cookingHistory = GoRoute(
    path: "cookingHistory",
    builder: (context, state) =>
        RecipeItemHistoryScreen(recipeId: state.pathParameters["recipeId"]!),
  );

  static GoRoute shoppingHistory = GoRoute(
    path: "shoppingHistory",
    builder: (context, state) =>
        RecipeItemShoppingScreen(recipeId: state.pathParameters["recipeId"]!),
  );

  static GoRoute versionHistory = GoRoute(
    path: "versionHistory",
    builder: (context, state) =>
        RecipeVersionHistoryScreen(recipeId: state.pathParameters["recipeId"]!),
  );

  static GoRoute createRecipe = GoRoute(
    path: "createRecipe",
    builder: (context, state) =>
        CreateRecipeScreen(recipeId: state.uri.queryParameters[idParameter]),
    routes: [GroceryRoutes.createGrocery, GroceryRoutes.scanGrocery],
  );
}
