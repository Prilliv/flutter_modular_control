import 'package:flutter/material.dart';
import 'search_history_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final SearchHistoryService _service = SearchHistoryService();
  final TextEditingController _controller = TextEditingController();
  List<String> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final list = await _service.getAll();
    if (mounted) setState(() => _history = list);
  }

  Future<void> _addQuery() async {
    await _service.add(_controller.text);
    _controller.clear();
    await _loadHistory();
  }

  Future<void> _remove(String query) async {
    await _service.remove(query);
    await _loadHistory();
  }

  Future<void> _clear() async {
    await _service.clear();
    await _loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Історія пошуку'),
        actions: [
          if (_history.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all),
              onPressed: _clear,
              tooltip: 'Очистити',
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Введіть запит',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addQuery(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addQuery,
                  child: const Text('Додати'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _history.isEmpty
                ? const Center(child: Text('Історія порожня'))
                : ListView.builder(
                    itemCount: _history.length,
                    itemBuilder: (context, index) {
                      final query = _history[index];
                      return ListTile(
                        title: Text(query),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => _remove(query),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
