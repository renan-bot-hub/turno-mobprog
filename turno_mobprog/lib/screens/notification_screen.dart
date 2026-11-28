import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class _NotifData {
  const _NotifData(this.name, this.post, this.description);

  final String name;
  final String post;
  final String description;
}

// 20 notifications. Add or remove entries here and the list updates itself.
const List<_NotifData> _notifications = [
  _NotifData('Nayeon', 'NA-sty single', 'liked your post'),
  _NotifData('Maria Santos', 'Finals week', 'commented on your post'),
  _NotifData('Juan Dela Cruz', 'Capstone demo', 'shared your post'),
  _NotifData('Angela Reyes', 'Coffee first', 'liked your post'),
  _NotifData('Mark Villanueva', 'Flutter lab', 'commented on your post'),
  _NotifData('Sofia Mendoza', 'Study group', 'replied to your comment'),
  _NotifData('Paolo Garcia', 'Campus sunset', 'liked your post'),
  _NotifData('Bea Navarro', 'Submitted', 'shared your post'),
  _NotifData('Carlo Bautista', 'Hackathon', 'commented on your post'),
  _NotifData('Lia Ramos', 'meow', 'liked your post'),
  _NotifData('Miguel Torres', 'Owl visitor', 'liked your post'),
  _NotifData('Ana Cruz', 'Finals week', 'commented on your post'),
  _NotifData('Diego Flores', 'Capstone demo', 'shared your post'),
  _NotifData('Isabel Aquino', 'Coffee first', 'liked your post'),
  _NotifData('Rafael Lim', 'Flutter lab', 'replied to your comment'),
  _NotifData('Hannah Tan', 'Study group', 'liked your post'),
  _NotifData('Noel Castro', 'Campus sunset', 'commented on your post'),
  _NotifData('Trisha Uy', 'Submitted', 'liked your post'),
  _NotifData('Enzo Salazar', 'Hackathon', 'shared your post'),
  _NotifData('Kyla Mercado', 'meow', 'commented on your post'),
];

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final n = _notifications[index];
          return notif.Notification(
            name: n.name,
            post: n.post,
            description: n.description,
          );
        },
      ),
    );
  }
}