import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_info_section.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: const _ContactUsBody());
  }
}

class _ContactUsBody extends StatelessWidget {
  const _ContactUsBody();

  static const _supportReasons = [
    'Technical issues',
    'Bug reports',
    'Food information corrections',
    'Feature suggestions',
    'Account-related assistance',
    'General inquiries',
  ];

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      title: 'Contact Us',
      showBottomNav: false,
      onBack: () => context.canPop() ? context.pop() : context.go('/account'),
      activeTab: UnibiteTab.account,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          scale(28),
          scale(15),
          scale(28),
          scale(110),
        ),
        children: [
          SizedBox(height: scale(20)),
          Text(
            'If you have any questions, suggestions, feedback, or technical '
            'issues regarding UNIbite, please feel free to contact us.',
            style: GoogleFonts.inter(fontSize: scale(14), height: 1.45),
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'Support Information',
            bullets: [
              'Email: supportunibite26@unibite.com',
              'Phone: +60 17-4633748',
              'Address: UNIbite Development Team, Malaysia',
            ],
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'Customer Support Services',
            body: 'Users may contact the support team for:',
            bullets: _supportReasons,
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'Social Media',
            body:
                'Stay connected with UNIbite through social media platforms '
                'for updates, announcements, and new features.',
            bullets: [
              'Instagram: @unibiteapp',
              'Facebook: UNIbite Official',
              'TikTok: @unibiteapp',
            ],
          ),
          SizedBox(height: scale(18)),
          const UnibiteInfoSection(
            heading: 'Response Time',
            body:
                'The UNIbite support team aims to respond to inquiries within '
                '24 to 48 hours during working days.',
          ),
        ],
      ),
    );
  }
}
