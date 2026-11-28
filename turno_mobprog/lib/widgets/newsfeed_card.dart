import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final int numOfComments;
  final bool hasImage;
  final String date;

  // picture ng post
  final String? imagePath;
  // profile picture
  final String? avatarPath;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.hasImage = false,
    required this.date,
    this.imagePath,
    this.avatarPath,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard>
    with AutomaticKeepAliveClientMixin {
  late int _likes = widget.numOfLikes;
  bool _isLiked = false;

  // keeps the like count when the card is scrolled off screen
  @override
  bool get wantKeepAlive => true;

  // first tap adds 1 like, tapping again removes it
  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likes += _isLiked ? 1 : -1;
    });
  }

  Widget _buildImage() {
    final path = widget.imagePath;
    if (path == null || path.isEmpty) return const Placeholder();
    return Image.asset(
      path,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Placeholder(),
    );
  }

  // avatar
  Widget _buildAvatar(double radius, String? path) {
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
    super.build(context);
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
                _buildAvatar(ScreenUtil().setSp(16), widget.avatarPath),
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: widget.date,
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
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            widget.hasImage == true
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
                  text: _likes.toString(),
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
                const Spacer(),
                CustomText(
                  text: '${widget.numOfComments} comments',
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
              ],
            ),
            const Divider(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ActionButton(
                  icon: _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  label: 'Like',
                  color: _isLiked ? FB_PRIMARY : null,
                  onPressed: _toggleLike,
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
                _buildAvatar(ScreenUtil().setSp(12), FB_USER_AVATAR),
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

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color? color; // null -> default grey

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        color: color ?? Colors.grey[700],
      ),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: color ?? Colors.grey[700]!,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}