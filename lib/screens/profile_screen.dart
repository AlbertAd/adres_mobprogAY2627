import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileController extends ChangeNotifier {
  int selectedTab = 0;

  void selectTab(int index) {
    if (selectedTab == index) return;
    selectedTab = index;
    notifyListeners();
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const profileName = 'Albert Adres';
  static const followers = '999,999';
  static const following = '500,888';

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileController>(
      builder: (context, controller, _) => ListView(
        children: [
          _buildHeader(context),
          _buildTabs(controller),
          if (controller.selectedTab == 0) _buildPosts(),
          if (controller.selectedTab == 1) _buildAbout(),
          if (controller.selectedTab == 2) _buildPhotos(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: ScreenUtil().setHeight(180),
          width: double.infinity,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Image.asset(
                'assets/images/Training.jpg',
                width: double.infinity,
                height: ScreenUtil().setHeight(145),
                fit: BoxFit.cover,
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Center(
                  child: CircleAvatar(
                    radius: ScreenUtil().setSp(48),
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: ScreenUtil().setSp(44),
                      backgroundImage:
                          const AssetImage('assets/images/Cyrus.jpg'),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        CustomText(
          text: profileName,
          fontSize: ScreenUtil().setSp(22),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(height: ScreenUtil().setHeight(4)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomText(
                text: followers,
                fontSize: 13,
                color: Colors.black,
                fontWeight: FontWeight.bold),
            const CustomText(
                text: ' Followers', fontSize: 13, color: Colors.grey),
            SizedBox(width: ScreenUtil().setWidth(14)),
            const CustomText(
                text: following,
                fontSize: 13,
                color: Colors.black,
                fontWeight: FontWeight.bold),
            const CustomText(
                text: ' Following', fontSize: 13, color: Colors.grey),
          ],
        ),
        SizedBox(height: ScreenUtil().setHeight(10)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(18)),
          child: Row(
            children: [
              Expanded(
                child: CustomButton(
                  buttonName: 'Follow',
                  icon: Icons.person_add,
                  onPressed: () {},
                ),
              ),
              SizedBox(width: ScreenUtil().setWidth(10)),
              Expanded(
                child: CustomButton(
                  buttonName: 'Message',
                  icon: Icons.message,
                  outlined: true,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTabs(ProfileController controller) {
    const labels = ['Posts', 'About', 'Photos'];
    return Padding(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(10)),
      child: Row(
        children: List.generate(labels.length, (index) {
          final selected = controller.selectedTab == index;
          return Expanded(
            child: InkWell(
              onTap: () => controller.selectTab(index),
              child: Container(
                padding:
                    EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(12)),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: selected ? FB_PRIMARY : Colors.grey.shade300,
                      width: selected ? 2 : 1,
                    ),
                  ),
                ),
                child: CustomText(
                  text: labels[index],
                  fontSize: ScreenUtil().setSp(13),
                  color: selected ? FB_PRIMARY : Colors.grey,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPosts() {
    return Column(
      children: const [
        PostCard(
          userName: profileName,
          avatarPath: 'assets/images/Cyrus.jpg',
          postContent:
              'Building useful Flutter apps with clear layouts and reusable widgets.',
          numOfLikes: 86,
          hasImage: true,
          imagePath: 'assets/images/showcase.jpg',
          date: 'December 12, 2026',
        ),
        PostCard(
          userName: profileName,
          avatarPath: 'assets/images/Cyrus.jpg',
          postContent: 'A focused morning of training and coding.',
          numOfLikes: 54,
          date: 'December 10, 2026',
        ),
      ],
    );
  }

  Widget _buildAbout() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setSp(16)),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                text: 'About',
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              _aboutRow(Icons.work_outline, 'Information Technology Student'),
              _aboutRow(Icons.school_outlined, 'National University'),
              _aboutRow(Icons.location_on_outlined, 'Philippines'),
              _aboutRow(Icons.favorite_outline,
                  'Flutter, coding, billiard, and technology'),
              SizedBox(height: ScreenUtil().setHeight(8)),
              const CustomText(
                text:
                    'I enjoy creating clean mobile interfaces, learning new technologies, and improving consistently.',
                fontSize: 13,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _aboutRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: ScreenUtil().setHeight(10)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: FB_PRIMARY, size: ScreenUtil().setSp(20)),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: CustomText(
              text: text,
              fontSize: 13,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotos() {
    const photos = [
      'assets/images/Split1.jpg',
      'assets/images/Split2.jpg',
      'assets/images/Split3.jpg',
      'assets/images/Split4.jpg',
      'assets/images/Split5.jpg',
      'assets/images/Split6.jpg',
      'assets/images/Split7.jpg',
      'assets/images/Split8.jpg',
      'assets/images/Split9.jpg',
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setSp(10)),
      itemCount: photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: ScreenUtil().setWidth(6),
        mainAxisSpacing: ScreenUtil().setHeight(6),
      ),
      itemBuilder: (_, index) => ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(4)),
        child: Image.asset(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: FB_LIGHT_PRIMARY,
            alignment: Alignment.center,
            child: const Icon(Icons.image_not_supported_outlined),
          ),
        ),
      ),
    );
  }
}
