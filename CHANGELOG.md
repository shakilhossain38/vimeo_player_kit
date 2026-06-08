## 0.0.2

* **Breaking Change**: Changed the main constructor argument from `url` to `videoId` directly.
* **Bug Fix (macOS)**: Added client network entitlements allowing media playback to work on macOS builds.
* **Bug Fix (Scrolling)**: Added `ignorePointer` parameter and disabled internal WebView scrolling inside `InAppWebViewSettings` to prevent scroll-wheel trapping inside parent lists on desktop.
* **API Cleanups**: Removed deprecated `showPortrait` and `showByline` parameters.
* **Documentation**: Documented public API components matching 150/160 pub points criteria.

## 0.0.1

* Initial release.
