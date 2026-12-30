import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_info_section.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class TermsView extends StatelessWidget {
  const TermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: const _TermsBody());
  }
}

class _TermsBody extends StatelessWidget {
  const _TermsBody();

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      activeTab: UnibiteTab.account,
      title: 'Term & Condition',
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
          const UnibiteInfoSection(
            heading: 'Acceptance of Terms',
            body:
                'By using the UNIbite application, users agree to comply with '
                'and be bound by the following terms and conditions. If users do '
                'not agree with any part of these terms, they should discontinue '
                'using the application.',
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'Purpose of the Application',
            body:
                'UNIbite is developed to help university students discover '
                'affordable food options, compare meal prices, and receive food '
                'recommendations based on their preferences and budget. '
                'The application is intended for informational and '
                'recommendation purposes only.',
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'User Responsibilities',
            body: 'Users are responsible for:',
            bullets: [
              'Providing accurate information when using the application',
              'Using the application in a respectful and lawful manner',
              'Ensuring their device has a stable internet connection',
              'Verifying restaurant information before making purchases',
            ],
          ),
          SizedBox(height: scale(12)),
          const UnibiteInfoSection(
            heading: 'Users must not:',
            bullets: [
              'Misuse the application',
              'Attempt to hack or damage the system',
              'Upload harmful or inappropriate content',
              'Use the application for illegal purposes',
            ],
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'Recommendation System',
            body:
                'The food recommendations provided by UNIbite are generated '
                'automatically based on factors such as:',
            bullets: [
              'User budget',
              'Food preferences',
              'Restaurant popularity',
              'Location',
            ],
          ),
          SizedBox(height: scale(8)),
          Text(
            'Recommendations may vary for each user and do not guarantee '
            'user satisfaction.',
            style: GoogleFonts.inter(fontSize: scale(14), height: 1.45),
          ),
        ],
      ),
    );
  }
}
