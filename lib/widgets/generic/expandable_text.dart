import 'package:material_ui/material_ui.dart';

class ExpandableText extends StatefulWidget {
  const ExpandableText(
    this.text, {
    required this.maxLength,
    required this.showMoreLabel,
    required this.showLessLabel,
    this.style,
    super.key,
  });

  final String text;
  final int maxLength;
  final String showMoreLabel;
  final String showLessLabel;
  final TextStyle? style;

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final characters = widget.text.characters;

    if (characters.length <= widget.maxLength) {
      return Text(widget.text, style: widget.style);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          expanded
              ? widget.text
              : "${characters.take(widget.maxLength).toString().trimRight()}…",
          style: widget.style,
        ),
        TextButton(
          onPressed: () => setState(() => expanded = !expanded),
          child: Text(expanded ? widget.showLessLabel : widget.showMoreLabel),
        ),
      ],
    );
  }
}
