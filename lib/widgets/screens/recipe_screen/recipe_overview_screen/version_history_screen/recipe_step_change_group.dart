import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipath/data/grocery_data/grocery_data.dart';
import 'package:recipath/data/recipe_data/recipe_change.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/recipe_change_item.dart';

class RecipeStepChangeGroup extends StatelessWidget {
  const RecipeStepChangeGroup({
    required this.stepNumber,
    required this.changes,
    required this.groceryMap,
    super.key,
  });

  final int stepNumber;
  final List<RecipeChange> changes;
  final IMap<String, GroceryData> groceryMap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          "${AppLocalizations.of(context)!.step} $stepNumber",
          style: TextTheme.of(context).titleMedium,
        ),
        for (final change in changes)
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: RecipeChangeItem(change: change, groceryMap: groceryMap),
          ),
      ],
    );
  }
}
