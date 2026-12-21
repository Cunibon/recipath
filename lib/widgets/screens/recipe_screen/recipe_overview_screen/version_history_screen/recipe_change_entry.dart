import 'package:material_ui/material_ui.dart';
import 'package:recipath/widgets/screens/recipe_screen/recipe_overview_screen/version_history_screen/recipe_change_line.dart';

class RecipeChangeEntry extends StatelessWidget {
  const RecipeChangeEntry({
    required this.title,
    this.before,
    this.after,
    super.key,
  });

  final String title;
  final String? before;
  final String? after;

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(title, style: TextTheme.of(context).titleSmall),
        if (before != null)
          RecipeChangeLine(
            text: before!,
            icon: Icons.remove,
            color: colorScheme.error,
          ),
        if (after != null)
          RecipeChangeLine(
            text: after!,
            icon: Icons.add,
            color: colorScheme.primary,
          ),
      ],
    );
  }
}
