import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipath/application_constants.dart';
import 'package:recipath/data/grocery_data/grocery_data.dart';
import 'package:recipath/data/recipe_data/recipe_change.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/root_routes.dart';
import 'package:recipath/widgets/generic/expandable_text.dart';
import 'package:recipath/widgets/screens/recipe_screen/compact_recipe_item_content.dart';
import 'package:recipath/widgets/screens/recipe_screen/dialogs/make_copy_dialog.dart';
import 'package:recipath/widgets/screens/recipe_screen/providers/save_recipe_copy_mutation.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/data/recipe_version_data.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/recipe_change_item.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/recipe_step_change_group.dart';

class RecipeVersionItem extends ConsumerWidget {
  const RecipeVersionItem({
    required this.version,
    required this.groceryMap,
    super.key,
  });

  final RecipeVersionData version;
  final IMap<String, GroceryData> groceryMap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localization = AppLocalizations.of(context)!;
    final recipe = version.recipeData;
    final changes = version.changes;
    final versionText = Text(
      "${localization.version} ${version.versionNumber}",
    );

    return GestureDetector(
      onTap: () async {
        final goRouter = GoRouter.of(context);

        final result = await showDialog<bool>(
          context: context,
          builder: (context) => MakeCopyDialog(),
        );

        if (result == true) {
          final newData = await saveRecipeCopyMutation.run(ref, recipe);

          goRouter.go(
            '${RootRoutes.recipeRoute.path}/recipeOverview/${newData.id}',
          );
        }
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: changes == null
                ? [
                    CompactRecipeItemContent(
                      recipeData: recipe,
                      servings: recipe.servings,
                      groceryMap: groceryMap,
                      trailingTitle: versionText,
                    ),
                    for (var i = 0; i < recipe.steps.length; i++) ...[
                      Divider(),
                      Text(
                        "${localization.step} ${i + 1}",
                        style: TextTheme.of(context).titleSmall,
                      ),
                      ExpandableText(
                        recipe.steps[i].description,
                        maxLength: maxCollapsedTextLength,
                        showMoreLabel: localization.showMore,
                        showLessLabel: localization.showLess,
                      ),
                    ],
                  ]
                : [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            recipe.title,
                            style: TextTheme.of(context).titleMedium,
                          ),
                        ),
                        versionText,
                      ],
                    ),
                    if (changes.isEmpty) ...[
                      Divider(),
                      Text(localization.noVisibleChanges),
                    ],
                    for (final group in changes.groupByStep()) ...[
                      Divider(),
                      if (group.first case StepChange(:final stepNumber))
                        RecipeStepChangeGroup(
                          stepNumber: stepNumber,
                          changes: group,
                          groceryMap: groceryMap,
                        )
                      else
                        RecipeChangeItem(
                          change: group.single,
                          groceryMap: groceryMap,
                        ),
                    ],
                  ],
          ),
        ),
      ),
    );
  }
}
