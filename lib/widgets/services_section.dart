import 'package:flutter/material.dart';
import '../constants.dart';

class ServicesSection extends StatelessWidget {
  final void Function(String name, String icon, String desc) onServiceTap;
  const ServicesSection({super.key, required this.onServiceTap});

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
          const Text("NOS DOMAINES\nD'INTERVENTION",
            style: AppTextStyles.h2),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: w > 900 ? 3 : w > 600 ? 2 : 1,
              mainAxisSpacing: 1,
              crossAxisSpacing: 1,
              childAspectRatio: w > 600 ? 1.5 : 1.8,
            ),
            itemCount: _services.length,
            itemBuilder: (_, i) => _SvcCard(
              iconData: _services[i]['icon'] as IconData,
              iconColor: _services[i]['color'] as Color,
              name: _services[i]['name'] as String,
              desc: _services[i]['desc'] as String,
              onTap: () => onServiceTap(
                _services[i]['name'] as String,
                '', // plus d'emoji
                _services[i]['desc'] as String),
            ),
          ),
        ],
      ),
    );
  }

  static final _services = [
    {
      'icon': Icons.bolt,
      'color': const Color(0xFFFFD700),
      'name': 'Electricite industrielle',
      'desc': "Travaux d'electricite industrielle et tertiaire : "
        "instrumentation, groupes electrogenes, securite incendie "
        "et video surveillance.",
    },
    {
      'icon': Icons.ac_unit,
      'color': const Color(0xFF64B5F6),
      'name': 'Froid et climatisation',
      'desc': "Installation, maintenance et depannage de systemes "
        "froid-climatisation pour tous types de locaux.",
    },
    {
      'icon': Icons.foundation,
      'color': const Color(0xFFFF8A65),
      'name': 'Genie civil',
      'desc': "Construction et rehabilitation de tous types "
        "d'ouvrages : batiments industriels, bureaux, logements.",
    },
    {
      'icon': Icons.window,
      'color': const Color(0xFF81C784),
      'name': 'Menuiserie aluminium',
      'desc': "Fabrication sur mesure et pose de fenetres, portes, "
        "cloisons vitrees et facades aluminium.",
    },
    {
      'icon': Icons.assignment,
      'color': const Color(0xFFBA68C8),
      'name': 'Etudes et conseil',
      'desc': "Etudes de faisabilite, conseil en ingenierie, "
        "formation et accompagnement technique.",
    },
    {
      'icon': Icons.local_shipping,
      'color': const Color(0xFF4DB6AC),
      'name': 'Import-Export',
      'desc': "Sourcing et importation de materiel electrique, "
        "solaire, electromenager, informatique et bureautique.",
    },
  ];
}

class _SvcCard extends StatefulWidget {
  final IconData iconData;
  final Color iconColor;
  final String name, desc;
  final VoidCallback onTap;
  const _SvcCard({
    required this.iconData,
    required this.iconColor,
    required this.name,
    required this.desc,
    required this.onTap,
  });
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
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icone Flutter — visible sur tous les appareils
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: widget.iconColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  widget.iconData,
                  color: widget.iconColor,
                  size: 26),
              ),
              const SizedBox(height: 16),
              Text(widget.name.toUpperCase(),
                style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w600,
                  color: AppColors.light, letterSpacing: 0.5)),
              const SizedBox(height: 8),
              Expanded(child: Text(widget.desc,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body.copyWith(fontSize: 12))),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: TextStyle(fontSize: 12, letterSpacing: 1,
                  color: _h ? AppColors.orange : AppColors.muted),
                child: const Text('EN SAVOIR PLUS →')),
            ],
          ),
        ),
      ),
    );
  }
}