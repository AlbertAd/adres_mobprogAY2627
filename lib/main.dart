import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '/screens/home_screen.dart';
import '/screens/newsfeed_screen.dart';
import '/screens/notification_screen.dart';
import '/screens/profile_screen.dart';

void main() => runApp(const RoblesFacebook());

class RoblesFacebook extends StatelessWidget {
  const RoblesFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return ChangeNotifierProvider(
          create: (_) => ProfileController(),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'FBai',
            initialRoute: '/home',
            routes: {
              '/newsfeed': (context) => const NewsFeedScreen(),
              '/notifications': (context) => const NotificationScreen(),
              '/home': (context) => const HomeScreen(),
              '/profile': (context) => const ProfileScreen(),
            },
          ),
        );
      },
    );
  }
}
