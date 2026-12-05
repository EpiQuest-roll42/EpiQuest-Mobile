import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/colors.dart';
import 'package:roll42/extensions/widget_list.dart';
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
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 14),
              child: Row(
                spacing: 14,
                children: [
                  const AllyPawn(
                    playerInitials: 'ar', // TODO: Replace with real data
                    hasShadow: false,
                    backgroundColorOverride: AppColors.accentDefault,
                    scale: 1.6,
                  ),
                  Column(
                    crossAxisAlignment: .start,
                    spacing: 2,
                    children: [
                      Text(
                        'Username',
                        style: GoogleFonts.lora(
                          fontSize: 24,
                          fontWeight: .bold,
                        ),
                      ), // TODO: Replace with real data
                      Text(
                        '@username - email address',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.textMuted,
                        ),
                      ), // TODO: Replace with real data
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const Text(
                    'Mes campagnes',
                    style: TextStyle(fontSize: 18, fontWeight: .bold),
                  ), // TODO: Replace with real data
                  const CampaignSelectionButton(),
                  const CampaignSelectionButton(),
                  Text(
                    t.account.account,
                    style: const TextStyle(fontSize: 18, fontWeight: .bold),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: AppColors.backgroundSurface,
                      border: BoxBorder.fromBorderSide(
                        BorderSide(color: AppColors.borderDefault),
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                    child: Column(
                      children: [
                        SettingsCategoryButton(
                          title: t.account.account_and_security.title,
                          description:
                              t.account.account_and_security.description,
                          position: .top,
                        ),
                        const Divider(height: 0),
                        SettingsCategoryButton(
                          title: t.account.accessibility.title,
                          description: t.account.accessibility.description,
                        ),
                        const Divider(height: 0),
                        SettingsCategoryButton(
                          title: t.account.notifications.title,
                          description: t.account.notifications.description,
                          position: .bottom,
                        ),
                      ],
                    ),
                  ),
                ].addSpacing(14, .vertical),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 14, bottom: 10),
              child: FilledButton(onPressed: () {}, child: Text(t.logout)),
            ),
          ],
        ),
      ),
    );
  }
}

enum SettingsButtonPosition { top, inside, bottom }

class SettingsCategoryButton extends StatelessWidget {
  const SettingsCategoryButton({
    super.key,
    required this.title,
    required this.description,
    this.position = .inside,
  });

  final String title;
  final String description;
  final SettingsButtonPosition position;

  @override
  Widget build(BuildContext context) {
    const radius = Radius.circular(10);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: switch (position) {
          .top => const BorderRadius.only(topLeft: radius, topRight: radius),
          .inside => null,
          .bottom => const BorderRadius.only(
            bottomLeft: radius,
            bottomRight: radius,
          ),
        },
        child: Padding(
          padding: const EdgeInsets.only(
            left: 14,
            right: 10,
            top: 10,
            bottom: 10,
          ),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            spacing: 10,
            children: [
              Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: .bold, fontSize: 15),
                  ),
                  Text(description, style: const TextStyle(fontSize: 12)),
                ],
              ),
              const Icon(Icons.arrow_forward_ios_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
