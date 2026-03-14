import 'package:flutter/material.dart';
import '../constants.dart';

class AboutSection extends StatelessWidget {
  final VoidCallback onLearnMore;
  const AboutSection({super.key, required this.onLearnMore});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;
    if (isWide) {
      return IntrinsicHeight(child: Row(children: [
        Expanded(child: _Left()),
        Expanded(child: _Right(onLearnMore: onLearnMore)),
      ]));
    }
    return Column(children: [_Left(), _Right(onLearnMore: onLearnMore)]);
  }
}

class _Left extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.mid,
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 70),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('A PROPOS DE 3CE', style: AppTextStyles.tag),
          const SizedBox(height: 20),
          RichText(text: const TextSpan(
            style: TextStyle(fontSize: 38, fontWeight: FontWeight.w700,
              color: AppColors.light, height: 1.1),
            children: [
              TextSpan(text: 'UNE ENTREPRISE\nDE CONFIANCE\nAU '),
              TextSpan(text: 'CONGO', style: TextStyle(color: AppColors.orange)),
            ],
          )),
          const SizedBox(height: 30),
          Row(children: [
            Container(width: 40, height: 2, color: AppColors.orange),
            const SizedBox(width: 12),
            const Text('Fondee et dirigee par Moussa DIONE',
              style: TextStyle(fontSize: 12, color: AppColors.muted)),
          ]),
        ],
      ),
    );
  }
}

class _Right extends StatelessWidget {
  final VoidCallback onLearnMore;
  const _Right({required this.onLearnMore});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.dark,
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 70),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: AppColors.orange, width: 3))),
            padding: const EdgeInsets.only(left: 20),
            child: const Text(
              "La Compagnie Commerciale de Construction et d'Etudes "
              "(3CE) est une SARL Unipersonnelle basee a Pointe-Noire, Republique du Congo.",
              style: TextStyle(fontSize: 15, color: AppColors.light,
                height: 1.8, fontWeight: FontWeight.w300)),
          ),
          const SizedBox(height: 24),
          const Text(
            "Fondee par Monsieur Moussa DIONE, 3CE intervient dans "
            "de multiples secteurs techniques avec rigueur et expertise.",
            style: AppTextStyles.body),
          const SizedBox(height: 28),
          Wrap(spacing: 8, runSpacing: 8,
            children: ['Electricite', 'Genie civil', 'Climatisation',
              'Import-Export', 'Etudes', 'Menuiserie',
            ].map((t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(border: Border.all(
                color: AppColors.orange.withOpacity(0.4))),
              child: Text(t.toUpperCase(), style: const TextStyle(
                fontSize: 10, color: AppColors.muted, letterSpacing: 1)),
            )).toList()),
          const SizedBox(height: 28),
          TextButton(
            onPressed: onLearnMore,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero, foregroundColor: AppColors.orange),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Text('EN SAVOIR PLUS SUR 3CE', style: TextStyle(
                fontSize: 12, letterSpacing: 1.5, fontWeight: FontWeight.w500)),
              SizedBox(width: 8),
              Text('→', style: TextStyle(fontSize: 16)),
            ]),
          ),
        ],
      ),
    );
  }
}