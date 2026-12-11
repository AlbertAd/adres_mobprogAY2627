import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonName,
    this.onPressed,
    this.icon,
    this.outlined = false,
  });

  final String buttonName;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = outlined
        ? OutlinedButton.styleFrom(
            foregroundColor: FB_PRIMARY,
            side: const BorderSide(color: FB_PRIMARY),
            minimumSize: Size.fromHeight(ScreenUtil().setHeight(36)),
          )
        : ElevatedButton.styleFrom(
            backgroundColor: FB_PRIMARY,
            foregroundColor: FB_TEXT_COLOR_WHITE,
            minimumSize: Size.fromHeight(ScreenUtil().setHeight(36)),
          );

    final buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: ScreenUtil().setSp(16)),
          SizedBox(width: ScreenUtil().setWidth(6)),
        ],
        CustomText(
          text: buttonName,
          fontSize: ScreenUtil().setSp(12),
          color: outlined ? FB_PRIMARY : FB_TEXT_COLOR_WHITE,
          fontWeight: FontWeight.bold,
        ),
      ],
    );

    return outlined
        ? OutlinedButton(
            onPressed: onPressed,
            style: buttonStyle,
            child: buttonChild,
          )
        : ElevatedButton(
            onPressed: onPressed,
            style: buttonStyle,
            child: buttonChild,
          );
  }
}
