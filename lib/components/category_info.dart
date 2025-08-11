import 'package:flutter/material.dart';
import 'package:instagram/components/custom_text.dart';
import 'user_info.dart';

class CategoryInfo extends StatelessWidget {
  const CategoryInfo({super.key, required this.img, required this.category, required this.followersNames});
  final List img;
  final String category;
  final List<String> followersNames;

  @override
  Widget build(BuildContext context) {
    print('عدد الصور: ${img.length}');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            txt: '$category',

            fontSize: 20,
            fontWeight: FontWeight.w300,
            color: Colors.white,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.link, color: Colors.white, size: 18),
              const SizedBox(width: 5),
              Expanded(
                child: CustomText(
                  txt: 'https://www.youtube.com/watch?v=NGu8QgByXjo',
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              SizedBox(
                height: 40,
                width: (img.length * 25.0) + 10,
                child: Stack(
                  children: [
                    for (int i = 0; i < img.length; i++)
                      Positioned(
                        left: i * 20.0,
                        child: CircleAvatar(
                          backgroundColor: Colors.black,
                          radius: 20,
                          child: CircleAvatar(
                            radius: 18,
                            backgroundImage: NetworkImage(img[i]),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(width: 5),
              SizedBox(
                width: 300,
                child: CustomText(
                  txt: 'followed by ${followersNames[0]}, ${followersNames[1]} and ${followersNames[2]}',
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                  maxLines: 2,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
