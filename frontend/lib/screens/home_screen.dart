import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../services/api_service.dart';
import '../theme/app_colors.dart';
import '../widgets/checkiva_logo.dart';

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
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const CheckivaBrandHeader(logoSize: 34),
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
                leading: CircleAvatar(
                  backgroundColor: _backendOnline
                      ? AppColors.tulsiSuccess.withValues(alpha: 0.14)
                      : AppColors.haldiWarning.withValues(alpha: 0.14),
                  child: Icon(
                    _backendOnline ? Icons.cloud_done : Icons.cloud_off,
                    color: _backendOnline
                        ? AppColors.tulsiSuccess
                        : AppColors.haldiWarning,
                  ),
                ),
                title: Text(
                  _backendOnline
                      ? 'C++ Backend Connected'
                      : 'Offline Mode (Local SQLite Ready)',
                  style: textTheme.titleMedium,
                ),
                subtitle: Text(
                  _apiService.baseUrl,
                  style: textTheme.bodyMedium,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text(
                  'Items',
                  style: textTheme.titleLarge,
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.saffronGoldSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${_items.length}',
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.saffronGold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _items.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CheckivaLogo(size: 72),
                          const SizedBox(height: 16),
                          Text(
                            'Welcome to Checkiva',
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Verify. Track. Simplify.\nStart the C++ backend or add items locally.',
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: _items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = _items[index];
                        return Card(
                          child: ListTile(
                            leading: Icon(
                              item.isCompleted
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: item.isCompleted
                                  ? AppColors.tulsiSuccess
                                  : AppColors.peacockTeal,
                            ),
                            title: Text(item.title, style: textTheme.titleMedium),
                            subtitle: item.description.isNotEmpty
                                ? Text(item.description,
                                    style: textTheme.bodyMedium)
                                : null,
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
