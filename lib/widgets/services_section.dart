import 'package:flutter/material.dart';
import '../constants.dart';

class ServicesSection extends StatelessWidget {
  final void Function(String name, String icon, String desc) onServiceTap;
  const ServicesSection({super.key, required this.onServiceTap});

  static const _services = [
    {'icon': '⚡', 'name': 'Electricite industrielle',
     'desc': "Travaux d'électricité industrielle et tertiaire : instrumentation, groupes électrogènes, securité incendie et vidéo surveillance. Intervention sur sites industriels, commerciaux et residentiels avec matériel certifié aux normes internationales."},
    {'icon': '❄️', 'name': 'Froid et climatisation',
     'desc': "Installation, maintenance et dépannage de systèmes froid-climatisation pour tous types de locaux. SAV rapide, équipes formées aux systèmes inverter et fluides frigorigenes écologiques."},
    {'icon': '🏗️', 'name': 'Genie civil',
     'desc': "Construction et réhabilitation de tous types d'ouvrages : batiments industriels, bureaux, logements. Maitrise d'oeuvre rigoureuse pour garantir qualité, delais et respect du budget."},
    {'icon': '🪟', 'name': 'Menuiserie aluminium',
     'desc': "Fabrication sur mesure et pose de fenetres, portes, cloisons vitrées, facades rideau et verandas. Profils haute performance pour isolation thermique et phonique optimale."},
    {'icon': '📋', 'name': 'Etudes et conseil',
     'desc': "Etudes de faisabilité, dimensionnement des installations, suivi de chantier et formation des équipes. Conseil en optimisation énergetique et mise aux normes OHADA."},
    {'icon': '🚢', 'name': 'Import-Export',
     'desc': "Sourcing et importation de materiel électrique, solaire, électromenager, informatique et bureautique. Produits certifiés, réseau de fournisseurs internationaux, livraison à Pointe-Noire."},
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
          const Text('CE QUE NOUS FAISONS', style: AppTextStyles.tag),
          const SizedBox(height: 12),
          const Text("NOS DOMAINES\nD'INTERVENTION", style: AppTextStyles.h2),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: w > 900 ? 3 : w > 600 ? 2 : 1,
              mainAxisSpacing: 1, crossAxisSpacing: 1, childAspectRatio: 1.5),
            itemCount: _services.length,
            itemBuilder: (_, i) => _SvcCard(
              icon: _services[i]['icon']!,
              name: _services[i]['name']!,
              desc: _services[i]['desc']!,
              onTap: () => onServiceTap(
                _services[i]['name']!,
                _services[i]['icon']!,
                _services[i]['desc']!),
            ),
          ),
        ],
      ),
    );
  }
}

class _SvcCard extends StatefulWidget {
  final String icon, name, desc;
  final VoidCallback onTap;
  const _SvcCard({required this.icon, required this.name,
    required this.desc, required this.onTap});
  @override State<_SvcCard> createState() => _SvcCardState();
}

class _SvcCardState extends State<_SvcCard> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit:  (_) => setState(() => _h = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          color: _h ? AppColors.mid : AppColors.dark,
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.icon, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 14),
              Text(widget.name.toUpperCase(), style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600,
                color: AppColors.light, letterSpacing: 0.5)),
              const SizedBox(height: 8),
              Expanded(child: Text(widget.desc,
                maxLines: 3, overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body.copyWith(fontSize: 13))),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: TextStyle(fontSize: 13, letterSpacing: 1,
                  color: _h ? AppColors.orange : AppColors.muted),
                child: const Text('EN SAVOIR PLUS →')),
            ],
          ),
        ),
      ),
    );
  }
}