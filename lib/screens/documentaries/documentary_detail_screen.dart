import 'package:flutter/material.dart';
import 'package:family_tree_mobile/core/database/database.dart';
import 'package:family_tree_mobile/features/documentaries/models/documentary.dart';
import 'package:family_tree_mobile/features/documentaries/repositories/documentary_repository.dart';
import 'package:family_tree_mobile/features/documentaries/services/documentary_api_service.dart';
import 'dart:io' show Platform, Process;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:family_tree_mobile/screens/documentaries/documentary_form_screen.dart';
import 'package:family_tree_mobile/widgets/documentaries/documentary_video_player.dart';
import 'package:family_tree_mobile/widgets/galleries/gallery_photo_viewer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class DocumentaryDetailScreen extends StatefulWidget {
  final Documentary documentary;
  final DocumentaryRepository? repository;

  const DocumentaryDetailScreen({
    super.key,
    required this.documentary,
    this.repository,
  });

  @override
  State<DocumentaryDetailScreen> createState() => _DocumentaryDetailScreenState();
}

class _DocumentaryDetailScreenState extends State<DocumentaryDetailScreen> {
  late Documentary _documentary;
  late final DocumentaryRepository _repository;
  bool _isDeleting = false;
  String? _youtubeVideoId;

  @override
  void initState() {
    super.initState();
    _documentary = widget.documentary;
    _repository = widget.repository ?? DocumentaryRepository(database: AppDatabase());
    _initYoutubeVideoId();
  }

  void _initYoutubeVideoId() {
    final url = _documentary.videoUrl;
    if (url != null && url.isNotEmpty) {
      _youtubeVideoId = YoutubePlayerController.convertUrlToId(url);
    } else {
      _youtubeVideoId = null;
    }
  }

  Future<void> _editDocumentary() async {
    final result = await Navigator.of(context).push<Documentary>(
      MaterialPageRoute(
        builder: (_) => DocumentaryFormScreen(
          initial: _documentary,
          repository: _repository,
        ),
      ),
    );

    if (result != null && mounted) {
      setState(() {
        _documentary = result;
        _initYoutubeVideoId();
      });
    }
  }

  Future<void> _confirmDelete() async {
    final tokenController = TextEditingController();
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Documentary'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Are you sure you want to delete this documentary? This action cannot be undone.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: tokenController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'API Token (optional)',
                hintText: 'Bearer token if auth required',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[700],
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete == true && mounted) {
      setState(() => _isDeleting = true);
      try {
        final token = tokenController.text.trim();
        await _repository.deleteDocumentary(
          _documentary.id,
          token: token.isNotEmpty ? token : null,
        );

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Documentary deleted successfully'),
            backgroundColor: Color(0xFF2D6A4F),
          ),
        );
        Navigator.of(context).pop(true); // Pop with deleted = true
      } catch (e) {
        if (!mounted) return;
        String errorMsg = 'Failed to delete documentary';
        if (e is DocumentaryApiException) {
          errorMsg = e.message;
        } else {
          errorMsg = e.toString();
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMsg),
            backgroundColor: Colors.red[700],
          ),
        );
      } finally {
        if (mounted) {
          setState(() => _isDeleting = false);
        }
      }
    }
  }

  Future<void> _launchVideoUrl(String? urlString) async {
    if (urlString == null || urlString.trim().isEmpty) return;

    String target = urlString.trim();
    if (!target.startsWith('http://') && !target.startsWith('https://')) {
      target = 'https://$target';
    }

    final uri = Uri.tryParse(target);
    if (uri == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid video URL'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
      return;
    }

    bool launched = false;
    try {
      launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        launched = await launchUrl(uri);
      }
    } catch (_) {
      // Platform channel error (e.g. running process before full recompile with native plugins)
      launched = false;
    }

    // Fallback: If plugin platform channel is unavailable, use standard OS command
    if (!launched) {
      try {
        if (!kIsWeb && Platform.isLinux) {
          final result = await Process.run('xdg-open', [target]);
          launched = result.exitCode == 0;
        } else if (!kIsWeb && Platform.isMacOS) {
          final result = await Process.run('open', [target]);
          launched = result.exitCode == 0;
        } else if (!kIsWeb && Platform.isWindows) {
          final result = await Process.run('cmd', ['/c', 'start', '', target]);
          launched = result.exitCode == 0;
        }
      } catch (_) {
        launched = false;
      }
    }

    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open video URL: $target'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = _documentary.status ?? 'published';

    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1B4332),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Documentary Details',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          if (_documentary.hasVideo)
            IconButton(
              icon: const Icon(Icons.open_in_browser_rounded, color: Color(0xFF2D6A4F)),
              tooltip: 'Open Video in Browser',
              onPressed: () => _launchVideoUrl(_documentary.videoUrl),
            ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Color(0xFF2D6A4F)),
            tooltip: 'Edit Documentary',
            onPressed: _isDeleting ? null : _editDocumentary,
          ),
          IconButton(
            icon: _isDeleting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.red),
                  )
                : Icon(Icons.delete_outline_rounded, color: Colors.red[700]),
            tooltip: 'Delete Documentary',
            onPressed: _isDeleting ? null : _confirmDelete,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero / Cover Photo
            if (_documentary.effectiveCoverPhoto != null)
              GestureDetector(
                onTap: () {
                  if (_documentary.photos.isNotEmpty) {
                    GalleryPhotoViewer.show(
                      context,
                      title: _documentary.title,
                      photos: _documentary.photos,
                      initialIndex: 0,
                    );
                  }
                },
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.network(
                          _documentary.effectiveCoverPhoto!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: const Color(0xFFE8F5E9),
                              child: const Center(
                                child: Icon(
                                  Icons.image_not_supported_outlined,
                                  size: 48,
                                  color: Color(0xFF2D6A4F),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Positioned(
                        bottom: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.fullscreen_rounded, size: 16, color: Colors.white),
                              const SizedBox(width: 4),
                              Text(
                                '${_documentary.photos.length} ${_documentary.photos.length == 1 ? 'photo' : 'photos'}',
                                style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badges
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2D6A4F).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          status.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2D6A4F),
                          ),
                        ),
                      ),
                      if (_documentary.personId != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.blueGrey.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            'Person #${_documentary.personId}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                      ],
                      const Spacer(),
                      if (_documentary.createdAt != null)
                        Text(
                          _formatDate(_documentary.createdAt!),
                          style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Title
                  Text(
                    _documentary.title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1B4332),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Video Player Section
                  if (_documentary.hasVideo)
                    _buildVideoSection(),

                  // Content
                  if (_documentary.content != null && _documentary.content!.isNotEmpty) ...[
                    const Text(
                      'Story & Background',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B4332),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _documentary.content!,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey[800],
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Photo Gallery Carousel / Thumbnails
                  if (_documentary.photos.length > 1) ...[
                    const Text(
                      'Attached Photos',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B4332),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 100,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _documentary.photos.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final photo = _documentary.photos[index];
                          return GestureDetector(
                            onTap: () {
                              GalleryPhotoViewer.show(
                                context,
                                title: _documentary.title,
                                photos: _documentary.photos,
                                initialIndex: index,
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: AspectRatio(
                                aspectRatio: 1,
                                child: Image.network(
                                  photo,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.broken_image_outlined, size: 24),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.smart_display_rounded, color: Color(0xFF2D6A4F), size: 20),
            const SizedBox(width: 8),
            const Text(
              'Watch Video Documentary',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B4332),
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF2D6A4F).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.play_circle_outline, color: Color(0xFF2D6A4F), size: 14),
                  SizedBox(width: 4),
                  Text(
                    'In-App Player',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D6A4F),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: _buildVideoContent(),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildVideoContent() {
    final videoUrl = _documentary.videoUrl;
    if (videoUrl == null || videoUrl.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final thumbnailUrl = _youtubeVideoId != null
        ? 'https://img.youtube.com/vi/$_youtubeVideoId/hqdefault.jpg'
        : _documentary.effectiveCoverPhoto;

    return DocumentaryVideoPlayer(
      videoUrl: videoUrl,
      thumbnailUrl: thumbnailUrl,
      title: _documentary.title,
    );
  }


  static String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final day = date.day.toString().padLeft(2, '0');
    final month = months[date.month - 1];
    return '$day $month ${date.year}';
  }
}
