import 'package:flutter/material.dart';
import '../constants.dart';
import 'contact_screen.dart';

class ServiceDetailScreen extends StatelessWidget {
  final String name, icon, desc;
  const ServiceDetailScreen({
    super.key,
    required this.name,
    required this.icon,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SingleChildScrollView(
        child: Column(children: [
          Container(
            color: AppColors.mid,
            padding: const EdgeInsets.fromLTRB(40, 60, 40, 60),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Row(children: [
                    Text('← ', style: TextStyle(color: AppColors.orange, fontSize: 16)),
                    Text('RETOUR', style: TextStyle(color: AppColors.orange, fontSize: 11, letterSpacing: 2)),
                  ]),
                ),
                const SizedBox(height: 40),
                Text(icon, style: const TextStyle(fontSize: 56)),
                const SizedBox(height: 20),
                Text(name.toUpperCase(), style: const TextStyle(
                  fontSize: 40, fontWeight: FontWeight.w700,
                  color: AppColors.light, height: 1.1)),
                const SizedBox(height: 16),
                Container(width: 60, height: 3, color: AppColors.orange),
              ],
            ),
          ),
          Container(
            color: AppColors.dark,
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('DESCRIPTION', style: AppTextStyles.tag),
                const SizedBox(height: 20),
                Text(desc, style: const TextStyle(
                  fontSize: 16, color: AppColors.light,
                  height: 1.9, fontWeight: FontWeight.w300)),
                const SizedBox(height: 50),
                const Text('POURQUOI CHOISIR 3CE ?', style: AppTextStyles.tag),
                const SizedBox(height: 20),
                ...[
                  'Equipe qualifiee et certifiee',
                  'Materiel aux normes internationales',
                  'Intervention rapide a Pointe-Noire',
                  'Devis gratuit sous 48h',
                  'Suivi de chantier garanti',
                ].map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(children: [
                    Container(width: 6, height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.orange, shape: BoxShape.circle)),
                    const SizedBox(width: 14),
                    Text(e, style: const TextStyle(
                      fontSize: 15, color: AppColors.light,
                      fontWeight: FontWeight.w300)),
                  ]),
                )),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ContactScreen())),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange,
                    foregroundColor: Colors.white, elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                  ),
                  child: const Text('DEMANDER UN DEVIS',
                    style: TextStyle(fontSize: 12, letterSpacing: 1.5, fontWeight: FontWeight.w500))),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}