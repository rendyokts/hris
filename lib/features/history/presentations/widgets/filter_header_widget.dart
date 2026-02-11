import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/features/history/presentations/cubit/history_cubit.dart';

class FilterHeaderWidget extends StatelessWidget {
  const FilterHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final color = CustomColor();

    return Row(
      children: [
        Text(
          'PERIODE',
          style: CustomThemes.style.bold.copyWith(
            color: color.grey,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () => context.read<HistoryCubit>().reset(),
          child: Text(
            'Reset Filter',
            style: CustomThemes.style.bold.copyWith(
              color: color.primary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
