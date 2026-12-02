import 'package:material_ui/material_ui.dart';
import 'package:roll42/i18n/strings.g.dart';
import 'package:roll42/widgets/input.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: MediaQuery.of(
            context,
          ).viewPadding.add(const EdgeInsetsGeometry.symmetric(horizontal: 20)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Spacer(),
              Column(
                children: [
                  const Image(image: AssetImage('assets/images/long_logo.png')),
                  Text(t.tagline),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: .stretch,
                mainAxisAlignment: .end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Input(
                      label: t.email,
                      labelStyle: const TextStyle(
                        fontWeight: .bold,
                        fontSize: 14,
                      ),
                      contentStyle: const TextStyle(fontSize: 16),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Input(
                      label: t.password.password,
                      obscureText: true,
                      showObscureToggle: true,
                      labelStyle: const TextStyle(
                        fontWeight: .bold,
                        fontSize: 14,
                      ),
                      contentStyle: const TextStyle(fontSize: 16),
                    ),
                  ),
                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: TextButton(
                      style: const ButtonStyle(
                        padding: WidgetStatePropertyAll(
                          EdgeInsetsGeometry.zero,
                        ),
                      ),
                      onPressed: () {},
                      child: Text(t.password.forgotten),
                    ),
                  ),
                  // Login button
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: FilledButton(onPressed: () {}, child: Text(t.login)),
                  ),
                  // Create account button
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: OutlinedButton(
                      onPressed: () {},
                      child: Text(t.create_account),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
