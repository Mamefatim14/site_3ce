import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/navbar.dart';
import '../widgets/hero_section.dart';
import '../widgets/stats_section.dart';
import '../widgets/about_section.dart';
import '../widgets/services_section.dart';
import '../widgets/realisations_section.dart';
import '../widgets/temoignages_section.dart';
import '../widgets/engagements_section.dart';
import '../widgets/partenaires_section.dart';
import '../widgets/faq_section.dart';
import '../widgets/cta_section.dart';
import '../widgets/footer_section.dart';
import '../widgets/whatsapp_button.dart';
import 'service_detail_screen.dart';
import 'contact_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _heroKey        = GlobalKey();
  final GlobalKey _servicesKey    = GlobalKey();
  final GlobalKey _aboutKey       = GlobalKey();
  final GlobalKey _realisationsKey = GlobalKey();
  final GlobalKey _contactKey     = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut);
    }
  }

  void _openContact() {
    Navigator.push(context,
      MaterialPageRoute(builder: (_) => const ContactScreen()));
  }

  void _openAbout() {
    Navigator.push(context,
      MaterialPageRoute(builder: (_) => const AboutScreen()));
  }

  void _openServiceDetail(String name, String icon, String desc) {
    Navigator.push(context,
      MaterialPageRoute(builder: (_) => ServiceDetailScreen(
        name: name, icon: icon, desc: desc)));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                const SizedBox(height: 70),

                // Hero
                Container(key: _heroKey,
                  child: HeroSection(
                    onServices: () => _scrollTo(_servicesKey),
                    onContact: _openContact,
                  )),

                // Stats
                const StatsSection(),

                // Services
                Container(key: _servicesKey,
                  child: ServicesSection(
                    onServiceTap: _openServiceDetail,
                  )),

                // Realisations
                Container(key: _realisationsKey,
                  child: const RealisationsSection()),

                // Temoignages
                const TemoignagesSection(),

                // A propos
                Container(key: _aboutKey,
                  child: AboutSection(
                    onLearnMore: _openAbout,
                  )),

                // Engagements
                const EngagementsSection(),

                // Partenaires
                const PartenairesSection(),

                // FAQ
                const FaqSection(),

                // CTA Contact
                Container(key: _contactKey,
                  child: CtaSection(
                    onContact: _openContact,
                  )),

                // Footer
                const FooterSection(),
              ],
            ),
          ),

          // Navbar fixe
          Navbar(
            onAccueil:  () => _scrollTo(_heroKey),
            onServices: () => _scrollTo(_servicesKey),
            onAPropos:  _openAbout,
            onContact:  _openContact,
          ),

          // Bouton WhatsApp flottant
          const WhatsappButton(),
        ],
      ),
    );
  }
}