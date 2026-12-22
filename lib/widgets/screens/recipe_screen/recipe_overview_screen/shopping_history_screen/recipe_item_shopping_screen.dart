import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/widgets/generic/cached_async_value_wrapper.dart';
import 'package:recipath/widgets/generic/empty_state.dart';
import 'package:recipath/widgets/screens/history_screen/history_screen_content.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/shopping_history_screen/providers/recipe_item_shopping_screen_notifier.dart';

class RecipeItemShoppingScreen extends ConsumerWidget {
  const RecipeItemShoppingScreen({required this.recipeId, super.key});
  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localization = AppLocalizations.of(context)!;

    final asyncData = ref.watch(recipeItemShoppingScreenProvider(recipeId));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          localization.shoppingHistory,
          style: TextTheme.of(context).titleLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: CachedAsyncValueWrapper(
          asyncState: asyncData,
          builder: (data) {
            if (data.groupedHistoryData.isEmpty) {
              return EmptyState(hint: localization.shopRecipeForDataHint);
            }

            return HistoryScreenContent(data: data);
          },
        ),
      ),
    );
  }
}
