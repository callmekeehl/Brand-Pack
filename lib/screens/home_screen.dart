import 'package:brand_pack/constants/colors.dart';
import 'package:brand_pack/models/bag_model.dart';
import 'package:brand_pack/utils/screen_size.dart';
import 'package:brand_pack/widgets/bag_card.dart';
import 'package:brand_pack/widgets/category_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:page_transition/page_transition.dart';

import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Category list
    List<CategoryCard> catList = [
      CategoryCard(label: "Popular", index: 0),
      CategoryCard(label: "Top rated", index: 1),
      CategoryCard(label: "New collection", index: 2),
      CategoryCard(label: "Nike", index: 3),
      CategoryCard(label: "Adidas", index: 4),
    ];

    // Bag list
    List<Bag> bgList = [
      Bag(
          "Nike",
          "Brasilia",
          "assets/images/a1.png",
          "assets/images/a2.png",
          "assets/images/a3.png",
          redColor,
          whiteColor,
          45,
          45,
          4
      ),
      Bag(
          "Adidas",
          "Power 5",
          "assets/images/c1.png",
          "assets/images/c2.png",
          "assets/images/c3.png",
          greenColor,
          whiteColor,
          30,
          55,
          5
      ),
      Bag(
          "Adidas",
          "Power",
          "assets/images/b1.png",
          "assets/images/b2.png",
          "assets/images/b3.png",
          greyColor,
          Colors.white,
          35,
          65,
          4
      )
    ];
    List<BagCard> bcList = [
      BagCard(bag: bgList[0]),
      BagCard(bag: bgList[1]),
      BagCard(bag: bgList[2])

    ];
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        leading: Container(
          padding: EdgeInsets.all(10),
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle
          ),
          child: SvgPicture.asset("assets/icons/menu.svg"),
        ),
        actions: [

          GestureDetector(
            onTap: (){
              Navigator.push(context,
                  PageTransition(
                      type: PageTransitionType.size,
                      alignment: Alignment.center,
                      duration: Duration(milliseconds: 400),
                      child: CartScreen()
                  )
              );
            },
            child: Container(
              margin: EdgeInsets.symmetric(
                  horizontal: 10
              ),
              padding: EdgeInsets.all(5),
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                  shape: BoxShape.circle
              ),
              child: SvgPicture.asset("assets/icons/cart.svg"),
            ),
          )
        ],
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppMedia.width(context) * 0.05
          ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppMedia.height(context) * 0.03,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Our", style: TextStyle(color: Colors.black, fontSize: 30),),
                          Text("Products", style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.bold, height: 0.9),)
                        ],
                      ),
                      // Search Button
                      Container(
                        padding: EdgeInsets.all(10),
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: whiteColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: greyColor.withOpacity(0.2),
                              offset: Offset(0, 5),
                              spreadRadius: 1,
                              blurRadius: 20
                            )
                          ]
                        ),
                        child: SvgPicture.asset("assets/icons/search.svg", color: greyColor,),
                      )
                    ],
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.03,),
                  // CATEGORY LIST SCROLL
                  SizedBox(
                    height: AppMedia.height(context) * 0.05,
                    width: AppMedia.width(context),
                    child: ListView.builder(
                        itemCount: catList.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index){
                          return catList[index];
                        }
                    ),
                  ),
                  SizedBox(height: AppMedia.height(context) * 0.05,),
                  // BAG SCROLL LIST
                  SizedBox(
                    height: AppMedia.height(context) * 0.4,
                    width: AppMedia.width(context),
                    child: ListView.builder(
                        itemCount: bcList.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index){
                          return bcList[index];
                        }
                    ),
                  )
                ],
              ),
      ),
    );
  }
}
