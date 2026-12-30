import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/settings/app_settings_view_model.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_brand_footer.dart';
import '../../../core/widgets/unibite_pill_button.dart';
import '../../../core/widgets/unibite_screen_shell.dart';
import '../../auth/view_models/auth_view_model.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return const UnibiteCanvas(child: _AccountBody());
  }
}

class _AccountBody extends StatelessWidget {
  const _AccountBody();

  void _showLanguageSheet(
    BuildContext context,
    AppSettingsViewModel? settings,
  ) {
    final current = settings?.language ?? 'English';
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Language',
                style: GoogleFonts.montserrat(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              for (final lang in const ['English', 'Bahasa Melayu'])
                ListTile(
                  title: Text(
                    lang,
                    style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
                  ),
                  trailing: current == lang
                      ? const Icon(Icons.check_circle, color: unibiteOrange)
                      : null,
                  onTap: () {
                    settings?.setLanguage(lang);
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Language set to $lang')),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final settings = context.watch<AppSettingsViewModel?>();
    final isDark = settings?.isDarkMode ?? false;

    return UnibiteScreenShell(
      title: 'Account',
      activeTab: UnibiteTab.account,
      showBackButton: false,
      showTitleUnderline: true,
      child: Column(
        children: [
          SizedBox(height: scale(18)),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: scale(26)),
              children: [
                UnibitePillButton(
                  label: 'Profile',
                  leading: Icon(
                    Icons.account_circle_outlined,
                    size: scale(25),
                    color: Colors.black,
                  ),
                  onTap: () => context.push('/profile'),
                ),
                SizedBox(height: scale(14)),
                UnibitePillButton(
                  label: 'Dark / Light Mode',
                  leading: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.nightlight_outlined,
                        size: scale(20),
                        color: Colors.black,
                      ),
                      SizedBox(width: scale(4)),
                      Icon(
                        Icons.wb_sunny_outlined,
                        size: scale(20),
                        color: Colors.black,
                      ),
                    ],
                  ),
                  trailing: _ThemeTogglePill(isDark: isDark),
                  onTap: () => settings?.toggleDarkMode(),
                ),
                SizedBox(height: scale(14)),
                UnibitePillButton(
                  label: 'Languages',
                  leading: Icon(
                    Icons.language,
                    size: scale(24),
                    color: Colors.black,
                  ),
                  trailing: Icon(
                    Icons.arrow_upward,
                    size: scale(22),
                    color: Colors.black,
                  ),
                  onTap: () => _showLanguageSheet(context, settings),
                ),
                SizedBox(height: scale(14)),
                UnibitePillButton(
                  label: 'How It works',
                  leading: Container(
                    width: scale(28),
                    height: scale(28),
                    decoration: BoxDecoration(
                      color: unibiteSurfaceColor(context),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.info,
                        size: scale(18),
                        color: unibitePrimaryTextColor(context),
                      ),
                    ),
                  ),
                  onTap: () => context.push('/how_it_works'),
                ),
                SizedBox(height: scale(14)),
                UnibitePillButton(
                  label: 'Term and Condition',
                  leading: Icon(
                    Icons.menu_book_outlined,
                    size: scale(24),
                    color: Colors.black,
                  ),
                  onTap: () => context.push('/terms'),
                ),
                SizedBox(height: scale(14)),
                UnibitePillButton(
                  label: 'Contact Us',
                  leading: Icon(
                    Icons.call_outlined,
                    size: scale(24),
                    color: Colors.black,
                  ),
                  onTap: () => context.push('/contact_us'),
                ),
                SizedBox(height: scale(14)),
                UnibitePillButton(
                  label: 'Logout',
                  leading: Icon(
                    Icons.logout,
                    size: scale(24),
                    color: Colors.black,
                  ),
                  onTap: () async {
                    final auth = context.read<AuthViewModel?>();
                    if (auth != null) {
                      await auth.signOut();
                    }
                    if (context.mounted) context.go('/login');
                  },
                ),
              ],
            ),
          ),
          const UnibiteBrandFooter(),
          SizedBox(height: scale(78)),
        ],
      ),
    );
  }
}

class _ThemeTogglePill extends StatelessWidget {
  const _ThemeTogglePill({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Container(
      width: scale(46),
      height: scale(24),
      decoration: BoxDecoration(
        color: isDark ? Colors.white : Colors.black,
        borderRadius: BorderRadius.circular(scale(6)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? Colors.white : Colors.black,
                borderRadius: BorderRadius.horizontal(
                  left: Radius.circular(scale(5)),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? Colors.black : Colors.white,
                borderRadius: BorderRadius.horizontal(
                  right: Radius.circular(scale(5)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
