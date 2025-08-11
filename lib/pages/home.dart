import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:instagram/components/custom_text.dart';
import 'package:instagram/components/custom_text_field.dart';
import 'package:instagram/pages/user.dart';
import 'package:ionicons/ionicons.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController usernameController = TextEditingController();
  Map<String,dynamic> userInfo = {};
  bool isLoading = false;


  Future<void> getInfo(String userName) async {
    setState(() {
      isLoading = true;
    });
    final uri =
        'https://social-api4.p.rapidapi.com/v1/info?username_or_id_or_url=$userName';

    final url = Uri.parse(uri);
    final response = await http.get(
      url,
    	headers: {
		'x-rapidapi-key': 'ee9648ee64msh35c7a730a1fd4c2p12e827jsn0494a8d2647a',
		'x-rapidapi-host': 'social-api4.p.rapidapi.com'
	}
    );
    print(response.body);

    final json = jsonDecode(response.body) as Map;
    print(json);
    final result = json['data'];
   if (json.containsKey('data') && json['data'] != null) {
  setState(() {
    userInfo = json['data'];
    isLoading = false;
  });
  print('User info: $userInfo');
  print("user json$json");

} else {
  print('No data found in response');
}
    // print('status code: ${response.statusCode}');

    if (response.statusCode == 200) {
      print('success');
      print(userInfo);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('success'),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.pink,
        ),
      );
      navigateToUserPage(userInfo);
    } else {
      print('wasted');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('wasted'),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void navigateToUserPage(Map<String, dynamic> info) {
    final route = MaterialPageRoute(builder: (context)=> User(
      info: info,
    ));
    Navigator.push(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.red,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 200),
              Icon(Ionicons.logo_instagram, size: 90, color: Colors.pink[400]),
              const SizedBox(height: 30),
              CustomText(
                txt: 'enter username :',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: CustomTextField(hintText: 'enter your username',
                  controller: usernameController,
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await getInfo(
                      usernameController.text,
                    );
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (context) => const User(
                    //     userInfo: {},
                    //   )),
                    // );
                    //navigateToUserPage(userInfo);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child:isLoading ? CircularProgressIndicator() : Center(
                    child: CustomText(
                      txt: 'Enter',
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
