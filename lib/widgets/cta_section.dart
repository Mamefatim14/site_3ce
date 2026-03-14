import 'package:flutter/material.dart';
import '../constants.dart';

class CtaSection extends StatelessWidget {
  final VoidCallback onContact;
  const CtaSection({super.key, required this.onContact});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.mid,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Center(
        child: Column(children: [
          const Text('CONTACTEZ-NOUS', style: AppTextStyles.tag),
          const SizedBox(height: 16),
          RichText(textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(fontSize: 44, fontWeight: FontWeight.w700,
                color: AppColors.light, height: 1.1),
              children: [
                TextSpan(text: 'UN PROJET A\n'),
                TextSpan(text: 'REALISER ?', style: TextStyle(color: AppColors.orange)),
              ],
            )),
          const SizedBox(height: 20),
          const Text(
            'Parlez-nous de votre projet.\nNous vous répondrons dans les meilleurs delais.',
            style: AppTextStyles.body, textAlign: TextAlign.center),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: onContact,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.orange,
              foregroundColor: Colors.white, elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            child: const Text('DEMANDER UN DEVIS GRATUIT',
              style: TextStyle(fontSize: 12, letterSpacing: 1.5, fontWeight: FontWeight.w500))),
          const SizedBox(height: 50),
          Wrap(spacing: 50, runSpacing: 20, alignment: WrapAlignment.center,
            children: const [
              _Info(label: 'ADRESSE', value: 'B.P. 1297, Pointe-Noire, Congo'),
              _Info(label: 'GERANT', value: 'Moussa DIONE'),
              _Info(label: 'FORME JURIDIQUE', value: 'S.A.R.L. Unipersonnelle'),
            ]),
        ]),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final String label, value;
  const _Info({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(label, style: AppTextStyles.tag),
    const SizedBox(height: 6),
    Text(value, style: const TextStyle(fontSize: 15, color: AppColors.light)),
  ]);
}