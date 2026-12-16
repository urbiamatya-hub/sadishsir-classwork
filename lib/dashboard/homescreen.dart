import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List fruits =["urbi","rehana","watermelon","grapes","apple","mango","watermelon","grapes"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: fruits.length,
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemBuilder: (context, i) {
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.asset(
                          "assets/images/pic.JPG",
                          height: 70,
                          width: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(fruits[i])
                    ],
                  ),
                );
              },
            ),
          ),
          ListView.builder(
            itemCount: fruits.length,
            shrinkWrap: true,
            physics: ScrollPhysics(),
            itemBuilder: (context,i){
              return Column(
                children: [
                  ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.asset("assets/images/pic.JPG",
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                  ),
                ),
                title: Text(fruits[i],
                style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("This is subtitle",style: TextStyle(color: Colors.grey),
                ),
                trailing: Icon(Icons.more_horiz_sharp),
              ),
                  Image.asset(
                     "assets/images/ii.jpg",
                  ),
              ],
              );
            }),
        ],
      ),
    );
  }
}
