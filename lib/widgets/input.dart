import 'package:material_ui/material_ui.dart';
import 'package:roll42/colors.dart';
import 'package:roll42/i18n/strings.g.dart';

class Input extends StatefulWidget {
  const Input({
    super.key,
    required this.label,
    this.initialValue,
    this.keyboardType,
    this.labelStyle,
    this.contentStyle,
    this.obscureText = false,
    this.showObscureToggle = false,
    this.onSaved,
    this.validator,
  });

  final String label;
  final String? initialValue;
  final TextInputType? keyboardType;
  final TextStyle? labelStyle;
  final TextStyle? contentStyle;
  final bool obscureText;
  final bool showObscureToggle;
  final void Function(String? value)? onSaved;
  final String? Function(String? value)? validator;

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  late bool isTextObscured = widget.obscureText;
  late final TextStyle actualLabelStyle =
      widget.labelStyle ?? const TextStyle(fontWeight: .w600, fontSize: 14);
  late final TextStyle actualContentStyle =
      widget.contentStyle ?? const TextStyle(fontSize: 16);

  void _toggleObscured() {
    setState(() {
      isTextObscured = !isTextObscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);

    return FormField<String>(
      initialValue: widget.initialValue,
      onSaved: widget.onSaved,
      validator: widget.validator,
      builder: (state) {
        return Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              spacing: 10,
              children: [
                Text(widget.label, style: actualLabelStyle),
                if (state.hasError)
                  Text(
                    state.errorText ?? '',
                    style: const TextStyle(color: AppColors.stateDanger),
                  ),
              ],
            ),
            TextField(
              keyboardType: widget.keyboardType,
              obscureText: isTextObscured,
              style: widget.contentStyle,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                error: state.hasError ? const SizedBox.shrink() : null,
                filled: true,
                fillColor: AppColors.backgroundSurface,
                suffixIcon: widget.showObscureToggle
                    ? TextButton(
                        onPressed: _toggleObscured,
                        child: Text(
                          isTextObscured ? t.password.show : t.password.hide,
                        ),
                      )
                    : null,
              ),
              onChanged: (value) => state.didChange(value),
            ),
          ],
        );
      },
    );
  }
}
