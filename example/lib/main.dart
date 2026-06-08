import 'package:flutter/material.dart';
import 'package:vimeo_player_kit/vimeo_player_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vimeo Player Kit Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        colorScheme: const ColorScheme.dark(
          primary: Colors.blueAccent,
          secondary: Colors.cyanAccent,
          surface: Color(0xFF1E1E1E),
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          elevation: 0,
        ),
      ),
      home: const VimeoDemoPage(),
    );
  }
}

class VimeoDemoPage extends StatefulWidget {
  const VimeoDemoPage({super.key});

  @override
  State<VimeoDemoPage> createState() => _VimeoDemoPageState();
}

class _VimeoDemoPageState extends State<VimeoDemoPage> {
  // Demo video URLs
  final List<Map<String, String>> _videos = [
    {'title': 'Staff Pick: Coffee', 'url': 'https://vimeo.com/76979871'},
    {'title': 'Cinematic Nature', 'url': 'https://vimeo.com/22439234'},
    {'title': 'JavaFit Promo', 'url': 'https://vimeo.com/4131364'},
  ];

  int _selectedVideoIndex = 0;

  // Options configuration
  bool _autoPlay = true;
  bool _loop = false;
  bool _muted = false;
  bool _showTitle = true;
  bool _backgroundMode = false;
  bool _showSpeed = true;
  bool _ignorePointer = false;
  Color _playerColor = Colors.blueAccent;

  bool _isLoaded = false;

  @override
  Widget build(BuildContext context) {
    final activeVideo = _videos[_selectedVideoIndex];
    final videoId = VimeoPlayerState.extractVimeoId(activeVideo['url']!) ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vimeo Player Kit'),
        actions: [
          if (_isLoaded)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Center(
                child: Text(
                  'LOADED',
                  style: TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Video Player Card
            Card(
              margin: const EdgeInsets.all(12),
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  VimeoPlayer(
                    key: ValueKey(
                      '${videoId}_${_autoPlay}_${_loop}_${_muted}_${_showTitle}_${_backgroundMode}_${_showSpeed}_${_ignorePointer}_${_playerColor.toARGB32()}',
                    ),
                    videoId: videoId,
                    autoPlay: _autoPlay,
                    loop: _loop,
                    muted: _muted,
                    showTitle: _showTitle,
                    backgroundMode: _backgroundMode,
                    showSpeed: _showSpeed,
                    ignorePointer: _ignorePointer,
                    color: _playerColor,
                    onVideoLoaded: () {
                      setState(() {
                        _isLoaded = true;
                      });
                    },
                  ),
                  Container(
                    color: Colors.black12,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                activeVideo['title']!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                activeVideo['url']!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[400],
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Video Selector
            const Padding(
              padding: EdgeInsets.only(left: 16.0, top: 12.0, bottom: 8.0),
              child: Text(
                'Select Video',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _videos.length,
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedVideoIndex;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ChoiceChip(
                      label: Text(_videos[index]['title']!),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedVideoIndex = index;
                            _isLoaded = false;
                          });
                        }
                      },
                    ),
                  );
                },
              ),
            ),

            const Divider(height: 32),

            // Player Settings
            const Padding(
              padding: EdgeInsets.only(left: 16.0, bottom: 8.0),
              child: Text(
                'Player Settings (Rebuilds Player)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ),

            // Switched Settings List
            SwitchListTile(
              title: const Text('Auto Play'),
              subtitle: const Text('Starts playing automatically when loaded'),
              value: _autoPlay,
              onChanged: (val) => setState(() {
                _autoPlay = val;
                _isLoaded = false;
              }),
            ),
            SwitchListTile(
              title: const Text('Loop Video'),
              subtitle: const Text('Restart playing automatically at the end'),
              value: _loop,
              onChanged: (val) => setState(() {
                _loop = val;
                _isLoaded = false;
              }),
            ),
            SwitchListTile(
              title: const Text('Mute Audio'),
              value: _muted,
              onChanged: (val) => setState(() {
                _muted = val;
                _isLoaded = false;
              }),
            ),
            SwitchListTile(
              title: const Text('Show Title'),
              value: _showTitle,
              onChanged: (val) => setState(() {
                _showTitle = val;
                _isLoaded = false;
              }),
            ),

            SwitchListTile(
              title: const Text('Background Mode'),
              subtitle: const Text('Hides all UI, loops, autoplays, mutes'),
              value: _backgroundMode,
              onChanged: (val) => setState(() {
                _backgroundMode = val;
                _isLoaded = false;
              }),
            ),
            SwitchListTile(
              title: const Text('Show Playback Speed Control'),
              value: _showSpeed,
              onChanged: (val) => setState(() {
                _showSpeed = val;
                _isLoaded = false;
              }),
            ),
            SwitchListTile(
              title: const Text('Ignore Pointer Clicks'),
              subtitle: const Text(
                'Bypasses webview clicks, allowing outer scrolling',
              ),
              value: _ignorePointer,
              onChanged: (val) => setState(() {
                _ignorePointer = val;
                _isLoaded = false;
              }),
            ),

            // Theme Control Color
            ListTile(
              title: const Text('Controls Theme Color'),
              subtitle: const Text('Vimeo control bar branding color'),
              trailing: DropdownButton<Color>(
                value: _playerColor,
                items: const [
                  DropdownMenuItem(
                    value: Colors.blueAccent,
                    child: Text('Blue'),
                  ),
                  DropdownMenuItem(
                    value: Colors.pinkAccent,
                    child: Text('Pink'),
                  ),
                  DropdownMenuItem(
                    value: Colors.tealAccent,
                    child: Text('Teal'),
                  ),
                  DropdownMenuItem(
                    value: Colors.orangeAccent,
                    child: Text('Orange'),
                  ),
                ],
                onChanged: (Color? color) {
                  if (color != null) {
                    setState(() {
                      _playerColor = color;
                      _isLoaded = false;
                    });
                  }
                },
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
