import 'package:flutter/material.dart';
import 'package:family_tree_mobile/widgets/common/app_image.dart';

class ProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final String initials;
  final double radius;
  final VoidCallback? onTap;

  const ProfileAvatar({
    super.key,
    this.imageUrl,
    required this.initials,
    this.radius = 48,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.trim().isNotEmpty;

    final content = CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFEDF7F2),
      child: hasImage
          ? ClipOval(
              child: AppImage(
                source: imageUrl!.trim(),
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                placeholder: _buildInitials(),
              ),
            )
          : _buildInitials(),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: content,
      );
    }

    return content;
  }

  Widget _buildInitials() {
    return Center(
      child: Text(
        initials.isNotEmpty ? initials : '?',
        style: TextStyle(
          fontSize: radius * 0.75,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF2D6A4F),
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}
