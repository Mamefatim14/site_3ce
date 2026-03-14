import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants.dart';

class WhatsappButton extends StatefulWidget {
  const WhatsappButton({super.key});
  @override
  State<WhatsappButton> createState() => _WhatsappButtonState();
}

class _WhatsappButtonState extends State<WhatsappButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  bool _showLabel = true;

  // ✅ Numéro WhatsApp de Moussa DIONE
  static const _numero = '242069631010';
  static const _message = 'Bonjour 3CE, je souhaite obtenir un devis gratuit.';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200));
    _scale = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) setState(() => _showLabel = false);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onTap() async {
    _controller.forward().then((_) => _controller.reverse());

    final url = Uri.parse(
      'https://wa.me/$_numero?text=${Uri.encodeComponent(_message)}'
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 30,
      right: 30,
      child: GestureDetector(
        onTap: _onTap,
        child: ScaleTransition(
          scale: _scale,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Label animé
              AnimatedOpacity(
                opacity: _showLabel ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 500),
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.dark,
                    border: Border.all(
                      color: AppColors.light.withOpacity(0.15))),
                  child: const Text(
                    'Ecrivez-nous sur WhatsApp !',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.light,
                      fontWeight: FontWeight.w400)),
                ),
              ),

              // Bouton rond vert
              Container(
                width: 58,
                height: 58,
                decoration: const BoxDecoration(
                  color: Color(0xFF25D366),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text('💬',
                    style: TextStyle(fontSize: 26)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}