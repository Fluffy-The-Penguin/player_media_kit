import 'package:flutter/material.dart';
import '../models/torrent_file.dart';

class FileList extends StatelessWidget {
  final List<FileInfo> files;
  final void Function(FileInfo file) onTap;

  const FileList({super.key, required this.files, required this.onTap});

  IconData _iconFor(FileInfo f) {
    if (f.isVideo) return Icons.movie;
    if (f.isAudio) return Icons.music_note;
    return Icons.insert_drive_file;
  }

  @override
  Widget build(BuildContext context) {
    final media = files.where((f) => f.isVideo || f.isAudio).toList();
    if (media.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('No playable files found'),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text('Files', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ),
        ...media.map(
          (f) => ListTile(
            leading: Icon(_iconFor(f), color: f.isVideo ? Colors.blue : Colors.green),
            title: Text(f.fileName, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(f.sizeFormatted),
            trailing: const Icon(Icons.play_circle_fill, color: Colors.blue),
            onTap: () => onTap(f),
          ),
        ),
      ],
    );
  }
}
