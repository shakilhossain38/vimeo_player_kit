## 0.0.1

* Initial release of `vimeo_player_kit` package.
* Implemented `VimeoPlayer` widget using `flutter_inappwebview` to play videos by Vimeo Video ID.
* Added support for iframe query parameters: `autoPlay`, `loop`, `muted`, `showTitle`, `backgroundMode`, `playsInline`, `enablePip`, `showSpeed`, and custom control branding `color`.
* Provided static URL to ID parsing utility: `VimeoPlayerState.extractVimeoId(url)`.
* Resolved scrolling conflict issues inside parent list layout controls using `ignorePointer` parameter.
* Added support for iOS, Android, macOS, and Web.
