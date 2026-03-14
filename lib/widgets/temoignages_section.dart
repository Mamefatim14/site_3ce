import 'package:flutter/material.dart';
import '../constants.dart';

class TemoignagesSection extends StatefulWidget {
  const TemoignagesSection({super.key});
  @override
  State<TemoignagesSection> createState() => _TemoignagesSectionState();
}

class _TemoignagesSectionState extends State<TemoignagesSection> {
  int _current = 0;

  static const _temoignages = [
    {
      'nom': 'Jean-Baptiste MOUKALA',
      'poste': 'Directeur General, Societe Petroliere',
      'initiales': 'JM',
      'texte': 'La 3CE a realise l installation electrique complete de notre entrepot en un temps record. Serieux, professionnels et respectueux des delais. Je recommande vivement leurs services.',
    },
    {
      'nom': 'Marie-Claire ITOUA',
      'poste': 'Proprietaire, Residence Les Bougainvilliers',
      'initiales': 'MI',
      'texte': 'Excellent travail pour la climatisation de notre immeuble. L equipe est competente et les prix sont raisonnables. Nous faisons appel a eux pour toute la maintenance annuelle.',
    },
    {
      'nom': 'Patrice NGOMA',
      'poste': 'Gerant, Hotel Central Pointe-Noire',
      'initiales': 'PN',
      'texte': 'Notre groupe electrogene 500 KVA installe par 3CE fonctionne parfaitement depuis 2 ans. Service impeccable, equipe reactive et disponible 24h/24 en cas de panne.',
    },
    {
      'nom': 'Sylvie BEMBA',
      'poste': 'DG, Cabinet d Architectes',
      'initiales': 'SB',
      'texte': 'Nous travaillons regulierement avec 3CE pour nos chantiers de construction. Leur expertise en genie civil et electricite en fait un partenaire de confiance incontournable a Pointe-Noire.',
    },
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
          const Text('ILS NOUS FONT CONFIANCE', style: AppTextStyles.tag),
          const SizedBox(height: 12),
          const Text('TEMOIGNAGES\nCLIENTS', style: AppTextStyles.h2),
          const SizedBox(height: 40),
          // Cards
          w > 800
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _temoignages.asMap().entries.map((e) =>
                  Expanded(child: Padding(
                    padding: EdgeInsets.only(
                      right: e.key < _temoignages.length - 1 ? 16 : 0),
                    child: _TemoCard(
                      data: e.value,
                      active: _current == e.key,
                      onTap: () => setState(() => _current = e.key),
                    ),
                  ))).toList())
            : Column(
                children: _temoignages.asMap().entries.map((e) =>
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _TemoCard(
                      data: e.value,
                      active: _current == e.key,
                      onTap: () => setState(() => _current = e.key),
                    ),
                  )).toList()),
        ],
      ),
    );
  }
}

class _TemoCard extends StatelessWidget {
  final Map<String, String> data;
  final bool active;
  final VoidCallback onTap;
  const _TemoCard({required this.data, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: active ? AppColors.mid : AppColors.dark,
          border: Border.all(
            color: active
              ? AppColors.orange
              : AppColors.light.withOpacity(0.08),
            width: active ? 1.5 : 1,
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Guillemets
            Text('"', style: TextStyle(
              fontSize: 48, height: 0.8, fontWeight: FontWeight.w700,
              color: active ? AppColors.orange : AppColors.muted.withOpacity(0.4))),
            const SizedBox(height: 8),
            Text(data['texte']!,
              style: TextStyle(
                fontSize: 13, color: active ? AppColors.light : AppColors.muted,
                height: 1.7, fontWeight: FontWeight.w300)),
            const SizedBox(height: 20),
            Row(children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  color: active ? AppColors.orange : AppColors.muted.withOpacity(0.2),
                  shape: BoxShape.circle),
                child: Center(child: Text(data['initiales']!,
                  style: TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600,
                    color: active ? Colors.white : AppColors.muted))),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data['nom']!, style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600,
                    color: AppColors.light)),
                  Text(data['poste']!, style: const TextStyle(
                    fontSize: 10, color: AppColors.muted)),
                ],
              )),
            ]),
          ],
        ),
      ),
    );
  }
}