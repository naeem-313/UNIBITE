import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_info_section.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class HowItWorksView extends StatelessWidget {
  const HowItWorksView({super.key});

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: const _HowItWorksBody());
  }
}

class _HowItWorksBody extends StatelessWidget {
  const _HowItWorksBody();

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      activeTab: UnibiteTab.account,
      title: 'How it works',
      showBottomNav: false,
      onBack: () => context.canPop() ? context.pop() : context.go('/account'),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          scale(28),
          scale(24),
          scale(28),
          scale(110),
        ),
        children: [
          Text(
            'How UNIbite Works',
            style: GoogleFonts.archivoBlack(
              fontSize: scale(16),
              color: Colors.black,
            ),
          ),
          SizedBox(height: scale(16)),
          const UnibiteInfoSection(
            heading: 'Introduction',
            body:
                'UNIbite helps university students find affordable meals based on their budget, food preferences, and location.',
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'User Opens the Application',
            body:
                'When users open UNIbite, they are taken to the home page where they can explore food categories, nearby restaurants, recommended meals, and budget filters.',
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'Main Features Available:',
            bullets: [
              'Food recommendation system',
              'Budget filter',
              'Restaurant search',
              'Category filtering',
              'Nearby food suggestions',
              'Student-friendly meal options',
            ],
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'User Selects Their Budget',
            body:
                'Users can filter meals according to their daily spending limit using the budget filtering system.',
            bullets: [
              'RM5 – RM10',
              'RM10 – RM15',
              'RM15 – RM20',
              'RM20 and above',
            ],
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'Food Recommendation Process',
            body: 'The system recommends meals based on:',
            bullets: [
              'User budget',
              'Food category preferences',
              'Restaurant ratings',
              'Popular meals',
              'Distance from user location',
            ],
          ),
        ],
      ),
    );
  }
}
