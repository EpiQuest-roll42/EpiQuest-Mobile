import 'package:email_validator/email_validator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/widgets/input.dart';
import 'package:roll42/widgets/password_robustness_indicator.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _pseudo;
  String? _email;
  String? _password;
  bool _acceptedTOS = false;

  String? _validatePseudo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vous devez choisir un pseudo.';
    }
    return null;
  }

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

  void _onCreateAccountPressed() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
    }
  }

  void _onTOSChanged(bool? value) {
    setState(() {
      _acceptedTOS = value!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const FittedBox(
          fit: .fitHeight,
          child: Image(
            image: AssetImage('assets/images/long_logo.png'),
            height: 48,
          ),
        ),
      ),
      body: Padding(
        padding: MediaQuery.of(context).viewPadding,
        child: Column(
          crossAxisAlignment: .stretch,
          mainAxisAlignment: .spaceBetween,
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Align(
                        alignment: AlignmentGeometry.centerLeft,
                        child: Text(
                          'Créer un compte',
                          style: TextTheme.of(context).titleLarge,
                        ),
                      ),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Input(
                                label: 'Pseudo',
                                validator: _validatePseudo,
                                onSaved: (value) => _pseudo = value,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Input(
                                label: 'Adresse e-mail',
                                validator: _validateEmail,
                                onSaved: (value) => _email = value,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Input(
                                label: 'Mot de passe',
                                obscureText: true,
                                showObscureToggle: true,
                                validator: _validatePassword,
                                onSaved: (value) => _password = value,
                              ),
                            ),
                            const PasswordRobustnessIndicator(robustness: 2),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      Checkbox(value: _acceptedTOS, onChanged: _onTOSChanged),
                      const Text("J'accepte les conditions d'utilisation"),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: FilledButton(
                onPressed: _onCreateAccountPressed,
                child: const Text('Créer un compte'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
