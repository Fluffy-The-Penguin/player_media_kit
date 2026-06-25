import 'package:flutter/material.dart';

class MagnetInput extends StatefulWidget {
  final Future<void> Function(String link) onSubmit;

  const MagnetInput({super.key, required this.onSubmit});

  @override
  State<MagnetInput> createState() => _MagnetInputState();
}

class _MagnetInputState extends State<MagnetInput> {
  final _controller = TextEditingController();
  bool _loading = false;

  Future<void> _submit() async {
    final link = _controller.text.trim();
    if (link.isEmpty) return;
    setState(() => _loading = true);
    try {
      await widget.onSubmit(link);
      _controller.clear();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Paste magnet link or info hash...',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _submit(),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Add'),
            ),
          ),
        ],
      ),
    );
  }
}
