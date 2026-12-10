import 'package:flutter/material.dart';
import 'package:family_tree_mobile/core/config/app_config.dart';

/// Renders either a bundled local asset (`assets/...`) or a network image,
/// falling back gracefully to [placeholder] on error or empty path.
class AppImage extends StatelessWidget {
  final String? source;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Widget? placeholder;
  final Widget Function(BuildContext, Widget, ImageChunkEvent?)? loadingBuilder;

  const AppImage({
    super.key,
    required this.source,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.placeholder,
    this.loadingBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final path = AppConfig.resolveMediaUrl(source);
    if (path == null || path.isEmpty) {
      return placeholder ?? const SizedBox.shrink();
    }

    if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        fit: fit,
        width: width,
        height: height,
        errorBuilder: (_, _, _) => placeholder ?? const SizedBox.shrink(),
      );
    }

    return Image.network(
      path,
      fit: fit,
      width: width,
      height: height,
      loadingBuilder: loadingBuilder,
      errorBuilder: (_, _, _) => placeholder ?? const SizedBox.shrink(),
    );
  }
}
