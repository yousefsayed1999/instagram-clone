import 'package:flutter/material.dart';
import 'package:instagram/components/custom_text.dart';


class UserInfo extends StatelessWidget {
  const UserInfo({super.key,
    
    required this.userImg,
    required this.followersNumber,
    required this.followingNumber,
    required this.postsNumber,
  });
  final String userImg ,followersNumber, followingNumber, postsNumber;

  @override
  Widget build(BuildContext context) {
    return Row(
     crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12.5),
          child: Container(  

            padding: const EdgeInsets.all(3),
            
            
            decoration: BoxDecoration(
            //  color: Colors.blue,
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Colors.pinkAccent,
                  Colors.pinkAccent,
                  Colors.orangeAccent,
                ],
              ),
            ),
            child: CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(
                
                userImg,
                
              ),
              backgroundColor: Colors.transparent,
            ),
          ),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
         // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomText(txt: postsNumber,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            CustomText(txt: 'Posts',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ],
        ),
        const SizedBox(width: 20),
         Column(
          crossAxisAlignment: CrossAxisAlignment.start,
         // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomText(txt: followersNumber,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            CustomText(txt: 'followers',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ],
        ),
        const SizedBox(width: 20),
         Column(
          crossAxisAlignment: CrossAxisAlignment.start,
         // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomText(txt: followingNumber,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            CustomText(txt: 'followings',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ],
        ),
      ],
    );
  }
}
