import 'package:flutter/material.dart';
import '../constants.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onServices;
  final VoidCallback onContact;

  const HeroSection({
    super.key,
    required this.onServices,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;
    if (isWide) {
      return SizedBox(height: 600,
        child: Row(children: [
          Expanded(child: _left()),
          Expanded(child: _right()),
        ]));
    }
    return Column(children: [_left(), _right()]);
  }

  Widget _left() {
    return Container(
      color: AppColors.dark,
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 60),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(width: 28, height: 2, color: AppColors.orange),
            const SizedBox(width: 10),
            const Text('POINTE-NOIRE, REPUBLIQUE DU CONGO',
              style: AppTextStyles.tag),
          ]),
          const SizedBox(height: 20),
          RichText(text: const TextSpan(
            style: TextStyle(fontSize: 56, fontWeight: FontWeight.w700,
              color: AppColors.light, height: 0.95),
            children: [
              TextSpan(text: 'BATIR\n'),
              TextSpan(text: "L'AVENIR\n"),
              TextSpan(text: 'DU '),
              TextSpan(text: 'CONGO',
                style: TextStyle(color: AppColors.orange)),
            ],
          )),
          const SizedBox(height: 24),
          const Text(
            'Construction, electricite industrielle,\ngenie civil et solutions techniques.',
            style: AppTextStyles.body),
          const SizedBox(height: 32),
          Row(children: [
            ElevatedButton(
              onPressed: onServices,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.orange,
                foregroundColor: Colors.white, elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28, vertical: 16),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero),
              ),
              child: const Text('NOS SERVICES', style: TextStyle(
                fontSize: 12, letterSpacing: 1.2,
                fontWeight: FontWeight.w500)),
            ),
            const SizedBox(width: 16),
            OutlinedButton(
              onPressed: onContact,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.light,
                side: BorderSide(
                  color: AppColors.light.withOpacity(0.3)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 28, vertical: 16),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero),
              ),
              child: const Text('CONTACT', style: TextStyle(
                fontSize: 12, letterSpacing: 1.2,
                fontWeight: FontWeight.w500)),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _right() {
    return Container(
      height: 600, color: AppColors.mid,
      child: Stack(children: [
        Positioned.fill(child: CustomPaint(painter: _Grid())),
        Center(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(mainAxisSize: MainAxisSize.min, children: [
              _cell(Icons.bolt,          const Color(0xFFFFD700), 'ELECTRICITE'),
              _cell(Icons.foundation,    const Color(0xFFFF8A65), 'GENIE CIVIL'),
            ]),
            Row(mainAxisSize: MainAxisSize.min, children: [
              _cell(Icons.ac_unit,       const Color(0xFF64B5F6), 'CLIMATISATION'),
              _cell(Icons.build_rounded, const Color(0xFF4DB6AC), 'MAINTENANCE'),
            ]),
          ],
        )),
        Positioned(bottom: 30, right: 30,
          child: Container(
            color: AppColors.orange,
            padding: const EdgeInsets.all(16),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('3CE', style: TextStyle(
                  fontSize: 28, fontWeight: FontWeight.w700,
                  color: Colors.white)),
                Text('S.A.R.L.U', style: TextStyle(
                  fontSize: 10, color: Color(0xCCFFFFFF),
                  letterSpacing: 2)),
              ],
            ),
          )),
      ]),
    );
  }

  Widget _cell(IconData iconData, Color iconColor, String label) {
    return Container(
      width: 130, height: 110,
      decoration: BoxDecoration(
        color: AppColors.mid,
        border: Border.all(
          color: AppColors.orange.withOpacity(0.15), width: 0.5)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icone Flutter visible partout
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(iconData, color: iconColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(
            fontSize: 9, letterSpacing: 1.5,
            color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _Grid extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFFE8671A).withOpacity(0.04)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 20)
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    for (double y = 0; y < size.height; y += 20)
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
  }
  @override bool shouldRepaint(_) => false;
}