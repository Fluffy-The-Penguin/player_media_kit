import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/torrent.dart';

class TorrServerApi {
  static const String base = 'http://localhost:8090';

  static Future<Torrent> addMagnet(String magnetLink) async {
    final res = await http.post(
      Uri.parse('$base/torrents'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'action': 'add',
        'link': magnetLink,
        'save_to_db': false,
      }),
    );
    if (res.statusCode != 200) {
      throw Exception('Failed to add torrent: ${res.statusCode} ${res.body}');
    }
    return Torrent.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  static Future<List<Torrent>> listTorrents() async {
    final res = await http.post(
      Uri.parse('$base/torrents'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'action': 'list'}),
    );
    if (res.statusCode != 200) {
      throw Exception('Failed to list torrents: ${res.statusCode}');
    }
    final list = jsonDecode(res.body) as List<dynamic>;
    return list
        .map((e) => Torrent.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<Torrent> getTorrent(String hash) async {
    final res = await http.post(
      Uri.parse('$base/torrents'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'action': 'get', 'hash': hash}),
    );
    if (res.statusCode != 200) {
      throw Exception('Failed to get torrent: ${res.statusCode}');
    }
    return Torrent.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  static Uri streamUrl(String hash, int fileId) {
    return Uri.parse('$base/play/$hash/$fileId?preload_buffer=8000000');
  }

  static Future<void> removeTorrent(String hash) async {
    final res = await http.post(
      Uri.parse('$base/torrents'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'action': 'rem', 'hash': hash}),
    );
    if (res.statusCode != 200) {
      throw Exception('Failed to remove torrent: ${res.statusCode}');
    }
  }
}
