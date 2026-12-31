import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  bool _backendOnline = false;
  List<CheckivaItem> _items = const [];

  @override
  void initState() {
    super.initState();
    _checkBackend();
  }

  Future<void> _checkBackend() async {
    final online = await _apiService.checkHealth();
    if (!mounted) return;
    setState(() => _backendOnline = online);
    if (online) {
      try {
        final items = await _apiService.fetchItems();
        if (mounted) setState(() => _items = items);
      } catch (_) {
        // Keep local state if backend returns an unexpected response
      }
    }
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkiva'),
        actions: [
          IconButton(
            tooltip: 'Refresh Backend Status',
            icon: const Icon(Icons.refresh),
            onPressed: _checkBackend,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: ListTile(
                leading: Icon(
                  _backendOnline ? Icons.cloud_done : Icons.cloud_off,
                  color: _backendOnline ? Colors.green : Colors.orange,
                ),
                title: Text(
                  _backendOnline
                      ? 'C++ Backend Connected'
                      : 'Offline Mode (Local SQLite Ready)',
                ),
                subtitle: Text(_apiService.baseUrl),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Items (${_items.length})',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _items.isEmpty
                  ? const Center(
                      child: Text(
                        'No items yet. Start the C++ backend or add items locally.',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      itemCount: _items.length,
                      itemBuilder: (context, index) {
                        final item = _items[index];
                        return ListTile(
                          leading: Icon(
                            item.isCompleted
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                          ),
                          title: Text(item.title),
                          subtitle: item.description.isNotEmpty
                              ? Text(item.description)
                              : null,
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
