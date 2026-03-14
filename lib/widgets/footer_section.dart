import 'package:flutter/material.dart';
import '../constants.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.dark,
        border: Border(top: BorderSide(color: Color(0x14FFFFFF), width: 1)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 16, runSpacing: 8,
        children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              color: AppColors.orange,
              child: const Text('3CE', style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
            ),
            const SizedBox(width: 12),
            const Text("Compagnie Commerciale de Construction et d'Etudes",
              style: TextStyle(fontSize: 11, color: AppColors.muted)),
          ]),
          const Text('2026 - 3CE S.A.R.L.U - Pointe-Noire, Republique du Congo',
            style: TextStyle(fontSize: 11, color: AppColors.muted)),
        ],
      ),
    );
  }
}