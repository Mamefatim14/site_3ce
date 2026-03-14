import 'package:flutter/material.dart';
import '../constants.dart';

class EngagementsSection extends StatelessWidget {
  const EngagementsSection({super.key});

  static const _items = [
    {'num': '01', 'title': 'Expertise technique',
     'desc': 'Equipes qualifiées sur chantiers industriels, tertiaires et residentiels.'},
    {'num': '02', 'title': 'Solutions cle en main',
     'desc': "De l'etude à la réalisation, un interlocuteur unique pour tous vos besoins."},
    {'num': '03', 'title': 'Ancrage local',
     'desc': 'Basée à Pointe-Noire, nous intervenons rapidement sur tout le territoire.'},
    {'num': '04', 'title': 'Normes et securite',
     'desc': 'Travaux réalisés dans le respect des normes OHADA et standards internationaux.'},
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Container(
      color: AppColors.dark,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 70),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('POURQUOI NOUS CHOISIR', style: AppTextStyles.tag),
          const SizedBox(height: 12),
          const Text('NOS ENGAGEMENTS', style: AppTextStyles.h2),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: w > 700 ? 2 : 1,
              mainAxisSpacing: 1, crossAxisSpacing: 1, childAspectRatio: 3.2),
            itemCount: _items.length,
            itemBuilder: (_, i) => _EngItem(
              num: _items[i]['num']!,
              title: _items[i]['title']!,
              desc: _items[i]['desc']!),
          ),
        ],
      ),
    );
  }
}

class _EngItem extends StatefulWidget {
  final String num, title, desc;
  const _EngItem({required this.num, required this.title, required this.desc});
  @override State<_EngItem> createState() => _EngItemState();
}

class _EngItemState extends State<_EngItem> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit:  (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        color: _h ? AppColors.mid : AppColors.dark,
        padding: const EdgeInsets.all(28),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.num, style: TextStyle(
              fontSize: 32, fontWeight: FontWeight.w700,
              color: AppColors.orange.withOpacity(0.3))),
            const SizedBox(width: 20),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.title.toUpperCase(), style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.light)),
                const SizedBox(height: 6),
                Text(widget.desc, style: AppTextStyles.body.copyWith(fontSize: 13)),
              ],
            )),
          ],
        ),
      ),
    );
  }
}