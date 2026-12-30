import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/moments_repository.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';

class MomentsView extends StatefulWidget {
  const MomentsView({super.key});

  @override
  State<MomentsView> createState() => _MomentsViewState();
}

class _MomentsViewState extends State<MomentsView> {
  List<MomentPost> _posts = const [];
  bool _loading = true;
  String? _error;
  final Set<String> _pendingLikes = {};

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  Future<void> _loadPosts() async {
    try {
      final posts = await context.read<MomentsRepository>().getPublicPosts();
      if (!mounted) return;
      setState(() {
        _posts = posts;
        _error = null;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  Future<void> _toggleLike(MomentPost post) async {
    if (_pendingLikes.contains(post.id)) return;
    setState(() => _pendingLikes.add(post.id));
    try {
      await context.read<MomentsRepository>().setLiked(
        momentId: post.id,
        liked: !post.likedByMe,
      );
      await _loadPosts();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update like: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _pendingLikes.remove(post.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(
      child: Builder(
        builder: (context) {
          final scale = UnibiteLayoutScope.of(context).scale;
          return Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      padding: EdgeInsets.fromLTRB(
                        scale(22),
                        scale(18),
                        scale(14),
                        scale(5),
                      ),
                      color: unibiteCanvasColor(context),
                      child: SafeArea(
                        bottom: false,
                        child: Column(
                          children: [
                            Row(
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
                            Row(
                              children: [
                                Text(
                                  'For You',
                                  style: GoogleFonts.montserrat(
                                    fontSize: scale(22),
                                    fontWeight: FontWeight.w800,
                                    color: unibitePrimaryTextColor(context),
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () => context.push('/moments/new'),
                                  tooltip: 'Create a moment',
                                  icon: Icon(
                                    Icons.add,
                                    size: scale(30),
                                    color: unibitePrimaryTextColor(context),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: 1,
                              color: unibitePrimaryTextColor(context).withValues(alpha: 0.45),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (_loading)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (_error != null)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Could not load public moments.'),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: _loadPosts,
                                child: const Text('Try again'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (_posts.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(scale(25)),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.photo_camera_outlined,
                                size: scale(46),
                                color: unibiteBlue,
                              ),
                              SizedBox(height: scale(10)),
                              Text(
                                'No public moments yet. Share the first one!',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.montserrat(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: scale(12)),
                              FilledButton.icon(
                                onPressed: () => context.push('/moments/new'),
                                icon: const Icon(Icons.add),
                                label: const Text('Create a post'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        scale(16),
                        scale(12),
                        scale(16),
                        scale(100),
                      ),
                      sliver: SliverList.separated(
                        itemCount: _posts.length,
                        separatorBuilder: (_, _) => SizedBox(height: scale(15)),
                        itemBuilder: (context, index) {
                          final post = _posts[index];
                          return _MomentCard(
                            post: post,
                            scale: scale,
                            likeBusy: _pendingLikes.contains(post.id),
                            onLike: () => _toggleLike(post),
                          );
                        },
                      ),
                    ),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: scale(15),
                child: const UnibiteBottomNav(activeTab: UnibiteTab.moments),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MomentCard extends StatelessWidget {
  const _MomentCard({
    required this.post,
    required this.scale,
    required this.likeBusy,
    required this.onLike,
  });

  final MomentPost post;
  final double Function(double) scale;
  final bool likeBusy;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: unibitePrimaryTextColor(context).withValues(alpha: 0.12),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(scale(8), scale(8), scale(8), scale(6)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: scale(13),
                      backgroundColor: const Color(0xFFFFE1B5),
                      child: Text(
                        post.authorName.isEmpty
                            ? '?'
                            : post.authorName[0].toUpperCase(),
                        style: TextStyle(
                          color: unibiteBlue,
                          fontSize: scale(11),
                        ),
                      ),
                    ),
                    SizedBox(width: scale(8)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.authorName,
                            style: GoogleFonts.montserrat(
                              fontSize: scale(12),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'Wrote a review',
                            style: GoogleFonts.montserrat(
                              fontSize: scale(10),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      _timeLabel(post.createdAt),
                      style: TextStyle(
                        fontSize: scale(9),
                        color: unibitePrimaryTextColor(context).withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: scale(8)),
                Padding(
                  padding: EdgeInsets.only(left: scale(34)),
                  child: Container(
                    padding: EdgeInsets.all(scale(6)),
                    decoration: BoxDecoration(
                      color: unibiteSurfaceColor(context),
                      borderRadius: BorderRadius.circular(scale(17)),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(scale(14)),
                          child: Container(
                            width: scale(130),
                            height: scale(120),
                            color: unibiteCanvasColor(context),
                            child: Image.network(
                              post.imageUrl,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => const Center(
                                child: Icon(Icons.broken_image_outlined),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: scale(10)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Food photo',
                                style: GoogleFonts.montserrat(
                                  fontSize: scale(15),
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: scale(4)),
                              Text(
                                post.authorName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.montserrat(
                                  fontSize: scale(11),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: scale(7)),
                              Text(
                                'Public post',
                                style: GoogleFonts.montserrat(
                                  fontSize: scale(11),
                                  fontWeight: FontWeight.w700,
                                  color: unibiteRed,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: scale(4)),
                Padding(
                  padding: EdgeInsets.only(left: scale(34)),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(
                      scale(12),
                      scale(9),
                      scale(12),
                      scale(8),
                    ),
                    decoration: BoxDecoration(
                      color: unibiteSurfaceColor(context),
                      borderRadius: BorderRadius.circular(scale(17)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              post.likedByMe
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: scale(18),
                              color: unibiteRed,
                            ),
                            SizedBox(width: scale(5)),
                            Text(
                              '${post.likeCount}',
                              style: GoogleFonts.montserrat(
                                fontSize: scale(13),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const Spacer(),
                            TextButton.icon(
                              onPressed: likeBusy ? null : onLike,
                              icon: Icon(
                                post.likedByMe
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: scale(16),
                                color: unibiteRed,
                              ),
                              label: Text(post.likedByMe ? 'Liked' : 'Like'),
                            ),
                          ],
                        ),
                        if (post.caption.isNotEmpty)
                          Text(
                            post.caption,
                            style: GoogleFonts.montserrat(
                              fontSize: scale(12),
                              fontWeight: FontWeight.w500,
                              height: 1.35,
                            ),
                          )
                        else
                          Text(
                            'Shared a food photo',
                            style: GoogleFonts.montserrat(
                              fontSize: scale(12),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: scale(8)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _timeLabel(DateTime createdAt) {
    final elapsed = DateTime.now().difference(createdAt);
    if (elapsed.inMinutes < 1) return 'Just now';
    if (elapsed.inHours < 1) return '${elapsed.inMinutes}m ago';
    if (elapsed.inDays < 1) return '${elapsed.inHours}h ago';
    return '${elapsed.inDays}d ago';
  }
}
