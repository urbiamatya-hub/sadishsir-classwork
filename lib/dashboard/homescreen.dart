import 'package:ai39b/viewmodel/product_view_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ai39b/dashboard/add_product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List fruits = [
    "apple",
    "mango",
    "banana",
    "grapes",
    "apple",
    "mango",
    "banana",
    "grapes",
  ];

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().getAllProduct();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddProductScreen()),
          );
          if (!mounted) return;
          context.read<ProductViewModel>().getAllProduct();
        },
        child: const Icon(Icons.add),
      ),
      body: ListView(
        children: [
          //stories
          vm.loading
              ? SizedBox(
            height: 50,
            width: 50,
            child: CupertinoActivityIndicator(),
          )
              : vm.allProduct == null
              ? Text("No product to display")
              : SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: vm.allProduct!.length,
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemBuilder: (context, i) {
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Column(
                    children: [
                      CachedNetworkImage(
                        height: 100,
                        width: 100,
                        imageUrl: 'https://res.cloudinary.com/fwkmnfwo/image/upload/v1798002210/products/offp4vtra8so8ap4anrn.jpg',
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                        const Center(
                          child: CircularProgressIndicator(),
                        ),
                        errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                      ),
                      Text(vm.allProduct![i].name),
                    ],
                  ),
                );
              },
            ),
          ),

          //newsfeed posts
          vm.loading
              ? SizedBox(
            height: 50,
            width: 50,
            child: CupertinoActivityIndicator(),
          )
              : vm.allProduct == null
              ? Text("No product to display")
              : ListView.builder(
            itemCount: vm.allProduct!.length,
            shrinkWrap: true,
            physics: ScrollPhysics(),
            itemBuilder: (context, i) {
              return Column(
                children: [
                  ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        "https://res.cloudinary.com/fwkmnfwo/image/upload/v1798002210/products/offp4vtra8so8ap4anrn.jpg",
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      vm.allProduct![i].name,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text(
                      vm.allProduct![i].description,
                      style: TextStyle(color: Colors.grey),
                    ),
                    trailing: Icon(Icons.more_horiz_sharp),
                  ),
                  Image.asset("https://res.cloudinary.com/fwkmnfwo/image/upload/v1798002210/products/offp4vtra8so8ap4anrn.jpg"),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}