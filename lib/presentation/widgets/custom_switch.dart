import 'package:flutter/cupertino.dart';
import '../../utils/app_colors.dart';

class CustomSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;

  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoSwitch(
      value: value,
      onChanged: onChanged,
      activeTrackColor: activeColor ?? AppColors.primary,
      thumbColor: AppColors.white,
      inactiveTrackColor: AppColors.grey300,
    );
  }
}
