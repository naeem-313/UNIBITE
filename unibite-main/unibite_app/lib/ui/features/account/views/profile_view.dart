import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_labeled_field.dart';
import '../../../core/widgets/unibite_pill_button.dart';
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
            title: 'PROFILE',
            onBack: () => context.pop(),
            child: vm.loading
                ? const Center(child: CircularProgressIndicator())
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
      padding: EdgeInsets.fromLTRB(scale(30), scale(20), scale(30), scale(110)),
      children: [
        if (!vm.isBackendEnabled)
          Padding(
            padding: EdgeInsets.only(bottom: scale(16)),
            child: Text(
              'Sign in with Supabase configured to save your profile.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        _AvatarPicker(
          imageUrl: avatarUrl,
          busy: vm.saving,
          onTap: onPickAvatar,
        ),
        SizedBox(height: scale(35)),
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
        SizedBox(height: scale(28)),
        UnibitePillButton(
          label: vm.saving ? 'Saving…' : 'Save profile',
          onTap: vm.saving || !vm.isBackendEnabled ? null : onSave,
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
              width: scale(200),
              height: scale(200),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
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
                      size: scale(48),
                      color: Colors.black87,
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
