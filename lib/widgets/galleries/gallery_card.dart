import 'package:flutter/material.dart';
import 'package:family_tree_mobile/features/galleries/models/gallery.dart';
import 'package:family_tree_mobile/widgets/common/app_image.dart';
import 'gallery_photo_viewer.dart';

class GalleryCard extends StatelessWidget {
  final Gallery gallery;
  final VoidCallback? onTap;

  const GalleryCard({
    super.key,
    required this.gallery,
    this.onTap,
  });

  void _openCarousel(BuildContext context) {
    final photos = <String>[];
    final cover = gallery.effectiveCoverPhoto;

    // Gather all photos; include cover only once at the front
    if (gallery.photos.isNotEmpty) {
      photos.addAll(gallery.photos);
    } else if (cover != null && cover.isNotEmpty) {
      photos.add(cover);
    }

    if (photos.isEmpty) return;

    GalleryPhotoViewer.show(
      context,
      title: gallery.title,
      photos: photos,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cover = gallery.effectiveCoverPhoto;
    final photoCount = gallery.photos.length;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap ?? () => _openCarousel(context),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: const Color(0xFFEBF0EC),
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Cover image (fills ~70% of card) ──────────────────────
                Expanded(
                  flex: 7,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Cover photo or placeholder
                      (cover != null && cover.isNotEmpty)
                          ? AppImage(
                              source: cover,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return _buildPlaceholder(icon: Icons.photo_library_outlined);
                              },
                              placeholder: _buildPlaceholder(
                                icon: Icons.broken_image_outlined,
                              ),
                            )
                          : _buildPlaceholder(icon: Icons.photo_library_outlined),

                      // Bottom gradient for legibility of overlay text
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: const [0.45, 1.0],
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.55),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Photo count badge (top-right)
                      if (photoCount > 0)
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.60),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.photo_camera_back_outlined,
                                  size: 11,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '$photoCount',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // ── Title + description (bottom ~30%) ─────────────────────
                Expanded(
                  flex: 3,
                  child: Container(
                    color: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          gallery.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B4332),
                            height: 1.25,
                          ),
                        ),
                        if (gallery.description != null &&
                            gallery.description!.trim().isNotEmpty) ...[
                          const SizedBox(height: 3),
                          Text(
                            gallery.description!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                              height: 1.2,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder({required IconData icon}) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE8EFEA), Color(0xFFD8E2DC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(
          icon,
          size: 36,
          color: const Color(0xFF2D6A4F).withValues(alpha: 0.5),
        ),
      ),
    );
  }
}
