import 'dart:developer';

import 'package:burger_app/Model/category.dart';
import 'package:burger_app/Model/product.dart';
import 'package:burger_app/view/screendetail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String selected = "all";
  List<Product> filterList = [];

  void initState() {
    super.initState();
    filterList = productlist;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        // backgroundColor: const Color.fromARGB(255, 97, 87, 51),
        leading: Icon(Icons.sort, color: Colors.black, size: 30),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(
                "asset/image/picProfile.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(
            //   "Hey There !",
            //   style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            // ),
            // SizedBox(height: 5),
            // Text(
            //   "Find your food now",
            //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
            // ),
            // searchc
            // SizedBox(height: 10),
            // Row(
            //   children: [
            //     SizedBox(
            //       width: 325,
            //       child: TextField(
            //         decoration: InputDecoration(
            //           border: OutlineInputBorder(
            //             borderRadius: BorderRadius.circular(13),
            //           ),
            //           hint: Text("Search", style: TextStyle(fontSize: 18)),
            //           prefixIcon: Icon(Icons.search_sharp),
            //         ),
            //       ),
            //     ),
            //     Spacer(),
            //     Container(
            //       width: 60,
            //       height: 60,
            //       decoration: BoxDecoration(
            //         borderRadius: BorderRadius.circular(9),
            //         color: Colors.deepOrangeAccent,
            //       ),
            //       child: Icon(
            //         Icons.filter_list_sharp,
            //         size: 30,
            //         color: Colors.white,
            //       ),
            //     ),
            //   ],
            // ),
            ImageSlideshow(
              isLoop: true,
              autoPlayInterval: 3000,
              height: 220,
              // width: double.infinity,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(17),
                  child: Image.asset("asset/image/bannerBurger.png"),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(17),
                  child: Image.asset("asset/image/bannerBurger1.png"),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(17),
                  child: Image.asset("asset/image/bannerBurger2.png"),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  "Category",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                Spacer(),
                Text("See all"),
              ],
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              height: 90,
              child: ListView.builder(
                shrinkWrap: true,
                physics: AlwaysScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: categorylist.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          selected = categorylist[index].name;
                          filterList = (selected == "All")
                              ? productlist
                              : productlist
                                    .where((item) => item.type == selected)
                                    .toList();
                          // log("$selected");
                        });
                      },
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          color: (selected == categorylist[index].name)
                              ? Colors.deepOrange
                              : Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 5,
                              spreadRadius: 0.5,
                              offset: Offset(0.0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Image.asset(
                              "${categorylist[index].image}",
                              width: 80,
                              height: 50,
                            ),
                            Text(
                              "${categorylist[index].name}",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  "Popular Categories",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                Spacer(),
                Text("View all"),
              ],
            ),
            SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                physics: AlwaysScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1,
                ),
                itemCount: filterList.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              Screendetail(product: filterList[index]),
                        ),
                      );
                    },
                    child: Container(
                      // width: 213,
                      // height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 5,
                            spreadRadius: 0.5,
                            offset: Offset(0.0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            "${filterList[index].image}",
                            width: 100,
                            height: 100,
                          ),
                          Text(
                            "${filterList[index].name}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Row(
                              children: [
                                Text(
                                  "\$${filterList[index].price}",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Spacer(),
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.add),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
