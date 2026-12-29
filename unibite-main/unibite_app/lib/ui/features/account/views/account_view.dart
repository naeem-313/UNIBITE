import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../auth/view_models/auth_view_model.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_brand_footer.dart';
import '../../../core/widgets/unibite_pill_button.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: const _AccountBody());
  }
}

class _AccountBody extends StatelessWidget {
  const _AccountBody();

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      title: 'ACCOUNT',
      activeTab: UnibiteTab.account,
      child: Column(
        children: [
          SizedBox(height: scale(30)),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: scale(30)),
              children: [
                UnibitePillButton(
                  label: 'Profile',
                  onTap: () => context.push('/profile'),
                ),
                SizedBox(height: scale(16)),
                UnibitePillButton(
                  label: 'How It works',
                  leading: Icon(
                    Icons.info_outline,
                    size: scale(22),
                    color: Colors.black87,
                  ),
                  onTap: () => context.push('/how_it_works'),
                ),
                SizedBox(height: scale(16)),
                UnibitePillButton(
                  label: 'Term and Condition',
                  onTap: () => context.push('/terms'),
                ),
                SizedBox(height: scale(16)),
                UnibitePillButton(
                  label: 'Contact Us',
                  onTap: () => context.push('/contact_us'),
                ),
                SizedBox(height: scale(16)),
                UnibitePillButton(
                  label: 'Logout',
                  onTap: () async {
                    await context.read<AuthViewModel>().signOut();
                    if (context.mounted) context.go('/login');
                  },
                ),
              ],
            ),
          ),
          const UnibiteBrandFooter(),
          SizedBox(height: scale(80)),
        ],
      ),
    );
  }
}
