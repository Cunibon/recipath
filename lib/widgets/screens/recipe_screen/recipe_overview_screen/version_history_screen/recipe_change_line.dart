import 'package:material_ui/material_ui.dart';
import 'package:recipath/application_constants.dart';
import 'package:recipath/l10n/app_localizations.dart';
import 'package:recipath/widgets/generic/expandable_text.dart';

class RecipeChangeLine extends StatelessWidget {
  const RecipeChangeLine({
    required this.text,
    required this.icon,
    required this.color,
    super.key,
  });

  final String text;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Icon(icon, color: color, size: 18),
        Expanded(
          child: ExpandableText(
            text,
            maxLength: maxCollapsedTextLength,
            showMoreLabel: localization.showMore,
            showLessLabel: localization.showLess,
          ),
        ),
      ],
    );
  }
}
