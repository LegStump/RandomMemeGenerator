import 'package:flutter/material.dart';
import 'package:testapp/controller/fetchmeme.dart';

class mainscreen extends StatefulWidget {
   mainscreen({super.key});

  @override
  State<mainscreen> createState() => _mainscreenState();
}

class _mainscreenState extends State<mainscreen> {

  String imgurl ="" ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    UpdateImg();
  }
  void UpdateImg() async {
    String getImgurl = await Fetchmeme.fetchNewMeme();
    setState(() {
      imgurl = getImgurl;
    });

}
 @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 100),
            Text(
              "Get Unlimited Memes!!",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 80),
            Image.network(
              height: 300,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.fitHeight,

              imgurl
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {

              UpdateImg();
            }, style: ElevatedButton.styleFrom(
              foregroundColor: Colors.black,
              backgroundColor: Colors.black12,
            ),
              child: SizedBox(
                height: 50,
                width: 150,
                child: Center(
                  child: Text("Next", style: TextStyle(fontSize: 25)),
                ),
              ),
            ),
            Spacer(),
            Text("CREATED BY", style: TextStyle(fontSize: 25)),
            Text(
              "BOBZY",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
