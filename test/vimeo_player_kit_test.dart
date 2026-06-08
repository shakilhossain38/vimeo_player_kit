import 'package:flutter_test/flutter_test.dart';
import 'package:vimeo_player_kit/vimeo_player_kit.dart';

void main() {
  group('Vimeo Video ID Extraction Tests', () {
    test('Standard Vimeo URL', () {
      expect(
        VimeoPlayerState.extractVimeoId('https://vimeo.com/76979871'),
        '76979871',
      );
    });

    test('Vimeo URL with query parameters', () {
      expect(
        VimeoPlayerState.extractVimeoId(
          'https://vimeo.com/76979871?h=abc123xyz',
        ),
        '76979871',
      );
    });

    test('Vimeo Channel URL', () {
      expect(
        VimeoPlayerState.extractVimeoId(
          'https://vimeo.com/channels/staffpicks/76979871',
        ),
        '76979871',
      );
    });

    test('Vimeo Album/Showcase URL', () {
      expect(
        VimeoPlayerState.extractVimeoId(
          'https://vimeo.com/album/1234/video/76979871',
        ),
        '76979871',
      );
    });

    test('Vimeo Groups URL', () {
      expect(
        VimeoPlayerState.extractVimeoId(
          'https://vimeo.com/groups/animation/videos/76979871',
        ),
        '76979871',
      );
    });

    test('Invalid Vimeo URL', () {
      expect(VimeoPlayerState.extractVimeoId('https://google.com'), null);
      expect(VimeoPlayerState.extractVimeoId('https://vimeo.com/abc'), null);
    });
  });
}
