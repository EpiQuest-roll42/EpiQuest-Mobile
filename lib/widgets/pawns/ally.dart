import 'dart:core';

import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roll42/colors.dart';

class AllyPawn extends StatelessWidget {
  const AllyPawn({
    super.key,
    required this.playerInitials,
    this.hasShadow = true,
    this.backgroundColorOverride,
    this.scale = 1.0,
  });

  final String playerInitials;
  final bool hasShadow;
  final Color? backgroundColorOverride;
  final double scale;

  @override
  Widget build(BuildContext context) {
    const size = 40.0;

    return SizedBox(
      width: size * scale,
      height: size * scale,
      child: FittedBox(
        fit: .fill,
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColorOverride ?? AppColors.teamAlly,
            border: BoxBorder.all(color: AppColors.textOnAccent, width: 3),
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            boxShadow: hasShadow
                ? const [
                    BoxShadow(
                      color: Color.fromARGB(115, 0, 0, 0),
                      offset: Offset(0, 3),
                      blurRadius: 6,
                    ),
                  ]
                : null,
          ),
          height: size,
          width: size,
          child: Center(
            child: Text(
              playerInitials.toUpperCase(),
              style: GoogleFonts.lora(
                color: AppColors.textOnAccent,
                fontSize: 14,
                fontWeight: .bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
