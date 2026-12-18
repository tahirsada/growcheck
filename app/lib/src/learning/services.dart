import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

/// Why an embedded video stopped or could not start.
enum PlayerProblem { notEmbeddable, notFound, other }

/// Builds the embedded player. Tests replace it, because the real one needs a platform web view.
typedef PlayerBuilder = Widget Function(
  BuildContext context, {
  required String videoId,
  required int startSeconds,
  required ValueChanged<int> onPosition,
  required VoidCallback onEnded,
  required ValueChanged<PlayerProblem> onProblem,
});

/// Everything in Grow Together that reaches outside the app goes through here, so it can be
/// swapped in tests and audited in one place.
abstract final class LearnServices {
  /// True when YouTube's privacy-enhanced host resolves. Only called after the parent presses play.
  static Future<bool> Function() isOnline = _lookup;

  /// Opens a web page (a source, or the video on YouTube) outside the app.
  static Future<bool> Function(Uri uri) openExternal = (uri) => launchUrl(uri, mode: LaunchMode.externalApplication);

  static PlayerBuilder playerBuilder = _youtube;

  static Future<bool> _lookup() async {
    try {
      final r = await InternetAddress.lookup('www.youtube-nocookie.com').timeout(const Duration(seconds: 5));
      return r.isNotEmpty && r.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static Widget _youtube(
    BuildContext context, {
    required String videoId,
    required int startSeconds,
    required ValueChanged<int> onPosition,
    required VoidCallback onEnded,
    required ValueChanged<PlayerProblem> onProblem,
  }) =>
      _YoutubeLessonPlayer(
        key: ValueKey(videoId),
        videoId: videoId,
        startSeconds: startSeconds,
        onPosition: onPosition,
        onEnded: onEnded,
        onProblem: onProblem,
      );
}

/// YouTube's official IFrame player in privacy-enhanced mode (youtube-nocookie.com).
class _YoutubeLessonPlayer extends StatefulWidget {
  final String videoId;
  final int startSeconds;
  final ValueChanged<int> onPosition;
  final VoidCallback onEnded;
  final ValueChanged<PlayerProblem> onProblem;
  const _YoutubeLessonPlayer({
    super.key,
    required this.videoId,
    required this.startSeconds,
    required this.onPosition,
    required this.onEnded,
    required this.onProblem,
  });
  @override
  State<_YoutubeLessonPlayer> createState() => _YoutubeLessonPlayerState();
}

class _YoutubeLessonPlayerState extends State<_YoutubeLessonPlayer> {
  late final YoutubePlayerController _c;
  StreamSubscription<YoutubePlayerValue>? _value;
  StreamSubscription<YoutubeVideoState>? _state;
  int _lastSaved = -1;

  @override
  void initState() {
    super.initState();
    _c = YoutubePlayerController.fromVideoId(
      videoId: widget.videoId,
      autoPlay: true,
      startSeconds: widget.startSeconds > 0 ? widget.startSeconds.toDouble() : null,
      params: const YoutubePlayerParams(
        privacyEnhancedMode: true,
        strictRelatedVideos: true,
        showFullscreenButton: false,
        showVideoAnnotations: false,
        playsInline: true,
        videoStateUpdateInterval: 1000,
      ),
    );
    _value = _c.stream.listen((v) {
      if (v.playerState == PlayerState.ended) widget.onEnded();
      final problem = switch (v.error) {
        YoutubeError.none => null,
        YoutubeError.notEmbeddable || YoutubeError.sameAsNotEmbeddable || YoutubeError.sameAsNotEmbeddable2 => PlayerProblem.notEmbeddable,
        YoutubeError.videoNotFound || YoutubeError.cannotFindVideo => PlayerProblem.notFound,
        _ => PlayerProblem.other,
      };
      if (problem != null) widget.onProblem(problem);
    });
    _state = _c.videoStateStream.listen((s) {
      final sec = s.position.inSeconds;
      // Save about every 5 seconds, not on every tick.
      if ((sec - _lastSaved).abs() >= 5) {
        _lastSaved = sec;
        widget.onPosition(sec);
      }
    });
  }

  @override
  void dispose() {
    _value?.cancel();
    _state?.cancel();
    _c.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => YoutubePlayer(controller: _c, aspectRatio: 16 / 9, enableFullScreenOnVerticalDrag: false);
}
