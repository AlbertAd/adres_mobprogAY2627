import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.description,
    this.avatarPath = '',
    this.avatarUrl,
  });

  final String name;
  final String description;
  final String avatarPath;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(12),
        vertical: ScreenUtil().setHeight(6),
      ),
      child: Card(
        margin: EdgeInsets.zero,
        child: ListTile(
          leading: _buildAvatar(),
          title: CustomText(
            text: name.isEmpty ? 'Facebook User' : name,
            fontSize: ScreenUtil().setSp(15),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          subtitle: CustomText(
            text: description.isEmpty ? 'New activity' : description,
            fontSize: ScreenUtil().setSp(12),
            color: FB_DARK_PRIMARY,
          ),
          trailing: Icon(Icons.more_horiz,
              color: Colors.grey, size: ScreenUtil().setSp(20)),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    final fallback = CircleAvatar(
      radius: ScreenUtil().setSp(20),
      backgroundColor: FB_LIGHT_PRIMARY,
      child: Icon(Icons.person,
          color: FB_DARK_PRIMARY, size: ScreenUtil().setSp(24)),
    );

    if (avatarUrl != null && avatarUrl!.trim().isNotEmpty) {
      return SizedBox(
        width: ScreenUtil().setSp(40),
        height: ScreenUtil().setSp(40),
        child: ClipOval(
          child: Image.network(
            avatarUrl!,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => fallback,
          ),
        ),
      );
    }
    if (avatarPath.trim().isEmpty) return fallback;
    return CircleAvatar(
      radius: ScreenUtil().setSp(20),
      backgroundImage: AssetImage(avatarPath),
      onBackgroundImageError: (_, __) {},
    );
  }
}
