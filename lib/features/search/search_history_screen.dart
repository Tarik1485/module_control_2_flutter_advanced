import 'package:flutter/material.dart';
import 'search_history_service.dart';

class SearchHistoryScreen extends StatefulWidget {
  final SearchHistoryService service;

  const SearchHistoryScreen({
    super.key,
    required this.service,
  });

  @override
  State<SearchHistoryScreen> createState() => _SearchHistoryScreenState();
}

class _SearchHistoryScreenState extends State<SearchHistoryScreen> {
  final TextEditingController _controller = TextEditingController();

  List<String> _history = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final history = await widget.service.getAll();

    if (!mounted) return;

    setState(() {
      _history = history;
      _isLoading = false;
    });
  }

  Future<void> _addSearch() async {
    final query = _controller.text.trim();

    if (query.isEmpty) return;

    await widget.service.add(query);
    _controller.clear();
    await _loadHistory();
  }

  Future<void> _removeSearch(String query) async {
    await widget.service.remove(query);
    await _loadHistory();
  }

  Future<void> _clearHistory() async {
    await widget.service.clear();
    await _loadHistory();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Історія пошуку'),
        actions: [
          IconButton(
            tooltip: 'Очистити історію',
            onPressed: _history.isEmpty ? null : _clearHistory,
            icon: const Icon(Icons.delete_sweep),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('searchField'),
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Введіть пошуковий запит',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.search),
                    ),
                    onSubmitted: (_) => _addSearch(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  key: const Key('addSearchButton'),
                  onPressed: _addSearch,
                  child: const Text('Додати'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Останні запити',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _history.isEmpty
                      ? const Center(
                          child: Text('Історія пошуку порожня'),
                        )
                      : ListView.builder(
                          itemCount: _history.length,
                          itemBuilder: (context, index) {
                            final query = _history[index];

                            return ListTile(
                              leading: const Icon(Icons.history),
                              title: Text(query),
                              trailing: IconButton(
                                tooltip: 'Видалити',
                                icon: const Icon(Icons.close),
                                onPressed: () => _removeSearch(query),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
