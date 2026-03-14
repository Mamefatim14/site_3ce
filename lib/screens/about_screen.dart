import 'package:flutter/material.dart';
import '../constants.dart';
import 'contact_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
                const Text('A PROPOS DE NOUS', style: AppTextStyles.tag),
                const SizedBox(height: 16),
                RichText(text: const TextSpan(
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.w700,
                    color: AppColors.light, height: 1.1),
                  children: [
                    TextSpan(text: 'COMPAGNIE\nCOMMERCIALE DE\nCONSTRUCTION ET D'),
                    TextSpan(text: "'ETUDES",
                      style: TextStyle(color: AppColors.orange)),
                  ],
                )),
              ],
            ),
          ),
          Container(
            color: AppColors.dark,
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('NOTRE HISTOIRE', style: AppTextStyles.tag),
                const SizedBox(height: 20),
                const Text(
                  "Fondee et dirigee par Monsieur Moussa DIONE, la Compagnie "
                  "Commerciale de Construction et d'Etudes (3CE) est une "
                  "societe a responsabilite limitee unipersonnelle enregistree "
                  "a Pointe-Noire, Republique du Congo.",
                  style: TextStyle(fontSize: 16, color: AppColors.light,
                    height: 1.9, fontWeight: FontWeight.w300)),
                const SizedBox(height: 50),
                const Text('INFORMATIONS LEGALES', style: AppTextStyles.tag),
                const SizedBox(height: 20),
                ...[
                  ['Denomination', "Compagnie Commerciale de Construction et d'Etudes"],
                  ['Sigle', '3CE S.A.R.L.U'],
                  ['Forme juridique', 'SARL Unipersonnelle'],
                  ['Capital social', '1 000 000 Francs CFA'],
                  ['Siege social', 'B.P. 1297, Pointe-Noire, Congo'],
                  ['Gerant', 'Monsieur Moussa DIONE'],
                  ['Notaire', 'Maitre Noel MOUNTOU, Pointe-Noire'],
                ].map((e) => Container(
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Color(0x14FFFFFF)))),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(children: [
                    SizedBox(width: 180,
                      child: Text(e[0].toUpperCase(),
                        style: const TextStyle(fontSize: 11, color: AppColors.muted, letterSpacing: 1))),
                    Expanded(child: Text(e[1],
                      style: const TextStyle(fontSize: 14, color: AppColors.light))),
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
                  child: const Text('NOUS CONTACTER',
                    style: TextStyle(fontSize: 12, letterSpacing: 1.5, fontWeight: FontWeight.w500))),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}