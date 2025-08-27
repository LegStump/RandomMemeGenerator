import 'package:flutter/material.dart';

class splashscreen extends StatelessWidget {
  const splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network("https://static.vecteezy.com/system/resources/thumbnails/049/588/969/small_2x/retro-cartoon-face-clipart-facial-expression-outline-design-witty-wink-retro-cartoon-illustration-in-black-and-white-vector.jpg"),
          SizedBox(height: 40,),
          Text("LOLZY", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),)
        ],
      ),
    );
  }
}
