import 'package:flutter/material.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        )
        ,body: Padding(padding: EdgeInsets.all(20),
      child: Column(
          children: [
          InkWell(
          onTap: () {
      print("community added");
      },
      child: Container(
          width: double.infinity,
          height:55,

          decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(15)
          ),
          child: Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add,color: Colors.white,),
              Text("new community",style: TextStyle(color: Colors.white),),
            ],

          )
      ),
    ),
        Container(
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20)
          ),
          child: Padding(padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text("Also from Meta"),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        spacing: 15,
                        children: [
                          CircleAvatar(
                            radius: 25,
                            child: Image(image: AssetImage("assets/icons/insta.png")),

                          ),
                          Text("Instagram")
                        ],
                      ),Column(
                        spacing: 15,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            child: Image(image: AssetImage("assets/icons/facebook.png")),

                          ),
                          Text("Facebook")
                        ],
                      ),Column(
                        spacing: 15,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            child: Image(image: AssetImage("assets/icons/threads.png")),
                          ),
                          Text("Threads")
                        ],
                      ),Column(
                        spacing: 15,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            child: Image(image: AssetImage("assets/icons/meta.png")),
                          ),
                          Text("Meta AI App")
                        ],
                      )

                    ],
                  )
                ],
              )
          ),
        ),
    ],
      ),
    ),
    );
  }
}
