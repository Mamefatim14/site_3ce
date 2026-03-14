import 'package:flutter/material.dart';
import '../constants.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  static const List<Map<String, String>> _stats = [
    {'num': '15+',  'label': "ANNEES D'ACTIVITE"},
    {'num': '6',    'label': "DOMAINES D'EXPERTISE"},
    {'num': '100%', 'label': 'ENGAGEMENT QUALITE'},
    {'num': '360',  'label': 'SOLUTIONS COMPLETES'},
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;
    return Container(
      color: AppColors.orange,
      child: isWide
        ? Row(children: _stats.asMap().entries.map((e) =>
            Expanded(child: _StatItem(
              num: e.value['num']!,
              label: e.value['label']!,
              showBorder: e.key < _stats.length - 1,
            ))).toList())
        : Wrap(children: _stats.map((s) => SizedBox(
            width: MediaQuery.of(context).size.width / 2,
            child: _StatItem(num: s['num']!, label: s['label']!, showBorder: false)
          )).toList()),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String num, label;
  final bool showBorder;
  const _StatItem({required this.num, required this.label, required this.showBorder});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
      decoration: showBorder
        ? const BoxDecoration(border: Border(right: BorderSide(color: Color(0x33FFFFFF))))
        : null,
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(num, style: AppTextStyles.statNum),
        const SizedBox(height: 6),
        Text(label, style: AppTextStyles.statLabel, textAlign: TextAlign.center),
      ]),
    );
  }
}