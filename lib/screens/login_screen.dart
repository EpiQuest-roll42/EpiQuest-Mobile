import 'package:email_validator/email_validator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/screens/account_screen.dart';
import 'package:roll42/screens/register_screen.dart';
import 'package:roll42/widgets/input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _email;
  String? _password;

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Pas d'adresse e-mail";
    }
    if (EmailValidator.validate(value)) {
      return null;
    } else {
      return "L'adresse e-mail n'est pas valide";
    }
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Pas de mot de passe';
    }
    return null;
  }

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Navigator.push<void>(
        context,
        MaterialPageRoute(builder: (context) => const AccountScreen()),
      );
    }
  }

  void _onCreateAccountPressed(BuildContext context) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (context) => const RegisterScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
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
              const Column(
                children: [
                  Image(image: AssetImage('assets/images/long_logo.png')),
                  Text('Ta fiche et tes dés, partout.'),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: .stretch,
                mainAxisAlignment: .end,
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        Input(
                          label: 'Adresse e-mail',
                          keyboardType: .emailAddress,
                          validator: _validateEmail,
                          onSaved: (value) => _email = value,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Input(
                            label: 'Mot de passe',
                            keyboardType: .visiblePassword,
                            obscureText: true,
                            showObscureToggle: true,
                            validator: _validatePassword,
                            onSaved: (value) => _password = value,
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
                            child: const Text('Mot de passe oublié ?'),
                          ),
                        ),
                        // Login button
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: FilledButton(
                            onPressed: _onLoginPressed,
                            child: const Text('Se connecter'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Create account button
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: OutlinedButton(
                      onPressed: () => _onCreateAccountPressed(context),
                      child: const Text('Créer un compte'),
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
