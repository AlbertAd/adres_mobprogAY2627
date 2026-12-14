import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String avatarPath;
  final String? avatarUrl;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String imagePath;
  final String? imageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.avatarPath = 'assets/images/Cyrus.jpg',
    this.avatarUrl,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imagePath = '',
    this.imageUrl,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildAvatar(
                    radius: 12, fallbackAsset: avatarPath, url: avatarUrl),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName.isEmpty ? 'Facebook User' : userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(Icons.public,
                              color: Colors.grey, size: ScreenUtil().setSp(15)),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            CustomText(
              text: postContent.isEmpty ? 'No post description.' : postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            if (hasImage) _buildPostImage(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
                  label: CustomText(
                    text: numOfLikes.toString(),
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                _buildAvatar(
                  radius: 12,
                  fallbackAsset: 'assets/images/Cyrus.jpg',
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    height: ScreenUtil().setHeight(25),
                    padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius:
                          BorderRadius.circular(ScreenUtil().setSp(10)),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            const CustomText(
              text: 'View comments',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostImage() {
    final fallback = Container(
      width: double.infinity,
      height: ScreenUtil().setHeight(180),
      color: FB_LIGHT_PRIMARY,
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined,
          color: FB_DARK_PRIMARY),
    );

    if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
        child: Image.network(
          imageUrl!,
          width: double.infinity,
          height: ScreenUtil().setHeight(180),
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => fallback,
        ),
      );
    }

    if (imagePath.trim().isEmpty) return fallback;
    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
      child: Image.asset(
        imagePath,
        width: double.infinity,
        height: ScreenUtil().setHeight(180),
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => fallback,
      ),
    );
  }

  Widget _buildAvatar({
    required double radius,
    required String fallbackAsset,
    String? url,
  }) {
    final fallback = CircleAvatar(
      radius: ScreenUtil().setSp(radius),
      backgroundColor: FB_LIGHT_PRIMARY,
      child: Icon(Icons.person,
          size: ScreenUtil().setSp(radius * 1.5), color: FB_DARK_PRIMARY),
    );

    if (url != null && url.trim().isNotEmpty) {
      return ClipOval(
        child: SizedBox(
          width: ScreenUtil().setSp(radius * 2),
          height: ScreenUtil().setSp(radius * 2),
          child: Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => fallback,
          ),
        ),
      );
    }

    if (fallbackAsset.trim().isEmpty) return fallback;
    return CircleAvatar(
      radius: ScreenUtil().setSp(radius),
      backgroundImage: AssetImage(fallbackAsset),
      onBackgroundImageError: (_, __) {},
    );
  }
}
