import 'package:flutter/material.dart';
import '../constants.dart';

class PartenairesSection extends StatelessWidget {
  const PartenairesSection({super.key});

  static const _partenaires = [
    {'nom': 'SNPC', 'desc': 'Societe Nationale\ndes Petroles du Congo'},
    {'nom': 'CFCO', 'desc': 'Chemin de Fer\nCongo-Ocean'},
    {'nom': 'ONPT', 'desc': 'Office National\ndes Postes et Telecom'},
    {'nom': 'CORAF', 'desc': 'Congolaise de\nRaffinage'},
    {'nom': 'ENI', 'desc': 'Partenaire\nEnergetique'},
    {'nom': 'TOTAL', 'desc': 'Partenaire\nPetrolier'},
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Container(
      color: AppColors.dark,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ILS NOUS FONT CONFIANCE', style: AppTextStyles.tag),
          const SizedBox(height: 12),
          const Text('NOS PARTENAIRES', style: AppTextStyles.h2),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: w > 900 ? 6 : w > 600 ? 3 : 2,
              mainAxisSpacing: 1,
              crossAxisSpacing: 1,
              childAspectRatio: 1.8,
            ),
            itemCount: _partenaires.length,
            itemBuilder: (_, i) => _PartenaireCard(
              nom: _partenaires[i]['nom']!,
              desc: _partenaires[i]['desc']!,
            ),
          ),
        ],
      ),
    );
  }
}

class _PartenaireCard extends StatefulWidget {
  final String nom, desc;
  const _PartenaireCard({required this.nom, required this.desc});
  @override
  State<_PartenaireCard> createState() => _PartenaireCardState();
}

class _PartenaireCardState extends State<_PartenaireCard> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit:  (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        color: _h ? AppColors.mid : AppColors.dark,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w700,
                letterSpacing: 2,
                color: _h ? AppColors.orange : AppColors.light.withOpacity(0.4)),
              child: Text(widget.nom)),
            const SizedBox(height: 6),
            Text(widget.desc,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 9, color: AppColors.muted, height: 1.4)),
          ],
        ),
      ),
    );
  }
}