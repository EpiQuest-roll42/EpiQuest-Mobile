import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/i18n/strings.g.dart';
import 'package:roll42/widgets/campaign_selection_button.dart';
import 'package:roll42/widgets/pawns/ally.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);

    return Scaffold(
      body: Padding(
        padding: MediaQuery.of(
          context,
        ).viewPadding.add(const EdgeInsetsGeometry.symmetric(horizontal: 20)),
        child: Column(
          crossAxisAlignment: .stretch,
          mainAxisAlignment: .spaceBetween,
          children: [
            Column(
              crossAxisAlignment: .start,
              children: [
                const Row(
                  children: [
                    AllyPawn(),
                    Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text('Username'), // TODO: Replace with real data
                        Text(
                          '@username - email address',
                        ), // TODO: Replace with real data
                      ],
                    ),
                  ],
                ),
                const Text('Mes campagnes'), // TODO: Replace with real data
                const CampaignSelectionButton(),
                const CampaignSelectionButton(),
                const Text('Compte'), // TODO: Replace with real data
                Container(
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 251, 247, 238),
                    border: BoxBorder.fromBorderSide(
                      BorderSide(color: Color.fromARGB(255, 142, 123, 90)),
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: const Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  'Compte et sécurité',
                                ), // TODO: Replace with real data
                                Text(
                                  'E-mail, mot de passe, sessions',
                                ), // TODO: Replace with real data
                              ],
                            ),
                            Icon(Icons.arrow_forward_ios_rounded),
                          ],
                        ),
                      ),
                      Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  'Accessibilité',
                                ), // TODO: Replace with real data
                                Text(
                                  'Animations des dés, taille du texte',
                                ), // TODO: Replace with real data
                              ],
                            ),
                            Icon(Icons.arrow_forward_ios_rounded),
                          ],
                        ),
                      ),
                      Divider(),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  'Notifications',
                                ), // TODO: Replace with real data
                                Text(
                                  'Rappels de séance',
                                ), // TODO: Replace with real data
                              ],
                            ),
                            Icon(Icons.arrow_forward_ios_rounded),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: FilledButton(onPressed: () {}, child: Text(t.logout)),
            ),
          ],
        ),
      ),
    );
  }
}
