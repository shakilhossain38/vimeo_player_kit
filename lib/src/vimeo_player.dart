import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

/// A custom Vimeo Player widget that embeds a Vimeo video using an iframe inside InAppWebView.
class VimeoPlayer extends StatefulWidget {
  const VimeoPlayer({
    required this.videoId,
    this.autoPlay = true,
    this.loop = false,
    this.showTitle = false,
    this.color,
    this.muted = false,
    this.backgroundMode = false,
    this.playsInline = true,
    this.enablePip = true,
    this.showSpeed = true,
    this.aspectRatio = 16 / 9,
    this.onVideoLoaded,
    this.gestureRecognizers,
    this.ignorePointer = false,
    super.key,
  });

  /// The Vimeo video ID (e.g., 76979871).
  final String videoId;

  /// Starts playing the video automatically.
  final bool autoPlay;

  /// Loops the video playback.
  final bool loop;

  /// Shows the video title.
  final bool showTitle;

  /// Custom hex color for the player controls.
  final Color? color;

  /// Mutes the video by default.
  final bool muted;

  /// Background video mode: hides all player controls, loops and autoplays the video, and mutes audio.
  final bool backgroundMode;

  /// Allows inline playback on iOS.
  final bool playsInline;

  /// Enables Picture-in-Picture mode button.
  final bool enablePip;

  /// Enables playback speed controls.
  final bool showSpeed;

  /// Aspect ratio of the player container. Defaults to 16 / 9.
  final double aspectRatio;

  /// Callback triggered when the iframe finishes loading.
  final VoidCallback? onVideoLoaded;

  /// Gesture recognizers to pass to the webview. Helpful when placed inside scrollable views.
  final Set<Factory<OneSequenceGestureRecognizer>>? gestureRecognizers;

  /// Whether pointer events should be ignored, bypassing the webview. Enables smooth scrolling of parent layouts.
  final bool ignorePointer;

  @override
  VimeoPlayerState createState() => VimeoPlayerState();
}

/// The state class for [VimeoPlayer]. Handles query compilation and loading state.
class VimeoPlayerState extends State<VimeoPlayer> {
  @override
  Widget build(BuildContext context) {
    final videoId = widget.videoId;
    if (videoId.trim().isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            'Invalid Vimeo Video ID',
            style: TextStyle(color: Colors.red),
          ),
        ),
      );
    }

    // Parse color to hex string without '#' if provided
    String? colorHex;
    if (widget.color != null) {
      colorHex = widget.color!
          .toARGB32()
          .toRadixString(16)
          .padLeft(8, '0')
          .substring(2);
    }

    // Build iframe query parameters
    final queryParams = <String, String>{
      'autoplay': widget.autoPlay ? '1' : '0',
      'loop': widget.loop ? '1' : '0',
      'title': widget.showTitle ? '1' : '0',
      'muted': widget.muted ? '1' : '0',
      'background': widget.backgroundMode ? '1' : '0',
      'playsinline': widget.playsInline ? '1' : '0',
      'pip': widget.enablePip ? '1' : '0',
      'speed': widget.showSpeed ? '1' : '0',
    };

    if (colorHex != null) {
      queryParams['color'] = colorHex;
    }

    final queryString = queryParams.entries
        .map((e) => '${e.key}=${e.value}')
        .join('&');

    final htmlContent =
        '''
      <!DOCTYPE html>
      <html>
        <head>
          <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
          <style>
            body { margin: 0; padding: 0; background-color: black; overflow: hidden; }
            .video-container { position: relative; padding-bottom: 56.25%; height: 0; }
            .video-container iframe { position: absolute; top: 0; left: 0; width: 100%; height: 100%; border: 0; }
          </style>
        </head>
        <body>
          <div class="video-container">
            <iframe src="https://player.vimeo.com/video/$videoId?$queryString" 
                    frameborder="0" allow="autoplay; fullscreen; picture-in-picture" 
                    webkit-playsinline playsinline allowfullscreen></iframe>
          </div>
        </body>
      </html>
    ''';

    return AspectRatio(
      aspectRatio: widget.aspectRatio,
      child: IgnorePointer(
        ignoring: widget.ignorePointer,
        child: InAppWebView(
          initialData: InAppWebViewInitialData(data: htmlContent),
          initialSettings: InAppWebViewSettings(
            allowsInlineMediaPlayback: widget.playsInline,
            mediaPlaybackRequiresUserGesture: false,
            transparentBackground: true,
            supportZoom: false,
            disableVerticalScroll: true,
            disableHorizontalScroll: true,
          ),
          gestureRecognizers: widget.gestureRecognizers,
          onLoadStop: (controller, url) {
            if (widget.onVideoLoaded != null) {
              widget.onVideoLoaded!();
            }
          },
        ),
      ),
    );
  }

  /// Extracts Vimeo Video ID from various URL formats
  static String? extractVimeoId(String url) {
    final regex = RegExp(
      r'vimeo\.com\/(?:channels\/(?:\w+\/)?|groups\/([^\/]*)\/videos\/|album\/(\d+)\/video\/|video\/|)(\d+)(?:$|\/|\?)',
      caseSensitive: false,
    );
    final match = regex.firstMatch(url);
    return match?.group(3);
  }
}
