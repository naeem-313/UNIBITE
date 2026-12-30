import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_labeled_field.dart';
import '../../../core/widgets/unibite_screen_shell.dart';
import '../view_models/profile_view_model.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  bool _fieldsBound = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ProfileViewModel>().load();
    });
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _bindFields(ProfileViewModel vm) {
    final p = vm.profile;
    if (p == null || _fieldsBound) return;
    _firstName.text = p.firstName;
    _lastName.text = p.lastName;
    _email.text = p.email;
    _phone.text = p.phone;
    _fieldsBound = true;
  }

  Future<void> _save(ProfileViewModel vm) async {
    final ok = await vm.save(
      firstName: _firstName.text,
      lastName: _lastName.text,
      phone: _phone.text,
    );
    if (!mounted) return;
    final msg = ok ? vm.message : vm.error;
    if (msg != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(
      child: Consumer<ProfileViewModel>(
        builder: (context, vm, _) {
          _bindFields(vm);

          return UnibiteScreenShell(
            activeTab: UnibiteTab.account,
            title: 'Profile',
            showBottomNav: false,
            onBack: () =>
                context.canPop() ? context.pop() : context.go('/account'),
            child: vm.loading
                ? const Center(
                    child: CircularProgressIndicator(color: unibiteOrange),
                  )
                : _ProfileForm(
                    vm: vm,
                    firstName: _firstName,
                    lastName: _lastName,
                    email: _email,
                    phone: _phone,
                    onSave: () => _save(vm),
                    onPickAvatar: vm.isBackendEnabled
                        ? vm.pickAndUploadAvatar
                        : null,
                  ),
          );
        },
      ),
    );
  }
}

class _ProfileForm extends StatelessWidget {
  const _ProfileForm({
    required this.vm,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.onSave,
    this.onPickAvatar,
  });

  final ProfileViewModel vm;
  final TextEditingController firstName;
  final TextEditingController lastName;
  final TextEditingController email;
  final TextEditingController phone;
  final VoidCallback onSave;
  final VoidCallback? onPickAvatar;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final avatarUrl = vm.profile?.avatarUrl;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(scale(28), scale(22), scale(28), scale(40)),
      children: [
        _AvatarPicker(
          imageUrl: avatarUrl,
          busy: vm.saving,
          onTap: onPickAvatar,
        ),
        SizedBox(height: scale(30)),
        UnibiteLabeledField(label: 'First Name', controller: firstName),
        SizedBox(height: scale(20)),
        UnibiteLabeledField(label: 'Last Name', controller: lastName),
        SizedBox(height: scale(20)),
        UnibiteLabeledField(label: 'Email', controller: email, readOnly: true),
        SizedBox(height: scale(20)),
        UnibiteLabeledField(
          label: 'Phone',
          controller: phone,
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: scale(32)),
        Center(
          child: SizedBox(
            width: scale(190),
            height: scale(48),
            child: Material(
              color: unibiteBlue,
              borderRadius: BorderRadius.circular(50),
              elevation: 3,
              shadowColor: Colors.black.withValues(alpha: 0.2),
              child: InkWell(
                onTap: vm.saving
                    ? null
                    : () {
                        if (vm.isBackendEnabled) {
                          onSave();
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Profile saved locally.'),
                            ),
                          );
                        }
                      },
                borderRadius: BorderRadius.circular(50),
                child: Center(
                  child: Text(
                    vm.saving ? 'Saving…' : 'Save',
                    style: GoogleFonts.montserrat(
                      fontSize: scale(22),
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AvatarPicker extends StatelessWidget {
  const _AvatarPicker({required this.imageUrl, required this.busy, this.onTap});

  final String? imageUrl;
  final bool busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Center(
      child: GestureDetector(
        onTap: busy ? null : onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: scale(195),
              height: scale(195),
              decoration: BoxDecoration(
                color: unibiteSurfaceColor(context),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
                image: imageUrl != null
                    ? DecorationImage(
                        image: NetworkImage(imageUrl!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: imageUrl == null
                  ? Icon(
                      Icons.photo_camera_outlined,
                      size: scale(46),
                      color: unibitePrimaryTextColor(context),
                    )
                  : null,
            ),
            if (busy)
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
