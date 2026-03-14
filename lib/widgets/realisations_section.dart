import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants.dart';
import '../screens/projets_screen.dart';

class RealisationsSection extends StatelessWidget {
  const RealisationsSection({super.key});

  static const _projets = [
    {
      'icon': '🏭',
      'titre': 'Installation electrique industrielle',
      'lieu': 'Zone industrielle, Pointe-Noire',
      'desc': 'Installation complete du systeme electrique pour un entrepot de 2000m2 incluant tableau general, eclairage industriel et groupe electrogene.',
      'tag': 'Electricite',
    },
    {
      'icon': '🏢',
      'titre': 'Climatisation immeuble de bureaux',
      'lieu': 'Centre-ville, Pointe-Noire',
      'desc': 'Fourniture et installation de 24 unites de climatisation split inverter pour un immeuble de 4 etages avec maintenance annuelle.',
      'tag': 'Climatisation',
    },
    {
      'icon': '🏗️',
      'titre': 'Construction villa R+1',
      'lieu': 'Loandjili, Pointe-Noire',
      'desc': 'Construction complete gros oeuvre et second oeuvre d une villa de standing avec piscine, cloture et amenagements exterieurs.',
      'tag': 'Genie civil',
    },
    {
      'icon': '🪟',
      'titre': 'Menuiserie aluminium centre commercial',
      'lieu': 'Pointe-Noire',
      'desc': 'Fabrication et pose de 120 fenetres aluminium double vitrage, portes automatiques et facade rideau.',
      'tag': 'Menuiserie',
    },
    {
      'icon': '⚡',
      'titre': 'Groupe electrogene 500 KVA',
      'lieu': 'Hotel, Pointe-Noire',
      'desc': 'Fourniture, installation et mise en service d un groupe electrogene 500 KVA avec transfert automatique pour hotel 4 etoiles.',
      'tag': 'Electricite',
    },
    {
      'icon': '🔧',
      'titre': 'Maintenance preventive annuelle',
      'lieu': 'Multi-sites, Congo',
      'desc': 'Contrat de maintenance preventive et curative pour 8 societes sur 12 mois.',
      'tag': 'Maintenance',
    },
  ];

  // Ouvre Google Maps avec la position de 3CE Pointe-Noire
  static Future<void> _ouvrirMap() async {
    // Coordonnees de Pointe-Noire, Boulevard Charles de Gaulle
    const lat = -4.7692;
    const lng = 11.8660;
    const label = '3CE - Compagnie Commerciale de Construction et Etudes';

    final urls = [
      // Google Maps app
      Uri.parse('geo:$lat,$lng?q=$lat,$lng($label)'),
      // Google Maps web fallback
      Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng'),
    ];

    for (final url in urls) {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Container(
      color: AppColors.mid,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 70),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('CE QUE NOUS AVONS REALISE', style: AppTextStyles.tag),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('NOS\nREALISATIONS', style: AppTextStyles.h2),
              // ✅ Bouton qui ouvre la page projets
              GestureDetector(
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(
                    builder: (_) => const ProjetsScreen())),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.orange.withOpacity(0.6))),
                  child: const Row(children: [
                    Text('VOIR TOUS LES PROJETS',
                      style: TextStyle(fontSize: 10,
                        letterSpacing: 1.5, color: AppColors.orange)),
                    SizedBox(width: 8),
                    Text('→', style: TextStyle(
                      color: AppColors.orange, fontSize: 14)),
                  ]),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: w > 900 ? 3 : w > 600 ? 2 : 1,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.2,
            ),
            itemCount: _projets.length,
            itemBuilder: (_, i) => _ProjetCard(projet: _projets[i]),
          ),

          const SizedBox(height: 60),

          // ✅ Section localisation avec bouton Maps
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.light.withOpacity(0.08))),
            padding: const EdgeInsets.all(32),
            child: w > 700
              ? Row(children: [
                  Expanded(child: _localisationTexte()),
                  const SizedBox(width: 40),
                  _boutonMap(),
                ])
              : Column(children: [
                  _localisationTexte(),
                  const SizedBox(height: 24),
                  _boutonMap(),
                ]),
          ),
        ],
      ),
    );
  }

  Widget _localisationTexte() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('NOTRE LOCALISATION', style: AppTextStyles.tag),
        const SizedBox(height: 16),
        const Text('3CE — Pointe-Noire', style: TextStyle(
          fontSize: 22, fontWeight: FontWeight.w700,
          color: AppColors.light)),
        const SizedBox(height: 12),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.location_on, color: AppColors.orange, size: 18),
          const SizedBox(width: 8),
          const Expanded(child: Text(
            'Immeuble CNSS (face Score), 3eme Etage Porte 303\n'
            '17, Boulevard Charles DE GAULLE\n'
            'B.P. 1297 — Pointe-Noire, Republique du Congo',
            style: TextStyle(fontSize: 14, color: AppColors.muted, height: 1.7))),
        ]),
        const SizedBox(height: 8),
        Row(children: [
          const Icon(Icons.phone, color: AppColors.orange, size: 16),
          const SizedBox(width: 8),
          const Text('+242 06 963 1010',
            style: TextStyle(fontSize: 14, color: AppColors.light)),
        ]),
      ],
    );
  }

  Widget _boutonMap() {
    return GestureDetector(
      onTap: _ouvrirMap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        color: AppColors.orange,
        child: const Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.map_outlined, color: Colors.white, size: 20),
          SizedBox(width: 10),
          Text('VOIR SUR GOOGLE MAPS',
            style: TextStyle(fontSize: 12, letterSpacing: 1.2,
              color: Colors.white, fontWeight: FontWeight.w500)),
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
          color: _h ? AppColors.dark : AppColors.mid,
          border: Border.all(
            color: _h
              ? AppColors.orange.withOpacity(0.4)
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
                  style: const TextStyle(fontSize: 32)),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                  color: AppColors.orange.withOpacity(0.15),
                  child: Text(widget.projet['tag']!,
                    style: const TextStyle(fontSize: 9,
                      color: AppColors.orange, letterSpacing: 1.5)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(widget.projet['titre']!,
              style: const TextStyle(fontSize: 14,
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
              maxLines: 3, overflow: TextOverflow.ellipsis,
              style: AppTextStyles.body.copyWith(fontSize: 12))),
          ],
        ),
      ),
    );
  }
}