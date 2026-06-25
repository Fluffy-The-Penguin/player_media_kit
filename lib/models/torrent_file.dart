class FileInfo {
  final int id;
  final String path;
  final int length;

  FileInfo({required this.id, required this.path, required this.length});

  factory FileInfo.fromJson(Map<String, dynamic> json) {
    return FileInfo(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      path: json['path'] as String,
      length: json['length'] as int,
    );
  }

  bool get isVideo {
    final ext = path.split('.').last.toLowerCase();
    return ['mp4', 'mkv', 'avi', 'mov', 'webm', 'm4v', 'wmv', 'flv'].contains(ext);
  }

  bool get isAudio {
    final ext = path.split('.').last.toLowerCase();
    return ['mp3', 'aac', 'flac', 'ogg', 'wav', 'm4a', 'opus'].contains(ext);
  }

  String get extension => path.split('.').last.toUpperCase();
  String get fileName => path.split('/').last;
  String get sizeFormatted {
    if (length < 1024) return '${length}B';
    if (length < 1024 * 1024) return '${(length / 1024).toStringAsFixed(1)}KB';
    if (length < 1024 * 1024 * 1024) return '${(length / (1024 * 1024)).toStringAsFixed(1)}MB';
    return '${(length / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
  }
}
