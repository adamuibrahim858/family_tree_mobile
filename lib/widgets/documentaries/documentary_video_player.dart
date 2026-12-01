import 'dart:async';
import 'package:flutter/material.dart';
import 'package:family_tree_mobile/widgets/common/app_image.dart';

/// Offline prototype documentary player widget.
/// Simulates playback locally with zero external API or network stream calls.
class DocumentaryVideoPlayer extends StatefulWidget {
  final String videoUrl;
  final String? thumbnailUrl;
  final String? title;

  const DocumentaryVideoPlayer({
    super.key,
    required this.videoUrl,
    this.thumbnailUrl,
    this.title,
  });

  @override
  State<DocumentaryVideoPlayer> createState() => _DocumentaryVideoPlayerState();
}

class _DocumentaryVideoPlayerState extends State<DocumentaryVideoPlayer> {
  bool _isPlaying = false;
  bool _isPaused = false;
  int _elapsedSeconds = 0;
  static const int _totalDurationSeconds = 185;
  Timer? _ticker;

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _startPlayback() {
    setState(() {
      _isPlaying = true;
      _isPaused = false;
    });
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _isPaused) return;
      setState(() {
        if (_elapsedSeconds < _totalDurationSeconds) {
          _elapsedSeconds++;
        } else {
          _elapsedSeconds = 0;
          _isPaused = true;
        }
      });
    });
  }

  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
    });
  }

  String _formatDuration(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          color: Colors.black,
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_isPlaying) {
      return Container(
        key: const Key('in_app_video_active'),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0D2818), Color(0xFF1B4332), Color(0xFF081C15)],
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'PROTOTYPE PLAYBACK',
                      style: TextStyle(
                        color: Color(0xFF95D5B2),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      widget.title ?? 'Family Documentary',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  IconButton(
                    onPressed: _togglePause,
                    iconSize: 48,
                    color: Colors.white,
                    icon: Icon(
                      _isPaused
                          ? Icons.play_circle_filled_rounded
                          : Icons.pause_circle_filled_rounded,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 10,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LinearProgressIndicator(
                    value: _elapsedSeconds / _totalDurationSeconds,
                    backgroundColor: Colors.white24,
                    color: const Color(0xFF74C69D),
                    minHeight: 3,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(_elapsedSeconds),
                        style: const TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                      Text(
                        _formatDuration(_totalDurationSeconds),
                        style: const TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        if (widget.thumbnailUrl != null && widget.thumbnailUrl!.isNotEmpty)
          AppImage(
            source: widget.thumbnailUrl!,
            fit: BoxFit.cover,
            placeholder: Container(color: const Color(0xFF1E2620)),
          )
        else
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1B4332), Color(0xFF081C15)],
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.video_library_rounded,
                color: Colors.white30,
                size: 60,
              ),
            ),
          ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.7),
              ],
            ),
          ),
        ),
        Center(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              key: const Key('in_app_play_button'),
              onTap: _startPlayback,
              borderRadius: BorderRadius.circular(40),
              child: Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: const Color(0xFF2D6A4F),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2D6A4F).withValues(alpha: 0.5),
                      blurRadius: 18,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 44,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 14,
          right: 14,
          bottom: 12,
          child: Row(
            children: [
              const Icon(
                Icons.play_circle_filled_rounded,
                color: Color(0xFF74C69D),
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.title ?? 'Watch Prototype Documentary',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
