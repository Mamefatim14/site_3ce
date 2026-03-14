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
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(children: [
          // Logo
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
                  style: TextStyle(fontSize: 10,
                    color: AppColors.muted)),
                Text("Construction et d'Etudes",
                  style: TextStyle(fontSize: 10,
                    color: AppColors.muted)),
              ],
            ),
          const Spacer(),
          // Desktop : liens normaux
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
          // Mobile : hamburger
          if (!isWide)
            _HamburgerMenu(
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

class _HamburgerMenu extends StatefulWidget {
  final VoidCallback onAccueil;
  final VoidCallback onServices;
  final VoidCallback onAPropos;
  final VoidCallback onContact;

  const _HamburgerMenu({
    required this.onAccueil,
    required this.onServices,
    required this.onAPropos,
    required this.onContact,
  });

  @override
  State<_HamburgerMenu> createState() => _HamburgerMenuState();
}

class _HamburgerMenuState extends State<_HamburgerMenu> {
  bool _open = false;

  void _toggle() => setState(() => _open = !_open);

  void _navigate(VoidCallback fn) {
    setState(() => _open = false);
    fn();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Bouton hamburger
        IconButton(
          onPressed: _toggle,
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: _open
              ? const Icon(Icons.close,
                  key: ValueKey('close'),
                  color: AppColors.orange, size: 28)
              : const Icon(Icons.menu,
                  key: ValueKey('menu'),
                  color: AppColors.light, size: 28),
          ),
        ),
        // Menu déroulant
        if (_open)
          Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: AppColors.dark,
              border: Border(bottom: BorderSide(
                color: AppColors.orange.withOpacity(0.2)))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _MenuItem(
                  label: 'Accueil',
                  icon: Icons.home_outlined,
                  onTap: () => _navigate(widget.onAccueil)),
                _MenuItem(
                  label: 'Services',
                  icon: Icons.build_outlined,
                  onTap: () => _navigate(widget.onServices)),
                _MenuItem(
                  label: 'A propos',
                  icon: Icons.info_outline,
                  onTap: () => _navigate(widget.onAPropos)),
                _MenuItem(
                  label: 'Contact',
                  icon: Icons.mail_outline,
                  onTap: () => _navigate(widget.onContact)),
                // Bouton devis
                GestureDetector(
                  onTap: () => _navigate(widget.onContact),
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.symmetric(
                      vertical: 14),
                    color: AppColors.orange,
                    child: const Center(
                      child: Text('DEVIS GRATUIT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w500))),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _MenuItem({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(
            color: AppColors.light.withOpacity(0.05)))),
        child: Row(children: [
          Icon(icon, color: AppColors.orange, size: 20),
          const SizedBox(width: 16),
          Text(label.toUpperCase(), style: const TextStyle(
            fontSize: 13, letterSpacing: 1.5,
            color: AppColors.light,
            fontWeight: FontWeight.w400)),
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