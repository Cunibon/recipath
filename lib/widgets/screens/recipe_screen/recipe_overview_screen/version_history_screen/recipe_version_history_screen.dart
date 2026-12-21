import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipath/common.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/widgets/generic/cached_async_value_wrapper.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/providers/recipe_version_history_screen_notifier.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/recipe_version_item.dart';

class RecipeVersionHistoryScreen extends ConsumerWidget {
  const RecipeVersionHistoryScreen({required this.recipeId, super.key});
  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localization = AppLocalizations.of(context)!;

    final asyncData = ref.watch(recipeVersionHistoryScreenProvider(recipeId));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          localization.versionHistory,
          style: TextTheme.of(context).titleLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: CachedAsyncValueWrapper(
          asyncState: asyncData,
          builder: (data) => ListView.builder(
            padding: edgeInsetsWithBottomPadding(context: context),
            itemCount: data.versions.length,
            itemBuilder: (context, index) => RecipeVersionItem(
              version: data.versions[index],
              groceryMap: data.groceryMap,
            ),
          ),
        ),
      ),
    );
  }
}
