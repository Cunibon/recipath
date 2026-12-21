import 'package:recipath/helper/date_time_extension.dart';
import 'package:recipath/repos/recipe/full_recipe_repo_notifier.dart';
import 'package:recipath/repos/recipe_shopping/recipe_shopping_repo_notifier.dart';
import 'package:recipath/widgets/screens/grocery_screen/providers/grocery_notifier.dart';
import 'package:recipath/widgets/screens/history_screen/data/history_data.dart';
import 'package:recipath/widgets/screens/history_screen/data/history_screen_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recipe_item_shopping_screen_notifier.g.dart';

@riverpod
Future<HistoryScreenData> recipeItemShoppingScreenNotifier(
  Ref ref,
  String id,
) async {
  final recipeMap = await ref.watch(fullRecipeRepoProvider).get();
  final recipeShoppingList = await ref
      .watch(recipeShoppingRepoProvider)
      .getForId(id);

  final groupedEntries = <DateTime, List<HistoryData>>{};

  for (final shopping in recipeShoppingList.values) {
    final date = shopping.date;
    final currentList = groupedEntries.putIfAbsent(date.toDate(), () => []);

    currentList.add(
      HistoryData(
        startDate: shopping.date,
        recipeData: recipeMap[shopping.recipeId]!,
      ),
    );
  }

  final groceryMap = await ref.watch(groceryProvider.future);

  return HistoryScreenData(
    groupedHistoryData: groupedEntries,
    groceryMap: groceryMap,
  );
}
