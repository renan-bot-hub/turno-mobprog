import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Renan',
          postContent: 'meow',
          numOfLikes: 100,
          date: 'October 11',
          avatarPath: 'assets/images/avatar.jpg',
        ),
        NewsFeedCard(
          userName: 'Nayeon',
          postContent: 'NAYEON SINGLE “NA-sty” 2026.11.20 FRI 2PM KST/0AM ET',
          numOfLikes: 200,
          hasImage: true,
          date: 'November 13',
          avatarPath: 'assets/images/nayeon.jpg',
          imagePath: 'assets/images/nasty.jpg',
        ),
      ],
    );
  }
}