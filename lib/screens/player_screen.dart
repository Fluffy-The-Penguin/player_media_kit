import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

class PlayerScreen extends StatefulWidget {
  final String videoUrl;
  final String title;

  const PlayerScreen({
    super.key,
    required this.videoUrl,
    required this.title,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late final Player _player;
  late final VideoController _controller;
  bool _controlsVisible = true;

  @override
  void initState() {
    super.initState();
    _player = Player();
    _controller = VideoController(
      _player,
      configuration: const VideoControllerConfiguration(
        enableHardwareAcceleration: true,
        hwdec: 'auto',
      ),
    );
    _player.open(Media(widget.videoUrl));

    _player.stream.error.listen((e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e')),
        );
      }
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  void _toggleControls() {
    setState(() => _controlsVisible = !_controlsVisible);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _toggleControls,
        child: Stack(
          children: [
            Positioned.fill(
              child: Video(
                controller: _controller,
                fit: BoxFit.contain,
                controls: null,
              ),
            ),
            if (_controlsVisible) ...[
              Positioned(
                top: 0, left: 0, right: 0,
                child: Container(
                  padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                  color: Colors.black54,
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Expanded(
                        child: Text(widget.title, style: const TextStyle(color: Colors.white, fontSize: 15), overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0, left: 0, right: 0,
                child: _PlaybackBar(player: _player),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PlaybackBar extends StatefulWidget {
  final Player player;
  const _PlaybackBar({required this.player});

  @override
  State<_PlaybackBar> createState() => _PlaybackBarState();
}

class _PlaybackBarState extends State<_PlaybackBar> {
  @override
  void initState() {
    super.initState();
    widget.player.stream.playing.listen((_) {
      if (mounted) setState(() {});
    });
    widget.player.stream.position.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final paused = !widget.player.state.playing;
    final pos = widget.player.state.position;
    final dur = widget.player.state.duration;
    final maxMs = dur.inMilliseconds > 0 ? dur.inMilliseconds.toDouble() : 1.0;

    return Container(
      color: Colors.black54,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(_fmt(pos), style: const TextStyle(color: Colors.white70, fontSize: 11)),
              const SizedBox(width: 8),
              Expanded(
                child: Slider(
                  value: pos.inMilliseconds.toDouble().clamp(0.0, maxMs),
                  min: 0, max: maxMs,
                  activeColor: Colors.white,
                  onChanged: (v) => widget.player.seek(Duration(milliseconds: v.round())),
                ),
              ),
              const SizedBox(width: 8),
              Text(_fmt(dur), style: const TextStyle(color: Colors.white70, fontSize: 11)),
            ],
          ),
          Center(
            child: IconButton(
              icon: Icon(paused ? Icons.play_arrow : Icons.pause, color: Colors.white, size: 36),
              onPressed: () => widget.player.playOrPause(),
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    if (h > 0) return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}
