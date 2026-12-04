import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class CampaignSelectionButton extends StatelessWidget {
  const CampaignSelectionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 251, 247, 238),
          border: BoxBorder.fromBorderSide(
            BorderSide(color: Color.fromARGB(255, 142, 123, 90)),
          ),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: InkWell(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text("Nom de campagne"), // TODO: Replace with real data
                    Container(
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 43, 99, 165),
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "Rôle", // TODO: Replace with real data
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Text("Status"), // TODO: Replace with real data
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
