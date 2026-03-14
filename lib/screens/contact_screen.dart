import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});
  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey   = GlobalKey<FormState>();
  final _nomCtrl   = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _telCtrl   = TextEditingController();
  final _msgCtrl   = TextEditingController();
  String _service  = 'Electricite industrielle';
  bool _sent       = false;
  bool _loading    = false;

  // Numéro WhatsApp du gérant
  static const _gerantWa = '242069631010';

  final _services = [
    'Electricite industrielle',
    'Froid et climatisation',
    'Genie civil',
    'Menuiserie aluminium',
    'Etudes et conseil',
    'Import-Export',
  ];

  @override
  void dispose() {
    _nomCtrl.dispose();
    _emailCtrl.dispose();
    _telCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    // Message WhatsApp formaté pour le gérant
    final msg =
      '🔔 *NOUVELLE DEMANDE DE DEVIS — 3CE*\n\n'
      '👤 *Nom :* ${_nomCtrl.text.trim()}\n'
      '📧 *Email :* ${_emailCtrl.text.trim()}\n'
      '📞 *Tel :* ${_telCtrl.text.isEmpty ? "Non renseigne" : _telCtrl.text.trim()}\n'
      '🔧 *Service :* $_service\n\n'
      '💬 *Message :*\n${_msgCtrl.text.trim()}\n\n'
      '📅 *Date :* ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';

    final url = Uri.parse(
      'https://wa.me/$_gerantWa?text=${Uri.encodeComponent(msg)}');

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }

    setState(() {
      _loading = false;
      _sent = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SingleChildScrollView(
        child: Column(children: [
          // Header
          Container(
            color: AppColors.mid,
            padding: const EdgeInsets.fromLTRB(40, 60, 40, 60),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Row(children: [
                    Text('← ', style: TextStyle(
                      color: AppColors.orange, fontSize: 16)),
                    Text('RETOUR', style: TextStyle(
                      color: AppColors.orange, fontSize: 11,
                      letterSpacing: 2)),
                  ]),
                ),
                const SizedBox(height: 40),
                const Text('CONTACTEZ-NOUS', style: AppTextStyles.tag),
                const SizedBox(height: 16),
                RichText(text: const TextSpan(
                  style: TextStyle(
                    fontSize: 40, fontWeight: FontWeight.w700,
                    color: AppColors.light, height: 1.1),
                  children: [
                    TextSpan(text: 'DEMANDE DE\n'),
                    TextSpan(text: 'DEVIS GRATUIT',
                      style: TextStyle(color: AppColors.orange)),
                  ],
                )),
                const SizedBox(height: 20),
                // Info bandeau
                Container(
                  padding: const EdgeInsets.all(14),
                  color: const Color(0xFF25D366).withOpacity(0.12),
                  child: const Row(children: [
                    Text('💬', style: TextStyle(fontSize: 16)),
                    SizedBox(width: 10),
                    Expanded(child: Text(
                      'Votre demande sera envoyee directement sur '
                      'le WhatsApp du gerant Moussa DIONE.',
                      style: TextStyle(fontSize: 12,
                        color: AppColors.muted, height: 1.5))),
                  ]),
                ),
              ],
            ),
          ),

          // Formulaire ou succès
          Container(
            color: AppColors.dark,
            padding: const EdgeInsets.all(40),
            child: _sent ? _success() : _form(),
          ),
        ]),
      ),
    );
  }

  Widget _success() {
    return Center(child: Column(children: [
      const SizedBox(height: 40),
      // Icone succès
      Container(
        width: 80, height: 80,
        decoration: const BoxDecoration(
          color: Color(0xFF25D366),
          shape: BoxShape.circle),
        child: const Icon(Icons.check, color: Colors.white, size: 40),
      ),
      const SizedBox(height: 30),
      const Text('DEMANDE ENVOYEE !', style: TextStyle(
        fontSize: 28, fontWeight: FontWeight.w700,
        color: AppColors.light, letterSpacing: 1)),
      const SizedBox(height: 16),
      const Text(
        'Votre demande a ete envoyee sur WhatsApp\n'
        'a Moussa DIONE.\n\n'
        'Vous recevrez une reponse dans les 48 heures.',
        style: AppTextStyles.body,
        textAlign: TextAlign.center),
      const SizedBox(height: 16),
      // Numéro affiché
      Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.orange.withOpacity(0.3))),
        child: const Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.phone, color: AppColors.orange, size: 16),
          SizedBox(width: 8),
          Text('+242 06 963 1010',
            style: TextStyle(
              fontSize: 15, color: AppColors.light,
              fontWeight: FontWeight.w500)),
        ]),
      ),
      const SizedBox(height: 40),
      ElevatedButton(
        onPressed: () => Navigator.pop(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.white, elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: 36, vertical: 18),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero),
        ),
        child: const Text("RETOUR A L'ACCUEIL",
          style: TextStyle(fontSize: 12, letterSpacing: 1.5))),
    ]));
  }

  Widget _form() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('VOS INFORMATIONS', style: AppTextStyles.tag),
          const SizedBox(height: 24),
          _field('Nom complet *', _nomCtrl, false,
            validator: (v) =>
              v!.isEmpty ? 'Veuillez entrer votre nom' : null),
          const SizedBox(height: 16),
          _field('Email *', _emailCtrl, false,
            validator: (v) =>
              !v!.contains('@') ? 'Email invalide' : null),
          const SizedBox(height: 16),
          _field('Telephone (optionnel)', _telCtrl, false),
          const SizedBox(height: 24),
          const Text('VOTRE DEMANDE', style: AppTextStyles.tag),
          const SizedBox(height: 16),
          // Dropdown service
          Container(
            decoration: BoxDecoration(
              color: AppColors.mid,
              border: Border.all(
                color: AppColors.muted.withOpacity(0.3))),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _service,
                isExpanded: true,
                dropdownColor: AppColors.mid,
                style: const TextStyle(
                  color: AppColors.light, fontSize: 14),
                items: _services.map((s) => DropdownMenuItem(
                  value: s, child: Text(s))).toList(),
                onChanged: (v) => setState(() => _service = v!),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _field('Votre message *', _msgCtrl, true,
            validator: (v) =>
              v!.isEmpty ? 'Veuillez ecrire votre message' : null),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _loading ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.orange,
                foregroundColor: Colors.white, elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero),
              ),
              child: _loading
                ? const SizedBox(
                    width: 22, height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2))
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('💬', style: TextStyle(fontSize: 16)),
                      SizedBox(width: 10),
                      Text('ENVOYER VIA WHATSAPP',
                        style: TextStyle(fontSize: 13,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w500)),
                    ]),
            ),
          ),
          const SizedBox(height: 16),
          // Note bas de page
          const Center(
            child: Text(
              'En cliquant, WhatsApp s\'ouvrira avec votre demande\n'
              'prete a etre envoyee au gerant.',
              style: TextStyle(fontSize: 11,
                color: AppColors.muted, height: 1.5),
              textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl, bool multi,
      {String? Function(String?)? validator}) {
    return TextFormField(
      controller: ctrl,
      maxLines: multi ? 5 : 1,
      validator: validator,
      style: const TextStyle(color: AppColors.light, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: AppColors.muted, fontSize: 13),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(
            color: AppColors.muted.withOpacity(0.3))),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: AppColors.orange)),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: Colors.red)),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: Colors.red)),
        filled: true,
        fillColor: AppColors.mid,
      ),
    );
  }
}