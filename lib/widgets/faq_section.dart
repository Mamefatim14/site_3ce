import 'package:flutter/material.dart';
import '../constants.dart';

class FaqSection extends StatelessWidget {
  const FaqSection({super.key});

  static const _faqs = [
    {
      'q': 'Dans quels domaines intervenez-vous ?',
      'r': 'La 3CE intervient dans 6 domaines : electricite industrielle et tertiaire, froid et climatisation, genie civil, menuiserie aluminium, etudes et conseil, et import-export de materiel technique.',
    },
    {
      'q': 'Proposez-vous des devis gratuits ?',
      'r': 'Oui, tous nos devis sont gratuits et sans engagement. Contactez-nous via le formulaire ou par WhatsApp et nous vous repondrons sous 48 heures avec une estimation detaillee.',
    },
    {
      'q': 'Intervenez-vous en dehors de Pointe-Noire ?',
      'r': 'Notre siege est a Pointe-Noire mais nous pouvons intervenir sur l ensemble du territoire de la Republique du Congo selon la nature du projet.',
    },
    {
      'q': 'Quels sont vos delais d intervention ?',
      'r': 'Pour les urgences, nous intervenons sous 24 a 48 heures. Pour les projets de construction ou d installation, les delais sont definis lors de l etude et respectes contractuellement.',
    },
    {
      'q': 'Proposez-vous des contrats de maintenance ?',
      'r': 'Oui, nous proposons des contrats de maintenance preventive et curative annuels pour la climatisation, l electricite et la plomberie. C est la meilleure solution pour eviter les pannes.',
    },
    {
      'q': 'Comment obtenir un devis pour un gros chantier ?',
      'r': 'Pour les gros projets, notre bureau d etudes se deplace gratuitement sur site pour evaluer vos besoins et etablir un devis detaille avec planning d execution.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.mid,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 70),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('VOUS AVEZ DES QUESTIONS ?', style: AppTextStyles.tag),
          const SizedBox(height: 12),
          const Text('QUESTIONS\nFREQUENTES', style: AppTextStyles.h2),
          const SizedBox(height: 40),
          ..._faqs.map((faq) => _FaqItem(q: faq['q']!, r: faq['r']!)),
        ],
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  final String q, r;
  const _FaqItem({required this.q, required this.r});
  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.light.withOpacity(0.08)))),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _open = !_open),
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(widget.q,
                      style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w500,
                        color: _open ? AppColors.orange : AppColors.light)),
                  ),
                  AnimatedRotation(
                    turns: _open ? 0.25 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Icon(Icons.arrow_forward_ios,
                      size: 14,
                      color: _open ? AppColors.orange : AppColors.muted),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(widget.r,
                style: AppTextStyles.body.copyWith(fontSize: 14)),
            ),
            crossFadeState: _open
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }
}