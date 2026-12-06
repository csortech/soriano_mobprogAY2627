import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';
import 'action_button.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? avatarUrl;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imageUrl,
    this.avatarUrl,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final String resolvedAvatar =
        (avatarUrl != null && avatarUrl!.isNotEmpty)
            ? avatarUrl!
            : 'https://picsum.photos/100';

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
                CircleAvatar(
                  radius: ScreenUtil().setSp(16),
                  backgroundColor: Colors.grey[300],
                  backgroundImage: NetworkImage(resolvedAvatar),
                ),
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
            hasImage && imageUrl != null && imageUrl!.isNotEmpty
                ? Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: ScreenUtil().setHeight(4),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
                      child: Image.network(
                        imageUrl!,
                        width: double.infinity,
                        height: ScreenUtil().setHeight(180),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Placeholder(),
                      ),
                    ),
                  )
                : SizedBox(
                    height: ScreenUtil().setHeight(1),
                  ),
            Divider(height: 1, thickness: 1, color: Colors.grey[300]),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ActionButton(
                  icon: Icons.thumb_up_outlined,
                  label: 'Like',
                  onPressed: () {
                    print('Liked');
                  },
                ),
                ActionButton(
                  icon: Icons.chat_bubble_outline,
                  label: 'Comment',
                  onPressed: () {
                    print('Comment tapped');
                  },
                ),
                ActionButton(
                  icon: Icons.redo_outlined,
                  label: 'Share',
                  onPressed: () {
                    print('Share tapped');
                  },
                ),
              ],
            ),
            Divider(height: 1, thickness: 1, color: Colors.grey[300]),
            SizedBox(height: ScreenUtil().setHeight(6)),
            Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(
                    text: 'Most relevant',
                    fontSize: ScreenUtil().setSp(11),
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700]!,
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    size: ScreenUtil().setSp(16),
                    color: Colors.grey[700]!,
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(6)),
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(13),
                  backgroundColor: Colors.grey[300],
                  backgroundImage: NetworkImage(resolvedAvatar),
                  child: const Icon(Icons.person, color: Colors.white),
                ),
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(12),
                    ),
                    height: ScreenUtil().setHeight(28),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(
                        ScreenUtil().setSp(20),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(
                            text: 'Write a comment...',
                            fontSize: ScreenUtil().setSp(11),
                            color: Colors.grey[600]!,
                          ),
                        ),
                        Icon(
                          Icons.sentiment_satisfied_alt_outlined,
                          size: ScreenUtil().setSp(15),
                          color: Colors.grey[600],
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        Icon(
                          Icons.camera_alt_outlined,
                          size: ScreenUtil().setSp(15),
                          color: Colors.grey[600],
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        Icon(
                          Icons.gif_box_outlined,
                          size: ScreenUtil().setSp(15),
                          color: Colors.grey[600],
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        Icon(
                          Icons.sticky_note_2_outlined,
                          size: ScreenUtil().setSp(15),
                          color: Colors.grey[600],
                        ),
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