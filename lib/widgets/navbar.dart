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
          color: AppColors.dark.withOpacity(0.97),
          border: Border(bottom: BorderSide(
            color: AppColors.orange.withOpacity(0.25))),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10, vertical: 5),
            color: AppColors.orange,
            child: const Text('3CE', style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w700,
              fontSize: 18, letterSpacing: 1)),
          ),
          const SizedBox(width: 10),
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
            const SizedBox(width: 24),
            _NavLink(label: 'Services', onTap: onServices),
            const SizedBox(width: 24),
            _NavLink(label: 'A propos', onTap: onAPropos),
            const SizedBox(width: 24),
            _NavLink(label: 'Contact',  onTap: onContact),
            const SizedBox(width: 24),
            ElevatedButton(
              onPressed: onContact,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.orange,
                foregroundColor: Colors.white, elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 14),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero),
              ),
              child: const Text('DEVIS GRATUIT', style: TextStyle(
                fontSize: 11, letterSpacing: 1.2,
                fontWeight: FontWeight.w500)),
            ),
          ],
          if (!isWide)
            _HamburgerButton(
              onAccueil:  onAccueil,
              onServices: onServices,
              onAPropos:  onAPropos,
              onContact:  onContact,
            ),
        ]),
      ),
    );
  }
}

class _HamburgerButton extends StatefulWidget {
  final VoidCallback onAccueil;
  final VoidCallback onServices;
  final VoidCallback onAPropos;
  final VoidCallback onContact;

  const _HamburgerButton({
    required this.onAccueil,
    required this.onServices,
    required this.onAPropos,
    required this.onContact,
  });

  @override
  State<_HamburgerButton> createState() => _HamburgerButtonState();
}

class _HamburgerButtonState extends State<_HamburgerButton> {

  void _openMenu() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _MobileMenu(
        onAccueil:  () { Navigator.pop(context); widget.onAccueil(); },
        onServices: () { Navigator.pop(context); widget.onServices(); },
        onAPropos:  () { Navigator.pop(context); widget.onAPropos(); },
        onContact:  () { Navigator.pop(context); widget.onContact(); },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _openMenu,
      icon: const Icon(Icons.menu,
        color: AppColors.light, size: 28),
    );
  }
}

class _MobileMenu extends StatelessWidget {
  final VoidCallback onAccueil;
  final VoidCallback onServices;
  final VoidCallback onAPropos;
  final VoidCallback onContact;

  const _MobileMenu({
    required this.onAccueil,
    required this.onServices,
    required this.onAPropos,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Barre de fermeture
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: AppColors.muted.withOpacity(0.4),
              borderRadius: BorderRadius.circular(2)),
          ),
          // Header avec X
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                  color: AppColors.orange,
                  child: const Text('3CE', style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16)),
                ),
                // Bouton X pour fermer
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.muted.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.close,
                      color: AppColors.light, size: 20),
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Color(0x14FFFFFF), height: 1),
          // Liens
          _MobileMenuItem(
            label: 'Accueil',
            icon: Icons.home_outlined,
            onTap: onAccueil),
          _MobileMenuItem(
            label: 'Services',
            icon: Icons.build_outlined,
            onTap: onServices),
          _MobileMenuItem(
            label: 'A propos',
            icon: Icons.info_outline,
            onTap: onAPropos),
          _MobileMenuItem(
            label: 'Contact',
            icon: Icons.mail_outline,
            onTap: onContact),
          // Bouton devis
          Padding(
            padding: const EdgeInsets.all(20),
            child: GestureDetector(
              onTap: onContact,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                color: AppColors.orange,
                child: const Center(
                  child: Text('DEVIS GRATUIT',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600)),
                ),
              ),
            ),
          ),
          // Espace pour le bas de l'ecran
          SizedBox(height: MediaQuery.of(context).padding.bottom + 10),
        ],
      ),
    );
  }
}

class _MobileMenuItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _MobileMenuItem({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 24, vertical: 18),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(
            color: Color(0x0AFFFFFF)))),
        child: Row(children: [
          Icon(icon, color: AppColors.orange, size: 22),
          const SizedBox(width: 16),
          Text(label.toUpperCase(), style: const TextStyle(
            fontSize: 15, letterSpacing: 2,
            color: AppColors.light,
            fontWeight: FontWeight.w500)),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios,
            color: AppColors.muted, size: 14),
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
            fontSize: 11, letterSpacing: 1.5,
            fontWeight: FontWeight.w400,
            color: _h ? AppColors.orange : AppColors.muted,
            fontFamily: 'Roboto'),
          child: Text(widget.label.toUpperCase())),
      ),
    );
  }
}