import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';

class AppBottomBarItem {
  final String label;
  final IconData icon;

  const AppBottomBarItem({required this.label, required this.icon});
}

class AppBottomBar extends StatelessWidget {
  final int currentIndex;
  final List<AppBottomBarItem> items;
  final ValueChanged<int> onTap;
  final EdgeInsetsGeometry padding;

  const AppBottomBar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
    this.padding = const EdgeInsets.symmetric(vertical: 10),
  });

  @override
  Widget build(BuildContext context) {
    final color = CustomColor();

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color.backgroundDark,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (int i = 0; i < items.length; i++)
              _Item(
                index: i,
                item: items[i],
                isActive: currentIndex == i,
                onTap: onTap,
                color: color,
              ),
          ],
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final int index;
  final AppBottomBarItem item;
  final bool isActive;
  final ValueChanged<int> onTap;
  final CustomColor color;

  const _Item({
    required this.index,
    required this.item,
    required this.isActive,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color.primary;
    final inactiveColor = color.white;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              item.icon,
              color: isActive ? activeColor : inactiveColor,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: TextStyle(
                color: isActive ? activeColor : inactiveColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
