# Vimeo Player Kit

A light, robust, and highly customizable Vimeo player for Flutter. Under the hood, it embeds the official Vimeo iframe player inside a webview, ensuring high compatibility, seamless video streaming, and support for private videos.

## Features

- **Plays Vimeo by Video ID**: Easily load any Vimeo video by passing its ID.
- **Custom Player Parameters**: Toggle Vimeo player configurations like:
  - `autoPlay`
  - `loop`
  - `muted`
  - `showTitle`
  - `backgroundMode` (renders video as a background: loops, autoplays, mutes, and hides controls)
  - `playsInline` (iOS inline playback support)
  - `enablePip` (Picture-in-Picture mode)
  - `showSpeed` (playback speed control options)
  - Custom branding controls `color` (supports Flutter `Color`)
- **Parent Scroll Pass-through**: Easily bypass scrolling conflicts when placing the video player inside lists (like `SingleChildScrollView` or `ListView`) on desktop/mobile using `ignorePointer`.
- **Static URL Extractor**: Includes `VimeoPlayerState.extractVimeoId(url)` helper to parse Vimeo IDs from multiple Vimeo URL formats (standard, channel, album, showcases, groups).
- **Multi-Platform Support**: Works on Android, iOS, macOS, and Web.

## Getting Started

Add `vimeo_player_kit` to your `pubspec.yaml` dependencies:

```yaml
dependencies:
  vimeo_player_kit: ^0.1.0
```

### Platform Setup

#### macOS

To load Vimeo videos inside a macOS build, you must enable outgoing client network connections. Add the following key to your entitlements configuration files (`macos/Runner/DebugProfile.entitlements` and `macos/Runner/Release.entitlements`):

```xml
<key>com.apple.security.network.client</key>
<true/>
```

#### Android & iOS

Ensure you have internet permissions configured (usually enabled by default in Flutter projects). For iOS, if loading custom media sources, make sure your `Info.plist` is configured.

---

## Usage

### Simple Player

```dart
import 'package:flutter/material.dart';
import 'package:vimeo_player_kit/vimeo_player_kit.dart';

class VideoScreen extends StatelessWidget {
  const VideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vimeo Player')),
      body: const Center(
        child: VimeoPlayer(
          videoId: '76979871',
          autoPlay: true,
        ),
      ),
    );
  }
}
```

### Custom Settings & Scroll Pass-through

If you place the Vimeo player inside a scrolling layout (like a vertical list) and want to make sure trackpad or mouse wheel gestures scroll the list instead of getting trapped by the player, enable `ignorePointer: true`:

```dart
import 'package:flutter/material.dart';
import 'package:vimeo_player_kit/vimeo_player_kit.dart';

class ListVideoScreen extends StatelessWidget {
  const ListVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String parsedId = VimeoPlayerState.extractVimeoId('https://vimeo.com/76979871') ?? '';

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Scroll down to check out the player'),
            ),
            // The video player
            VimeoPlayer(
              videoId: parsedId,
              autoPlay: false,
              loop: true,
              muted: true,
              showTitle: true,
              color: Colors.tealAccent,
              ignorePointer: true, // Prevents mouse scroll wheel hijacking on desktop
            ),
            const SizedBox(height: 1000), // Large spacer to demonstrate scroll
          ],
        ),
      ),
    );
  }
}
```

## Vimeo Parameters Customization

| Parameter | Type | Default | Description |
|---|---|---|---|
| `videoId` | `String` | *(Required)* | The Vimeo 8 to 9-digit video identifier |
| `autoPlay` | `bool` | `true` | Video starts playing automatically when loaded |
| `loop` | `bool` | `false` | Loops the video playback infinitely |
| `showTitle` | `bool` | `false` | Displays the video title |
| `muted` | `bool` | `false` | Mutes audio by default |
| `backgroundMode`| `bool` | `false` | Hides controls, loops, autoplays, and mutes |
| `color` | `Color?` | `null` | Brand accent color of player controls |
| `onVideoLoaded` | `VoidCallback?`| `null` | Triggered when the iframe finishes loading |
| `ignorePointer` | `bool` | `false` | Disables clicks to prevent scroll interception |
