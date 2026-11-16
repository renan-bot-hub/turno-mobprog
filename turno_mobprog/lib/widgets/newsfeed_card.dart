import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final bool hasImage;
  final String date;

  // Enhancement 1: asset path of the post image (e.g. assets/images/post_image.jpg)
  final String? imagePath;
  // Enhancement 2: asset path of the profile image (e.g. assets/images/avatar.png)
  final String? avatarPath;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    this.imagePath,
    this.avatarPath,
  });

  // Enhancement 1: image area. Shows the Image widget when the post has an
  // image, and a Placeholder if no path is given or the image can't be loaded.
  Widget _buildImage() {
    final path = imagePath;
    if (path == null || path.isEmpty) return const Placeholder();
    return Image.asset(
      path,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Placeholder(),
    );
  }

  // Enhancement 2: avatar for the user profile image
  Widget _buildAvatar(double radius) {
    final path = avatarPath;
    final defaultIcon = Icon(Icons.person, size: radius * 1.2, color: Colors.black);
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: (path == null || path.isEmpty)
            ? defaultIcon
            : Image.asset(
                path,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => defaultIcon,
              ),
      ),
    );
  }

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
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildAvatar(ScreenUtil().setSp(16)),
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(
                          width: ScreenUtil().setWidth(3),
                        ),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: ScreenUtil().setHeight(5)),
            // Post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            hasImage == true
                ? _buildImage()
                : SizedBox(
                    height: ScreenUtil().setHeight(1),
                  ),
            SizedBox(height: ScreenUtil().setHeight(5)),

            // Number of likes
            Row(
              children: [
                Icon(
                  Icons.thumb_up,
                  color: FB_PRIMARY,
                  size: ScreenUtil().setSp(14),
                ),
                SizedBox(width: ScreenUtil().setWidth(5)),
                CustomText(
                  text: numOfLikes.toString(),
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
              ],
            ),
            const Divider(),

            // Enhancement 3: widget-based Like / Comment / Share buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ActionButton(
                  icon: Icons.thumb_up_alt_outlined,
                  label: 'Like',
                  onPressed: () {
                    print('Liked');
                  },
                ),
                ActionButton(
                  icon: Icons.chat_bubble_outline,
                  label: 'Comment',
                  onPressed: () {},
                ),
                ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onPressed: () {},
                ),
              ],
            ),
            const Divider(),

            // Most relevant
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomText(
                  text: 'Most relevant',
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
                const Icon(Icons.arrow_drop_down, color: Colors.grey),
              ],
            ),

            // Comment box
            Row(
              children: [
                _buildAvatar(ScreenUtil().setSp(12)),
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Expanded(
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(10)),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(30),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(15)),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(
                            text: 'Write a comment...',
                            fontSize: ScreenUtil().setSp(11),
                            color: Colors.grey,
                          ),
                        ),
                        Icon(Icons.emoji_emotions_outlined,
                            color: Colors.grey, size: ScreenUtil().setSp(16)),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        Icon(Icons.camera_alt_outlined,
                            color: Colors.grey, size: ScreenUtil().setSp(16)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: ScreenUtil().setHeight(10),
            ),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}

// Enhancement 3: reusable button widget used for Like, Comment and Share
class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        color: Colors.grey[700],
      ),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: Colors.grey[700]!,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}