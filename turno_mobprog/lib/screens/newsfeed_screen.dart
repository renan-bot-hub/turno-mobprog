import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class Post {
  const Post({
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.hasImage = false,
    this.avatarPath,
    this.imagePath,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final bool hasImage;
  final String? avatarPath;
  final String? imagePath;
}

const List<Post> _posts = [
  Post(
    userName: 'Renan',
    postContent: 'meow',
    date: 'November 10',
    numOfLikes: 658,
    numOfComments: 24,
    avatarPath: 'assets/images/avatar.jpg',
  ),
  Post(
    userName: 'Nayeon',
    postContent: 'NAYEON SINGLE “NA-sty” 2026.11.20 FRI 2PM KST/0AM ET',
    date: 'November 13',
    numOfLikes: 1532,
    numOfComments: 210,
    hasImage: true,
    avatarPath: 'assets/images/nayeon.jpg',
    imagePath: 'assets/images/nasty.jpg',
  ),
  Post(
    userName: 'Renan',
    postContent: 'Look who visited my window tonight.',
    date: 'November 14',
    numOfLikes: 402,
    numOfComments: 31,
    hasImage: true,
    avatarPath: 'assets/images/avatar.jpg',
    imagePath: 'assets/images/owl.jpg',
  ),
  Post(
    userName: 'Maria Santos',
    postContent: 'Finals week survival mode.',
    date: 'November 15',
    numOfLikes: 58,
    numOfComments: 9,
  ),
  Post(
    userName: 'Juan Dela Cruz',
    postContent: 'Our capstone demo went great today!',
    date: 'November 17',
    numOfLikes: 312,
    numOfComments: 44,
    hasImage: true,
    avatarPath: 'assets/images/avatar.jpg',
    imagePath: 'assets/images/in my defense.jpg', 
  ),
  Post(
    userName: 'Angela Reyes',
    postContent: 'Coffee first, code later.',
    date: 'November 18',
    numOfLikes: 76,
    numOfComments: 5,
  ),
  Post(
    userName: 'Mark Villanueva',
    postContent: 'Flutter lab finally running on my emulator.',
    date: 'November 20',
    numOfLikes: 134,
    numOfComments: 18,
    hasImage: true,
    avatarPath: 'assets/images/avatar.jpg',
    imagePath: 'assets/images/posa.jpg',
  ),
  Post(
    userName: 'Sofia Mendoza',
    postContent: 'Anyone up for a study group?',
    date: 'November 22',
    numOfLikes: 41,
    numOfComments: 22,
  ),
  Post(
    userName: 'Paolo Garcia',
    postContent: 'Sunset view from the campus rooftop.',
    date: 'November 24',
    numOfLikes: 410,
    numOfComments: 52,
    hasImage: true,
    avatarPath: 'assets/images/avatar.jpg',
    imagePath: 'assets/images/view.jpg',
  ),
  Post(
    userName: 'Bea Navarro',
    postContent: 'Submitted everything. Sleep time.',
    date: 'November 26',
    numOfLikes: 189,
    numOfComments: 14,
  ),
];

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          date: post.date,
          numOfLikes: post.numOfLikes,
          numOfComments: post.numOfComments,
          hasImage: post.hasImage,
          avatarPath: post.avatarPath,
          imagePath: post.imagePath,
        );
      },
    );
  }
}