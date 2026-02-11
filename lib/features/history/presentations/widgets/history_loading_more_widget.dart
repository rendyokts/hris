import 'package:flutter/material.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';

class HistoryLoadingMoreWidget extends StatelessWidget {
  final CustomColor color;

  const HistoryLoadingMoreWidget({
    super.key,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.containerDark,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(color.primary),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Memuat data lama...',
              style: CustomThemes.style.regular.copyWith(
                color: color.greyLight,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
