import 'package:shared_preferences/shared_preferences.dart';

class SearchHistoryService {
  static const String _storageKey = 'search_history';
  static const int _maxItems = 10;

  Future<List<String>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_storageKey) ?? [];
  }

  Future<void> add(String query) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList(_storageKey) ?? [];

    history.remove(normalizedQuery);
    history.insert(0, normalizedQuery);

    await prefs.setStringList(
      _storageKey,
      history.take(_maxItems).toList(),
    );
  }

  Future<void> remove(String query) async {
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList(_storageKey) ?? [];

    history.remove(query);

    await prefs.setStringList(_storageKey, history);
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}
