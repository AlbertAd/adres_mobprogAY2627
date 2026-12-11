import 'package:material_ui/material_ui.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = <CustomInfo>[
      const CustomInfo(
        name: 'Albert Adres',
        description: 'Liked your latest post',
        avatarPath: 'assets/images/Cyrus.jpg',
      ),
      const CustomInfo(
        name: 'Roben',
        description: 'Commented on your photo',
        avatarPath: 'assets/images/Roben.jpg',
      ),
      const CustomInfo(
        name: 'Robert Downey',
        description: 'Shared your post',
        avatarPath: 'assets/images/RobertD.jpg',
      ),
      const CustomInfo(
        name: 'Chris Hemsworth',
        description: 'Sent you a friend request',
        avatarPath: 'assets/images/Hemsworth.jpg',
      ),
      const CustomInfo(
        name: 'National University',
        description: 'Posted a new campus announcement',
        avatarPath: 'assets/images/NU.jpg',
      ),
      const CustomInfo(
        name: 'Albert Adres',
        description: 'Mentioned you in a comment',
        avatarPath: 'assets/images/Cyrus.jpg',
      ),
      const CustomInfo(
        name: 'Roben',
        description: 'Reacted to your activity',
        avatarPath: 'assets/images/Roben.jpg',
      ),
      const CustomInfo(
        name: 'Robert Downey',
        description: 'Invited you to a group',
        avatarPath: 'assets/images/robert.jpg',
      ),
      const CustomInfo(
        name: 'National University',
        description: 'Published a new event',
        avatarPath: 'assets/images/NU.jpg',
      ),
      const CustomInfo(
        name: 'Chris Hemsworth',
        description: 'Liked 3 of your photos',
        avatarPath: 'assets/images/Hemsworth.jpg',
      ),
      const CustomInfo(
        name: 'Albert Adres',
        description: 'Replied to your comment',
        avatarPath: 'assets/images/Cyrus.jpg',
      ),
      const CustomInfo(
        name: 'Roben',
        description: 'Tagged you in a post',
        avatarPath: 'assets/images/Roben.jpg',
      ),
      const CustomInfo(
        name: 'Robert Downey',
        description: 'Started following you',
        avatarPath: 'assets/images/RobertD.jpg',
      ),
      const CustomInfo(
        name: 'Campus Tech Club',
        description: 'Accepted your request',
        avatarPath: 'assets/images/evans.jpg',
      ),
      const CustomInfo(
        name: 'Albert Adres',
        description: 'Shared a memory from last year',
        avatarPath: 'assets/images/Cyrus.jpg',
      ),
      const CustomInfo(
        name: 'Chris Hemsworth',
        description: 'Commented: Great work!',
        avatarPath: 'assets/images/Hemsworth.jpg',
      ),
      const CustomInfo(
        name: 'Roben',
        description: 'Reacted with a heart',
        avatarPath: 'assets/images/Roben.jpg',
      ),
      const CustomInfo(
        name: 'Robert Downey',
        description: 'Uploaded 5 new photos',
        avatarPath: 'assets/images/RobertD.jpg',
      ),
      const CustomInfo(
        name: 'National University',
        description: 'Reminder: Showcase starts tomorrow',
        avatarPath: 'assets/images/NU.jpg',
      ),
      const CustomInfo(
        name: 'Chris Evans',
        description: 'You have a new meeting invite',
        avatarPath: 'assets/images/evans.jpg',
      ),
    ];

    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) => notifications[index],
    );
  }
}
