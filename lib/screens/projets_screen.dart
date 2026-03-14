import 'package:flutter/material.dart';
import '../constants.dart';

class ProjetsScreen extends StatelessWidget {
  const ProjetsScreen({super.key});

  static const _projets = [
    {
      'icon': '🏭',
      'titre': 'Installation electrique industrielle',
      'lieu': 'Zone industrielle, Pointe-Noire',
      'desc': 'Installation complete du systeme electrique pour un entrepot de 2000m2 incluant tableau general, eclairage industriel et groupe electrogene de secours 200 KVA.',
      'tag': 'Electricite',
      'annee': '2023',
    },
    {
      'icon': '🏢',
      'titre': 'Climatisation immeuble de bureaux',
      'lieu': 'Centre-ville, Pointe-Noire',
      'desc': 'Fourniture et installation de 24 unites de climatisation split inverter pour un immeuble de 4 etages avec contrat de maintenance annuelle inclus.',
      'tag': 'Climatisation',
      'annee': '2023',
    },
    {
      'icon': '🏗️',
      'titre': 'Construction villa R+1',
      'lieu': 'Loandjili, Pointe-Noire',
      'desc': 'Construction complete gros oeuvre et second oeuvre d une villa de standing avec piscine, cloture et amenagements exterieurs sur 800m2.',
      'tag': 'Genie civil',
      'annee': '2022',
    },
    {
      'icon': '🪟',
      'titre': 'Menuiserie aluminium centre commercial',
      'lieu': 'Pointe-Noire',
      'desc': 'Fabrication et pose de 120 fenetres aluminium double vitrage, portes automatiques et facade rideau pour un centre commercial de 3000m2.',
      'tag': 'Menuiserie',
      'annee': '2022',
    },
    {
      'icon': '⚡',
      'titre': 'Groupe electrogene 500 KVA',
      'lieu': 'Hotel, Pointe-Noire',
      'desc': 'Fourniture, installation et mise en service d un groupe electrogene 500 KVA avec transfert automatique pour un hotel 4 etoiles de 80 chambres.',
      'tag': 'Electricite',
      'annee': '2022',
    },
    {
      'icon': '🔧',
      'titre': 'Maintenance preventive annuelle',
      'lieu': 'Multi-sites, Congo',
      'desc': 'Contrat de maintenance preventive et curative pour 8 societes industrielles : climatisation, electricite et plomberie sur 12 mois.',
      'tag': 'Maintenance',
      'annee': '2023',
    },
    {
      'icon': '🌞',
      'titre': 'Installation panneaux solaires',
      'lieu': 'Dolisie, Congo',
      'desc': 'Fourniture et installation d un systeme solaire hybride 20 KWc pour une clinique medicale avec stockage batterie et onduleur.',
      'tag': 'Electricite',
      'annee': '2023',
    },
    {
      'icon': '🏫',
      'titre': 'Rehabilitation ecole primaire',
      'lieu': 'Pointe-Noire',
      'desc': 'Travaux de rehabilitation complete : toiture, electricite, plomberie et peinture pour une ecole de 12 salles de classe.',
      'tag': 'Genie civil',
      'annee': '2021',
    },
    {
      'icon': '❄️',
      'titre': 'Chambre froide industrielle',
      'lieu': 'Port de Pointe-Noire',
      'desc': 'Installation d une chambre froide de 500m3 pour stockage de produits alimentaires avec systeme de regulation automatique.',
      'tag': 'Climatisation',
      'annee': '2021',
    },
  ];

  static const _tags = [
    'Tous', 'Electricite', 'Climatisation',
    'Genie civil', 'Menuiserie', 'Maintenance',
  ];

  @override
  Widget build(BuildContext context) {
    return _ProjetsView(projets: _projets, tags: _tags);
  }
}

class _ProjetsView extends StatefulWidget {
  final List<Map<String, String>> projets;
  final List<String> tags;
  const _ProjetsView({required this.projets, required this.tags});
  @override
  State<_ProjetsView> createState() => _ProjetsViewState();
}

class _ProjetsViewState extends State<_ProjetsView> {
  String _filtre = 'Tous';

  List<Map<String, String>> get _filtered => _filtre == 'Tous'
    ? widget.projets
    : widget.projets.where((p) => p['tag'] == _filtre).toList();

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SingleChildScrollView(
        child: Column(children: [
          // Header
          Container(
            color: AppColors.mid,
            padding: const EdgeInsets.fromLTRB(40, 60, 40, 50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Row(children: [
                    Text('← ', style: TextStyle(
                      color: AppColors.orange, fontSize: 16)),
                    Text('RETOUR', style: TextStyle(
                      color: AppColors.orange, fontSize: 11,
                      letterSpacing: 2)),
                  ]),
                ),
                const SizedBox(height: 40),
                const Text('NOS TRAVAUX', style: AppTextStyles.tag),
                const SizedBox(height: 12),
                const Text('TOUS NOS\nPROJETS', style: TextStyle(
                  fontSize: 44, fontWeight: FontWeight.w700,
                  color: AppColors.light, height: 1.1)),
                const SizedBox(height: 30),
                // Filtres
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: widget.tags.map((tag) => GestureDetector(
                    onTap: () => setState(() => _filtre = tag),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: _filtre == tag
                          ? AppColors.orange : Colors.transparent,
                        border: Border.all(
                          color: _filtre == tag
                            ? AppColors.orange
                            : AppColors.muted.withOpacity(0.3)),
                      ),
                      child: Text(tag.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10, letterSpacing: 1.5,
                          color: _filtre == tag
                            ? Colors.white : AppColors.muted)),
                    ),
                  )).toList(),
                ),
              ],
            ),
          ),
          // Grille projets
          Container(
            color: AppColors.dark,
            padding: const EdgeInsets.all(40),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: w > 900 ? 3 : w > 600 ? 2 : 1,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.1,
              ),
              itemCount: _filtered.length,
              itemBuilder: (_, i) => _ProjetCard(projet: _filtered[i]),
            ),
          ),
        ]),
      ),
    );
  }
}

class _ProjetCard extends StatefulWidget {
  final Map<String, String> projet;
  const _ProjetCard({required this.projet});
  @override
  State<_ProjetCard> createState() => _ProjetCardState();
}

class _ProjetCardState extends State<_ProjetCard> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit:  (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: _h ? AppColors.mid : AppColors.dark,
          border: Border.all(
            color: _h
              ? AppColors.orange.withOpacity(0.5)
              : AppColors.light.withOpacity(0.08)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.projet['icon']!,
                  style: const TextStyle(fontSize: 36)),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                    color: AppColors.orange.withOpacity(0.15),
                    child: Text(widget.projet['tag']!,
                      style: const TextStyle(fontSize: 9,
                        color: AppColors.orange, letterSpacing: 1.5)),
                  ),
                  const SizedBox(height: 4),
                  Text(widget.projet['annee']!,
                    style: const TextStyle(
                      fontSize: 10, color: AppColors.muted)),
                ]),
              ],
            ),
            const SizedBox(height: 16),
            Text(widget.projet['titre']!,
              style: const TextStyle(fontSize: 15,
                fontWeight: FontWeight.w600, color: AppColors.light)),
            const SizedBox(height: 6),
            Row(children: [
              const Icon(Icons.location_on_outlined,
                size: 12, color: AppColors.muted),
              const SizedBox(width: 4),
              Text(widget.projet['lieu']!,
                style: const TextStyle(fontSize: 11, color: AppColors.muted)),
            ]),
            const SizedBox(height: 10),
            Expanded(child: Text(widget.projet['desc']!,
              overflow: TextOverflow.ellipsis, maxLines: 4,
              style: AppTextStyles.body.copyWith(fontSize: 12))),
          ],
        ),
      ),
    );
  }
}