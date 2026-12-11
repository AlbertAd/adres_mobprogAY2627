import 'package:material_ui/material_ui.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = <PostCard>[
      const PostCard(
        userName: 'Albert Adres',
        avatarPath: 'assets/images/Cyrus.jpg',
        postContent: 'A productive start to the week!',
        numOfLikes: 100,
        date: 'December 2, 2026',
      ),
      const PostCard(
        userName: 'Roben',
        avatarPath: 'assets/images/Roben.jpg',
        postContent: 'Kicking off the holiday season with the W!',
        numOfLikes: 200,
        hasImage: true,
        imagePath: 'assets/images/Robenwinning.jpg',
        date: 'December 1, 2026',
      ),
      const PostCard(
        userName: 'Robert Downey',
        avatarPath: 'assets/images/RobertD.jpg',
        postContent: 'NEW AVENGERS DOOMSDAY TRAILER.',
        numOfLikes: 999,
        hasImage: true,
        imagePath: 'assets/images/doom.jpg',
        date: 'November 30, 2026',
      ),
      const PostCard(
        userName: 'Chris Hemsworth',
        avatarPath: 'assets/images/Hemsworth.jpg',
        postContent: 'Training session complete. Stay consistent!',
        numOfLikes: 989,
        hasImage: true,
        imagePath: 'assets/images/Training.jpg',
        date: 'November 29, 2026',
      ),
      const PostCard(
        userName: 'Vil (VJ)',
        avatarPath: 'assets/images/taptap.jpg',
        postContent: 'Gulo mo isip ko.',
        numOfLikes: 57,
        hasImage: true,
        imagePath: 'assets/images/isip.jpg',
        date: 'November 28, 2026',
      ),
      const PostCard(
        userName: 'National University',
        avatarPath: 'assets/images/NU.jpg',
        postContent: 'Join us for the annual technology showcase.',
        numOfLikes: 421,
        hasImage: true,
        imagePath: 'assets/images/showcase.jpg',
        date: 'November 26, 2026',
      ),
      const PostCard(
        userName: 'Jasper the sniper',
        avatarPath: 'assets/images/Jasper.jpg',
        postContent: 'SORRY SORRY MGA BAI.',
        numOfLikes: 126,
        date: 'November 25, 2026',
      ),
      const PostCard(
        userName: 'Wynona dryber',
        avatarPath: 'assets/images/Wynona.jpg',
        postContent: 'Current mood.',
        numOfLikes: 193,
        hasImage: true,
        imagePath: 'assets/images/pagod.jpg',
        date: 'November 24, 2026',
      ),
      const PostCard(
        userName: 'Albert Adres',
        avatarPath: 'assets/images/Cyrus.jpg',
        postContent:
            'Good UI starts with clear structure and reusable widgets.',
        numOfLikes: 76,
        date: 'November 23, 2026',
      ),
      const PostCard(
        userName: 'Rogieboy',
        avatarPath: 'assets/images/Rog.jpg',
        postContent: 'A great day for...',
        numOfLikes: 248,
        hasImage: true,
        imagePath: 'assets/images/Esme.jpg',
        date: 'November 22, 2026',
      ),
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) => posts[index],
    );
  }
}
