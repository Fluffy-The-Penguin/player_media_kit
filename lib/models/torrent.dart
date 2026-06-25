import 'torrent_file.dart';

class Torrent {
  final String hash;
  final String name;
  final int progress;
  final List<FileInfo> files;

  Torrent({
    required this.hash,
    required this.name,
    required this.progress,
    required this.files,
  });

  factory Torrent.fromJson(Map<String, dynamic> json) {
    final fileStats = json['file_stats'] as List<dynamic>? ?? [];
    return Torrent(
      hash: json['hash'] as String? ?? '',
      name: json['name'] as String? ?? json['title'] as String? ?? 'Unknown',
      progress: json['progress'] as int? ?? 0,
      files: fileStats
          .map((e) => FileInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
