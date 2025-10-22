import 'package:brand_pack/constants/colors.dart';
import 'package:brand_pack/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Row Widget
    Widget buildCartRow( String name, String img, Color color, int price){
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Pic Stack
          Stack(
            children: [
              SizedBox(
                height: AppMedia.height(context) * 0.17,
                width: AppMedia.width(context) * 0.4,
              ),
              // Colored Container
              Positioned(
                bottom: 0,
                child: Container(
                  height: AppMedia.height(context) * 0.1,
                  width: AppMedia.width(context) * 0.4,
                  decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(50),
                          bottomRight: Radius.circular(50)
                      )
                  ),
                ),
              ),

              // Image
              Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: AppMedia.height(context) * 0.17,
                    width: AppMedia.width(context) * 0.3,
                    decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover)
                    ),
                  )
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: TextStyle(fontSize: 18),),
              Text("\$$price", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),

            ],
          ),
          SizedBox(width: AppMedia.width(context) * 0.15,),
          Column(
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
              SizedBox(height: 10,),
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
              SizedBox(height: 10,),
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
          ),
          SizedBox(width: 5,)
        ],
      );

    }
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        leading: GestureDetector(
          onTap: ()=> Navigator.pop(context),
          child: Container(
            padding: EdgeInsets.all(12),
            height: 30,
            width: 30,
            child: SvgPicture.asset("assets/icons/back.svg"),
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 10
            ),
            padding: EdgeInsets.all(4),
            height: 30,
            width: 30,
            child: SvgPicture.asset("assets/icons/delete.svg"),
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20,),
          // Text
          Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppMedia.width(context) * 0.1
              ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Shopping", style: TextStyle(fontSize: 25),),
                Text("Cart", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, height: 1),),

              ],
            ),
          ),
          SizedBox(height: AppMedia.height(context) * 0.001,),
          buildCartRow("Nike Brasilia", "assets/images/a1.png", redColor, 45),
          buildCartRow("Adidas Power 5", "assets/images/c1.png", greenColor, 30),
          buildCartRow("Nike Power", "assets/images/b2.png", greyColor, 35),
          SizedBox(height: AppMedia.height(context) * 0.12,),
          Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppMedia.width(context) * 0.03
              ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("3 items", style: TextStyle(color: greyColor),),
                Text("\$110", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),)
              ],
            ),
          ),
          SizedBox(height: AppMedia.height(context) * 0.0215,),
          // Button
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: AppMedia.width(context) * 0.2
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
                SvgPicture.asset("assets/icons/next.svg", color: whiteColor, height: 20,),
                Text("Proceed to checkout", style: TextStyle(color: whiteColor, fontSize: 20),)
              ],
            ),
          )
        ],
      ),
    );
  }
}
