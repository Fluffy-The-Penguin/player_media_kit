import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/torrent.dart';
import '../models/torrent_file.dart';
import '../services/torrserver_api.dart';
import '../widgets/magnet_input.dart';
import '../widgets/file_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Torrent> _torrents = [];
  bool _loading = true;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _refresh();
    _poll = Timer.periodic(const Duration(seconds: 3), (_) => _refresh());
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final list = await TorrServerApi.listTorrents();
      if (mounted) setState(() { _torrents = list; _loading = false; });
    } catch (_) {
      if (mounted && _loading) setState(() => _loading = false);
    }
  }

  Future<void> _addMagnet(String link) async {
    await TorrServerApi.addMagnet(link);
    await _refresh();
  }

  void _playFile(FileInfo file, Torrent torr) {
    final streamUrl = TorrServerApi.streamUrl(torr.hash, file.id).toString();
    context.push('/player?url=${Uri.encodeComponent(streamUrl)}&title=${Uri.encodeComponent(torr.name)}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Magnet Player')),
      body: Column(
        children: [
          MagnetInput(onSubmit: _addMagnet),
          const Divider(height: 1),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _torrents.isEmpty
                    ? const Center(child: Text('No torrents.\nPaste a magnet link above to start.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)))
                    : RefreshIndicator(
                        onRefresh: _refresh,
                        child: ListView.builder(
                          itemCount: _torrents.length,
                          itemBuilder: (context, i) {
                            final torr = _torrents[i];
                            return Card(
                              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              child: Column(
                                children: [
                                  ListTile(
                                    title: Text(torr.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                                    subtitle: Text(torr.progress < 100 ? '${torr.progress}% cached' : 'Ready'),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (torr.progress > 0 && torr.progress < 100)
                                          SizedBox(width: 24, height: 24, child: CircularProgressIndicator(value: torr.progress / 100, strokeWidth: 2)),
                                        IconButton(icon: const Icon(Icons.play_arrow), onPressed: () {
                                          if (torr.files.isNotEmpty) _playFile(torr.files.firstWhere((f) => f.isVideo), torr);
                                        }),
                                      ],
                                    ),
                                  ),
                                  if (torr.files.isNotEmpty)
                                    FileList(files: torr.files, onTap: (f) => _playFile(f, torr)),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
