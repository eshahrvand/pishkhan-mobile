import 'app_drawer_menu_item.dart';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';

import 'app_drawer.dart';

class AppDrawerNavigation extends StatelessWidget {
  const AppDrawerNavigation({
    super.key,
    required this.expandedItemId,
    required this.items,
    required this.onItemSelected,
    required this.onSearchChanged,
    required this.onSubItemSelected,
    required this.searchController,
    required this.searchHint,
    required this.selectedItemId,
    required this.selectedSubItemId,
    this.scrollController,
  });
  final String? expandedItemId;
  final List<AppDrawerItem> items;
  final ValueChanged<AppDrawerItem> onItemSelected;
  final ValueChanged<String>? onSearchChanged;
  final ValueChanged<AppDrawerSubItem> onSubItemSelected;
  final TextEditingController? searchController;
  final ScrollController? scrollController;
  final String searchHint;
  final String? selectedItemId;
  final String? selectedSubItemId;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.borderSubtle)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            AppSearchField(
              controller: searchController,
              hintText: searchHint,
              onChanged: onSearchChanged,
            ),
            const SizedBox(height: 12),
            Expanded(
              // This is a small, fixed menu. Keep its icons mounted when rows
              // scroll out of view instead of restarting their SVG loading.
              child: SingleChildScrollView(
                controller: scrollController,
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    for (var index = 0; index < items.length; index++) ...[
                      AppDrawerMenuItem(
                        // Search changes row order; retain the matching icon's
                        // element instead of reusing another section's state.
                        key: ValueKey(items[index].id),
                        item: items[index],
                        isSelected: items[index].id == selectedItemId,
                        isExpanded: items[index].id == expandedItemId,
                        selectedSubItemId: selectedSubItemId,
                        onTap: () => onItemSelected(items[index]),
                        onSubItemTap: onSubItemSelected,
                      ),
                      if (index < items.length - 1) const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
