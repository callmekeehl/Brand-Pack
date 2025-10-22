import 'package:brand_pack/constants/colors.dart';
import 'package:brand_pack/models/bag_model.dart';
import 'package:brand_pack/screens/cart_screen.dart';
import 'package:brand_pack/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:page_transition/page_transition.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen(this.bag, {super.key});
  final Bag bag;

  @override
  Widget build(BuildContext context) {
    PageController pageController = PageController();
    // Image list
    List<String> imgList = [
      bag.img1,
      bag.img2,
      bag.img3
    ];
    return Scaffold(
      backgroundColor: bag.cardColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: AppMedia.height(context) * 0.6,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
            ),
            child: Column(
              children: [
                // AppBar
                SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: AppMedia.width(context) * 0.03
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: ()=> Navigator.pop(context),
                            child: Container(
                              padding: EdgeInsets.all(5),
                              height: 40,
                              width: 40,
                              child: SvgPicture.asset("assets/icons/back.svg", color: whiteColor,),
                            ),
                          ),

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
                            child :Container(
                              padding: EdgeInsets.all(5),
                              height: 40,
                              width: 40,
                              child: SvgPicture.asset("assets/icons/cart.svg", color: whiteColor,),
                            ),
                          )

                        ],
                      ),
                    )
                ),

                // Bag VIEW
                SizedBox(
                  height: AppMedia.height(context) * 0.4,
                  width: AppMedia.width(context) * 0.8,
                  child: PageView.builder(
                    itemCount: imgList.length,
                      controller: pageController,
                      itemBuilder: (context, index){
                        return Hero(tag: bag.price, child: Image.asset(imgList[index], fit: BoxFit.cover,));
                      }
                  ),
                )
              ],
            ),
          ),

          // WHITE CONTAINER
          Container(
            height: AppMedia.height(context) * 0.4,
            width: AppMedia.width(context),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(40),
                topLeft: Radius.circular(40)
              )
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text Content
                Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppMedia.width(context) * 0.1,
                      vertical: AppMedia.width(context) * 0.06
                    ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${bag.brand} ${bag.name}", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              // Rating
                              Row(
                                children: [
                                  ...List.generate(bag.rating, (context) {
                                    return Icon(Icons.star, color: Colors.orangeAccent, size: 15,);
                                  }),
                                  ...List.generate(5-bag.rating, (context) {
                                    return Icon(Icons.star, color: greyColor, size: 15,);
                                  }),
                                ],
                              ),

                              // Reviews
                              Text("    ${bag.reviews} Reviews", style: TextStyle(color: greyColor),),
                            ],
                          ),
                          
                          // Price
                          Text("\$${bag.price}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),)
                        ],
                      ),

                      // Desc text
                      Text("The medium-sized ${bag.brand} ${bag.name} Backpack is ideal for packing everything you need to get you through a day of training when you're away from your locker, gym or home.",
                        style: TextStyle(fontSize: 16),
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Quantity", style: TextStyle(color: greyColor),),

                          Row(
                            children: [
                              Container(
                                height: 20,
                                width: 20,
                                decoration: BoxDecoration(
                                    color: greyColor.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(5)
                                ),
                                child: Center(
                                  child: Icon(Icons.remove, size: 20, color: greyColor,),
                                ),
                              ),
                              SizedBox(width: 10,),
                              Container(
                                height: 20,
                                width: 20,
                                decoration: BoxDecoration(
                                    color: greyColor.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(5)
                                ),
                                child: Center(
                                  child: Text("1"),
                                ),
                              ),
                              SizedBox(width: 10,),
                              Container(
                                height: 20,
                                width: 20,
                                decoration: BoxDecoration(
                                    color: greyColor.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(5)
                                ),
                                child: Center(
                                  child: Icon(Icons.add, size: 20, color: greyColor,),
                                ),
                              )
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),

                // Button
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppMedia.width(context) * 0.23
                  ),
                  height: AppMedia.height(context) * 0.09,
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                    color: redColor,
                    borderRadius: BorderRadius.circular(50)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SvgPicture.asset("assets/icons/cart.svg", color: whiteColor, height: 30,),
                      Text("Add To My Cart", style: TextStyle(color: whiteColor, fontSize: 20),)
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
