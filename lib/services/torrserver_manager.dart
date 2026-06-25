import 'dart:io';

class TorrServerManager {
  static Process? _process;

  static void start() {
    if (_process != null) return;
    try {
      _process = Process.run(
        'TorrServer',
        ['--port', '8090', '--dir', 'torrserver_data'],
        runInShell: true,
      ) as Process?;
    } catch (_) {}
  }

  static void stop() {
    _process?.kill();
    _process = null;
  }
}
