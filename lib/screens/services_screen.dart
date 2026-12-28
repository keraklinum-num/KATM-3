import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/strings.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme.dart';
import '../widgets/list_row.dart';
import '../widgets/segment_tabs.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  int _selectedTab = 0;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ServiceItem> _currentItems() {
    List<ServiceItem> source;
    if (_selectedTab == 0) {
      source = MockData.reportServices;
    } else if (_selectedTab == 1) {
      source = MockData.historyServices;
    } else {
      source = MockData.extraServices;
    }

    final lower = _query.trim().toLowerCase();
    if (lower.isEmpty) return source;
    return source
        .where(
          (item) =>
              item.title.toLowerCase().contains(lower) ||
              item.subtitle.toLowerCase().contains(lower),
        )
        .toList();
  }

  void _openItem(ServiceItem item) {
    if (item.opensInfoScore) {
      context.push('/info-score');
    } else {
      context.push('/service-detail', extra: item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _currentItems();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        SegmentTabs(
          tabs: const [
            AppStrings.tabCreditReports,
            AppStrings.tabActionHistory,
            AppStrings.tabExtraServices,
          ],
          selectedIndex: _selectedTab,
          onChanged: (idx) {
            setState(() {
              _selectedTab = idx;
              _query = '';
              _searchController.clear();
            });
          },
        ),
        if (_selectedTab == 0) ...[
          const SizedBox(height: 14),
          TextField(
            controller: _searchController,
            onChanged: (val) => setState(() => _query = val),
            decoration: InputDecoration(
              hintText: AppStrings.searchHint,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
            ),
          ),
        ],
        const SizedBox(height: 16),
        if (items.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: AppDecorations.card(radius: 18),
            alignment: Alignment.center,
            child: const Text(
              AppStrings.searchEmpty,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          )
        else
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ListRow(
                title: item.title,
                subtitle: item.subtitle,
                icon: item.icon,
                iconColor: item.color,
                trailingText: item.price,
                onTap: () => _openItem(item),
              ),
            ),
          ),
      ],
    );
  }
}
