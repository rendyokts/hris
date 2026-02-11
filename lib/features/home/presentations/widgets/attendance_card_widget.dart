import 'package:flutter/material.dart';
import 'package:mobile/core/components/atoms/atom_badge.dart';
import 'package:mobile/core/components/atoms/custom_button.dart';
import 'package:mobile/core/themes/color_theme.dart';
import 'package:mobile/core/themes/themes.dart';
import 'package:mobile/features/home/presentations/widgets/time_info_widget.dart';

class AttendanceCardWidget extends StatefulWidget {
  const AttendanceCardWidget({super.key});

  @override
  _AttendanceCardWidgetState createState() => _AttendanceCardWidgetState();
}

class _AttendanceCardWidgetState extends State<AttendanceCardWidget> {
  final _customColor = CustomColor();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 18, bottom: 20),
      decoration: BoxDecoration(
        color: _customColor.containerDark,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Status Absensi',
                  style: CustomThemes.style.bold.copyWith(
                    color: _customColor.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AtomBadge(label: 'SUDAH CHECK-IN', type: AtomBadgeType.warning),
            ],
          ),
          const SizedBox(height: 14),
          Container(height: 1, width: 368, color: Colors.white10),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TimeInfoWidget(
                  label: 'JAM MASUK',
                  time: '08:00',
                  sub: 'Tepat Waktu',
                  icon: Icons.login,
                ),
              ),
              Container(width: 1, height: 90, color: Colors.white10),
              Expanded(
                child: TimeInfoWidget(
                  label: 'JAM PULANG',
                  time: '--:--',
                  sub: 'Belum Absen',
                  icon: Icons.logout,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          AppButton(
            variant: AppButtonVarian.primary,
            label: 'Check Out Sekarang',
            onPressed: () {},
          ),
          const SizedBox(height: 12),
          Text(
            'Pastikan Anda berada di area kantor sebelum melakukan absensi',
            textAlign: TextAlign.center,
            style: CustomThemes.style.regular.copyWith(
              color: _customColor.white,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
