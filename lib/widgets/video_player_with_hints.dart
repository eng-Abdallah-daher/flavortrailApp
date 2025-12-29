import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import '../models/hint_model.dart';

/// مشغل فيديو مع نظام Hints تفاعلي
class VideoPlayerWithHints extends StatefulWidget {
  final String videoUrl;
  final List<HintModel> hints;

  const VideoPlayerWithHints({
    super.key,
    required this.videoUrl,
    required this.hints,
  });

  @override
  State<VideoPlayerWithHints> createState() => _VideoPlayerWithHintsState();
}

class _VideoPlayerWithHintsState extends State<VideoPlayerWithHints>
    with SingleTickerProviderStateMixin {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  Timer? _hintTimer;
  final Map<int, bool> _activeHints = {}; // Map<index, isVisible>
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.9, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      final url = widget.videoUrl;
      if (url.startsWith('http')) {
        _videoPlayerController = VideoPlayerController.networkUrl(
          Uri.parse(url),
        );
      } else {
        _videoPlayerController = VideoPlayerController.asset(url);
      }

      await _videoPlayerController!.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: false,
        looping: false,
        aspectRatio: 1/1, // نسبة أقل = ارتفاع أكبر لنفس العرض (زيادة ~10 بكسل)
        showControls: true,
        allowFullScreen: true,
        allowMuting: true,
        allowPlaybackSpeedChanging: true,
      );

      _startHintTimer();

      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      // Log error for debugging
      debugPrint('Video initialization error: $e for URL: ${widget.videoUrl}');
      // Dispose controller if it was created
      await _videoPlayerController?.dispose();
      _videoPlayerController = null;
      if (mounted) {
        setState(() {});
      }
    }
  }

  void _startHintTimer() {
    _hintTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_videoPlayerController == null ||
          !_videoPlayerController!.value.isInitialized) {
        return;
      }

      final currentPosition =
          _videoPlayerController!.value.position.inSeconds;

      for (int i = 0; i < widget.hints.length; i++) {
        final hint = widget.hints[i];
        final shouldBeVisible = currentPosition >= hint.startSecond &&
            currentPosition <= hint.endSecond;

        if (_activeHints[i] != shouldBeVisible) {
          setState(() {
            _activeHints[i] = shouldBeVisible;
          });
        }
      }
    });
  }

  void _openHintChat(HintModel hint) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        HintQaModel? selectedQa;
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'معلومات تفاعلية',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    hint.hintText,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 16),
                  if (hint.qas.isNotEmpty) ...[
                    const Text(
                      'اختر سؤالاً:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: hint.qas.map((qa) {
                        final isSelected = selectedQa == qa;
                        return ChoiceChip(
                          label: Text(
                            qa.question,
                            textDirection: TextDirection.rtl,
                          ),
                          selected: isSelected,
                          onSelected: (_) {
                            setModalState(() {
                              selectedQa = qa;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    if (selectedQa != null)
                      Container(
                        constraints: const BoxConstraints(
                          minHeight: 120,
                        ),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.chat_bubble_outline, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                selectedQa!.answer,
                                textDirection: TextDirection.rtl,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ] else ...[
                    const Text(
                      'لا توجد أسئلة/أجوبة لهذا الموضع حالياً.',
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _hintTimer?.cancel();
    _chewieController?.dispose();
    _videoPlayerController?.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_videoPlayerController == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'فشل تحميل الفيديو',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 8),
            Text(
              'الملف: ${widget.videoUrl}',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              textDirection: TextDirection.ltr,
            ),
          ],
        ),
      );
    }

    if (_chewieController == null ||
        !_videoPlayerController!.value.isInitialized) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            Chewie(controller: _chewieController!),
            // عرض الـ Hints
            ...widget.hints.asMap().entries.map((entry) {
              final index = entry.key;
              final hint = entry.value;
              final isActive = _activeHints[index] ?? false;

              if (!isActive) {
                return const SizedBox.shrink();
              }

              return Positioned(
                left: constraints.maxWidth * (hint.x / 100),
                top: constraints.maxHeight * (hint.y / 100),
                child: GestureDetector(
                  onTap: () => _openHintChat(hint),
                  child: ScaleTransition(
                    scale: _pulseAnimation,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).colorScheme.primary,
                            Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(0.6),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.35),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.chat_bubble_outline,
                        size: 13,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        );
      },
    );
  }
}

