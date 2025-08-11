import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:instagram/components/category_info.dart';
import 'package:instagram/components/custom_text.dart';
import 'package:instagram/components/button_card.dart';
import 'package:instagram/components/user_info.dart';
import 'package:instagram/pages/video.dart';

class User extends StatefulWidget {
  const User({super.key, required this.info});

  final Map<String, dynamic> info;

  @override
  State<User> createState() => _UserState();
}

class _UserState extends State<User> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List img = [
    'https://i.pravatar.cc/150?img=3',
    'https://i.pravatar.cc/150?img=3',
    'https://i.pravatar.cc/150?img=3',
    'https://i.pravatar.cc/150?img=3',
    'https://i.pravatar.cc/150?img=3',
  ];
  List followers = [];
  List following = [];
  List posts = [];
  List reels = [];

  Future<void> getFollowers() async {
    final userName = widget.info['username'];

    final uri =
        'https://social-api4.p.rapidapi.com/v1/followers?username_or_id_or_url=$userName';
    final url = Uri.parse(uri);
    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': 'ee9648ee64msh35c7a730a1fd4c2p12e827jsn0494a8d2647a',
        'x-rapidapi-host': 'social-api4.p.rapidapi.com',
      },
    );
    print(response.body);
    final json = jsonDecode(response.body) as Map;
    final result = json['data']['items'] as List;
    setState(() {
      followers = result;
    });
    if (kDebugMode) {
      print('Followers: $followers');
    }
  }

  Future<void> getFollowing() async {
    final userName = widget.info['username'];
    final uri =
        'https://social-api4.p.rapidapi.com/v1/following?username_or_id_or_url=$userName';
    final url = Uri.parse(uri);
    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': 'ee9648ee64msh35c7a730a1fd4c2p12e827jsn0494a8d2647a',
        'x-rapidapi-host': 'social-api4.p.rapidapi.com',
      },
    );
    print(response.body);
    final json = jsonDecode(response.body) as Map;
    final result = json['data']['items'] as List;
    setState(() {
      following = result;
    });
  }

  Future<void> getPosts() async {
    final userName = widget.info['username'];
    final uri =
        'https://social-api4.p.rapidapi.com/v1/posts?username_or_id_or_url=$userName';
    final url = Uri.parse(uri);
    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': 'ee9648ee64msh35c7a730a1fd4c2p12e827jsn0494a8d2647a',
        'x-rapidapi-host': 'social-api4.p.rapidapi.com',
      },
    );
    print(response.body);
    final json = jsonDecode(response.body) as Map;
    final result = json['data']['items'] as List;
    setState(() {
      posts = result;
    });
  }

  Future<void> getReels() async {
    final userName = widget.info['username'];
    final uri =
        'https://social-api4.p.rapidapi.com/v1/reels?username_or_id_or_url=$userName';
    final url = Uri.parse(uri);
    final response = await http.get(
      url,
      headers: {
        'x-rapidapi-key': 'ee9648ee64msh35c7a730a1fd4c2p12e827jsn0494a8d2647a',
        'x-rapidapi-host': 'social-api4.p.rapidapi.com',
      },
    );
    print(response.body);
    final json = jsonDecode(response.body) as Map;
    final result = json['data']['items'] as List;
    setState(() {
      reels = result;
    });
  }

  // intializing the var (Map called info)
  // single data use map , mixed data use list<Map<String,dynamic>>
  // make thr function and save return data to the var
  // use data in var in ui  ex : info['username']
  //
  // in list use listview.builder or gridview.builder info[i]['username']

  @override
  void initState() {
    getReels();
    getPosts();
    getFollowers();
    getFollowing();
    // print('Following: $following');
    print('Followers: $followers');
    print('User info: ${widget.info}');
    //print('category: $Category');
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final info = widget.info;
    final Category = info['category']?? 'Category';
    final userName = info['username']?? 'UserName';
    final userPic = info['profile_pic_url_hd']??  'https://i.pravatar.cc/150?img=1';
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
        title: CustomText(
          txt: userName,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.white),
          SizedBox(width: 20),
          Icon(Icons.more_horiz, color: Colors.white),
          SizedBox(width: 20),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            UserInfo(
              // userImg: 'https://i.pravatar.cc/150?img=5',
              userImg: userPic,
              followersNumber: followers.length.toString()?? '0',
              followingNumber: following.length.toString()?? '0',
              postsNumber: posts.length.toString()??  '0',
            ),

            (followers.isNotEmpty)
                ? CustomText(
                  
                   // txt: followers[0]['full_name']?? 'user1',
                  txt: userName,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  )
                : Text('This is private account',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
            )),
                  (followers.isNotEmpty)?
            CategoryInfo(
              followersNames: [
                followers[0]['username'] ?? 'user1',
                followers[1]['username'] ?? 'user2',
                followers[2]['username'] ?? 'user3',
              ],
              category: Category,

              img: [
                followers[0]['profile_pic_url']?? 'https://i.pravatar.cc/150?img=1',
                // followers[1]['profile_pic_url'] ?? 'https://i.pravatar.cc/150?img=2',
                followers[1]['profile_pic_url']?? 'https://i.pravatar.cc/150?img=2',
                followers[2]['profile_pic_url'] ?? 'https://i.pravatar.cc/150?img=3',
                // 'https://i.pravatar.cc/150?img=1',
                // 'https://i.pravatar.cc/150?img=2',
                //'https://i.pravatar.cc/150?img=3',
              ],
            ):SizedBox(),
            const SizedBox(height: 20),
            const ButtonCard(),
            const SizedBox(height: 10),
            TabBar(
              unselectedLabelColor: Colors.grey,
              labelColor: Colors.green,
              controller: _tabController,
              indicatorColor: Colors.white,
              tabs: const [
                Icon(Icons.grid_on, color: Colors.white),
                Icon(Icons.video_collection, color: Colors.white),
                Icon(Icons.person_pin_outlined, color: Colors.white),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 1,
                      crossAxisSpacing: 1,
                      childAspectRatio: 1.1 / 2,
                    ),
                    itemCount: posts.length,

                    itemBuilder: (context, index) {
                      final post = posts[index];
                      return Image.network(
                        post['thumbnail_url']??
                            'https://i.pravatar.cc/150?img=1',
                        fit: BoxFit.cover,
                      );
                    },
                  ),

                  // child: Center(child: Icon(Icons.grid_on, size: 100, color: Colors.white))),
                  //const Center(child: Icon(Icons.video_collection, size: 100, color: Colors.white)),
                  GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 1,
                      crossAxisSpacing: 1,
                      childAspectRatio: 0.9 / 1.1,
                    ),
                    itemBuilder: (context, index) {
                      final reel = reels[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) {
                            return VideoPage(
                              videoLink: reel['video_url']??
                                  'https://www.learningcontainer.com/wp-content/uploads/2020/05/sample',
                            );
                          }),
                        ),
                        child: Image.network(
                          reel['thumbnail_url']??
                              'https://i.pravatar.cc/150?img=1' ,
                              
                          fit: BoxFit.cover,
                        ),
                      );
                    },
                    itemCount: reels.length,
                  ),
                  const Center(
                    child: Icon(
                      Icons.person_pin_outlined,
                      size: 100,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
