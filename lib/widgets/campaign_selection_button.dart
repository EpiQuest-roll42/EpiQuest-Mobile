import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/colors.dart';

class CampaignSelectionButton extends StatelessWidget {
  const CampaignSelectionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: const BoxDecoration(
          color: AppColors.backgroundSurface,
          border: BoxBorder.fromBorderSide(
            BorderSide(color: AppColors.borderDefault),
          ),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: InkWell(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.only(
              left: 14,
              right: 10,
              top: 12,
              bottom: 12,
            ),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              spacing: 10,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  spacing: 4,
                  children: [
                    Text(
                      "Nom de campagne",
                      style: TextStyle(fontSize: 15, fontWeight: .w600),
                    ), // TODO: Replace with real data
                    Container(
                      decoration: const BoxDecoration(
                        color: AppColors.teamAlly,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "Joueur - Arwen", // TODO: Replace with real data
                        style: TextStyle(
                          color: AppColors.textOnAccent,
                          fontSize: 12,
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                    Text(
                      "Status",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ), // TODO: Replace with real data
                  ],
                ),
                const Icon(Icons.arrow_forward_ios_rounded),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
