import 'dart:developer';

import 'package:burger_app/Model/category.dart';
import 'package:burger_app/Model/product.dart';
import 'package:burger_app/Model/size.dart';
import 'package:flutter/material.dart';

class Screendetail extends StatefulWidget {
  final Product product;
  Screendetail({super.key, required this.product});

  @override
  State<Screendetail> createState() => _ScreendetailState();
}

class _ScreendetailState extends State<Screendetail> {
  String selectedSize = "";
  int count = 0;
  void increment() {
    setState(() {
      count++;
    });
  }

  void decrement() {
    setState(() {
      count--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 25),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: Icon(Icons.favorite_border_sharp, size: 30),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                "${widget.product.image}",
                width: 400,
                height: 400,
              ),
            ),
            Text(
              "${widget.product.name}",
              style: TextStyle(fontSize: 33, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  "Hot Beet ${widget.product.name} !",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Text(
                  "\$${widget.product.price}",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                //
              ],
            ),
            SizedBox(height: 20),

            Text("${widget.product.des}", textAlign: TextAlign.start),
            SizedBox(height: 20),
            Text(
              "Choose Size",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              height: 70,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: sizelist.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          selectedSize = sizelist[index];
                          log(selectedSize);
                        });
                      },
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: (selectedSize == sizelist[index])
                              ? Colors.amber
                              : Colors.white,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Center(
                          child: Text(
                            "${sizelist[index]}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Row(
              children: [
                InkWell(
                  onTap: () {
                    increment();
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.amberAccent,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Center(child: Icon(Icons.add)),
                  ),
                ),
                SizedBox(width: 5),
                Text("${count}", style: TextStyle(fontSize: 16)),
                SizedBox(width: 5),
                InkWell(
                  onTap: () {
                    decrement();
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.amberAccent,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Center(child: Icon(Icons.remove)),
                  ),
                ),
                Spacer(),
                //Button
                Container(
                  width: 150,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Center(
                    child: Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
