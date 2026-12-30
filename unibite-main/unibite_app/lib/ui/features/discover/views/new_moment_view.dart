import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/moments_repository.dart';
import '../../../core/layout/unibite_layout.dart';

class NewMomentView extends StatefulWidget {
  const NewMomentView({super.key});

  @override
  State<NewMomentView> createState() => _NewMomentViewState();
}

class _NewMomentViewState extends State<NewMomentView> {
  final _caption = TextEditingController();
  XFile? _photo;
  Uint8List? _photoBytes;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _caption.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final photo = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (photo != null) {
      final bytes = await photo.readAsBytes();
      if (mounted)
        setState(() {
          _photo = photo;
          _photoBytes = bytes;
        });
    }
  }

  Future<void> _post() async {
    if (_photo == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Add a food photo first.')));
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await context.read<MomentsRepository>().createPost(
        image: _photoBytes!,
        fileName: _photo!.name,
        caption: _caption.text,
      );
      if (mounted) context.go('/moments');
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(
      child: Builder(
        builder: (context) {
          final scale = UnibiteLayoutScope.of(context).scale;
          return SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    scale(22),
                    scale(12),
                    scale(22),
                    scale(14),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: scale(42)),
                      const Spacer(),
                      Text(
                        'Moments',
                        style: GoogleFonts.montserrat(
                          fontSize: scale(26),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(width: scale(42)),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: scale(22)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'New Post',
                              style: GoogleFonts.montserrat(
                                fontSize: scale(20),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () => context.pop(),
                              icon: const Icon(Icons.close),
                            ),
                          ],
                        ),
                        SizedBox(height: scale(16)),
                        InkWell(
                          onTap: _pickPhoto,
                          borderRadius: BorderRadius.circular(scale(18)),
                          child: Container(
                            height: scale(185),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: unibiteSurfaceColor(context),
                              border: Border.all(
                                color: const Color(0xFFE4DCCF),
                              ),
                              borderRadius: BorderRadius.circular(scale(18)),
                            ),
                            child: _photoBytes == null
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.upload_rounded,
                                        size: scale(32),
                                        color: unibitePrimaryTextColor(context).withValues(alpha: 0.7),
                                      ),
                                      SizedBox(height: scale(8)),
                                      Text(
                                        'Upload Media',
                                        style: GoogleFonts.montserrat(
                                          fontSize: scale(13),
                                          fontWeight: FontWeight.w700,
                                          color: unibitePrimaryTextColor(context).withValues(alpha: 0.7),
                                        ),
                                      ),
                                      SizedBox(height: scale(4)),
                                      Text(
                                        'Choose a photo of your food',
                                        style: TextStyle(
                                          fontSize: scale(11),
                                          color: unibitePrimaryTextColor(context).withValues(alpha: 0.6),
                                        ),
                                      ),
                                    ],
                                  )
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                      scale(18),
                                    ),
                                    child: Image.memory(
                                      _photoBytes!,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                          ),
                        ),
                        SizedBox(height: scale(20)),
                        Text(
                          'Share your review here',
                          style: GoogleFonts.montserrat(
                            fontSize: scale(13),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: scale(9)),
                        TextField(
                          controller: _caption,
                          maxLines: 6,
                          maxLength: 300,
                          decoration: InputDecoration(
                            hintText: 'Add your caption...',
                            filled: true,
                            fillColor: unibiteSurfaceColor(context),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(scale(18)),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.all(scale(15)),
                          ),
                        ),
                        if (_error != null)
                          Padding(
                            padding: EdgeInsets.only(top: scale(8)),
                            child: Text(
                              _error!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        SizedBox(height: scale(10)),
                        Center(
                          child: Text(
                            'Your post will be shared publicly.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: scale(10),
                              color: unibitePrimaryTextColor(context).withValues(alpha: 0.6),
                            ),
                          ),
                        ),
                        SizedBox(height: scale(18)),
                        SizedBox(
                          width: double.infinity,
                          height: scale(48),
                          child: FilledButton(
                            onPressed: _busy ? null : _post,
                            style: FilledButton.styleFrom(
                              backgroundColor: unibiteBlue,
                              shape: const StadiumBorder(),
                            ),
                            child: Text(
                              _busy ? 'Posting…' : 'Post',
                              style: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: scale(26)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
