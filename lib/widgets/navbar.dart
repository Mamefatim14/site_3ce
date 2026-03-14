import 'package:flutter/material.dart';
import '../constants.dart';

class Navbar extends StatelessWidget {
  final VoidCallback onAccueil;
  final VoidCallback onServices;
  final VoidCallback onAPropos;
  final VoidCallback onContact;

  const Navbar({
    super.key,
    required this.onAccueil,
    required this.onServices,
    required this.onAPropos,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;
    return Positioned(
      top: 0, left: 0, right: 0,
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          color: AppColors.dark.withOpacity(0.95),
          border: Border(bottom: BorderSide(
            color: AppColors.orange.withOpacity(0.25))),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            color: AppColors.orange,
            child: const Text('3CE', style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w700,
              fontSize: 18, letterSpacing: 1)),
          ),
          const SizedBox(width: 12),
          if (isWide)
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Compagnie Commerciale de',
                  style: TextStyle(fontSize: 10, color: AppColors.muted)),
                Text("Construction et d'Etudes",
                  style: TextStyle(fontSize: 10, color: AppColors.muted)),
              ],
            ),
          const Spacer(),
          if (isWide) ...[
            _NavLink(label: 'Accueil',  onTap: onAccueil),
            const SizedBox(width: 28),
            _NavLink(label: 'Services', onTap: onServices),
            const SizedBox(width: 28),
            _NavLink(label: 'A propos', onTap: onAPropos),
            const SizedBox(width: 28),
            _NavLink(label: 'Contact',  onTap: onContact),
            const SizedBox(width: 28),
          ],
          ElevatedButton(
            onPressed: onContact,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.orange,
              foregroundColor: Colors.white, elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            child: const Text('DEVIS GRATUIT', style: TextStyle(
              fontSize: 11, letterSpacing: 1.2, fontWeight: FontWeight.w500)),
          ),
        ]),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _NavLink({required this.label, required this.onTap});
  @override State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit:  (_) => setState(() => _h = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w400,
            color: _h ? AppColors.orange : AppColors.muted,
            fontFamily: 'Roboto'),
          child: Text(widget.label.toUpperCase())),
      ),
    );
  }
}