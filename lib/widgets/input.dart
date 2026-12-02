import 'package:material_ui/material_ui.dart';
import 'package:roll42/i18n/strings.g.dart';

class Input extends StatefulWidget {
  Input({
    super.key,
    required this.label,
    this.labelStyle,
    this.contentStyle,
    this.obscureText = false,
    this.showObscureToggle = false,
  });

  final String label;
  final TextStyle? labelStyle;
  final TextStyle? contentStyle;
  final bool obscureText;
  final bool showObscureToggle;

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  late bool isTextObscured = widget.obscureText;

  void _toggleObscured() {
    setState(() {
      isTextObscured = !isTextObscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(widget.label, style: widget.labelStyle),
        TextField(
          obscureText: isTextObscured,
          style: widget.contentStyle,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
            suffixIcon: widget.showObscureToggle
                ? TextButton(
                    onPressed: _toggleObscured,
                    child: Text(
                      isTextObscured ? t.password.show : t.password.hide,
                      // style: Theme.of(context).textTheme.labelMedium,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
