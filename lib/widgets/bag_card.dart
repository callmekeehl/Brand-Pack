import 'package:brand_pack/models/bag_model.dart';
import 'package:brand_pack/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:page_transition/page_transition.dart';
import '../constants/colors.dart';
import '../utils/screen_size.dart';

class BagCard extends StatelessWidget {
  const BagCard({super.key, required this.bag});
  final Bag bag;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context,
            PageTransition(
              type: PageTransitionType.size,
              alignment: Alignment.center,
              duration: Duration(milliseconds: 400),
              child: DetailScreen(bag)
            )
        );
      },
      child: Container(
        margin: EdgeInsets.only(right: 30),
        child: Stack(
          children: [
            // background container
            Container(
              height: AppMedia.height(context) * 0.4,
              width: AppMedia.width(context) * 0.65,
              decoration: BoxDecoration(
                color: Colors.transparent,
              ),
            ),

            // Colored Container
            Positioned(
                child: Container(
                  padding: EdgeInsets.all(20),
                  height: AppMedia.height(context) * 0.4,
                  width: AppMedia.width(context) * 0.58,
                  decoration: BoxDecoration(
                      color: bag.cardColor,
                      borderRadius: BorderRadius.circular(30)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(bag.brand, style: TextStyle(color: bag.fontColor, fontSize: 20),),
                          Text("\$${bag.price}", style: TextStyle(color: bag.fontColor, fontSize: 22, fontWeight: FontWeight.bold),)
                        ],
                      ),
                      Text(bag.name, style: TextStyle(color: whiteColor, fontSize: 20, fontWeight: FontWeight.bold),),

                    ],
                  ),
                )
            ),

            // Bag Cover pic
            Positioned(
                top: AppMedia.height(context) * 0.06,
                right: AppMedia.width(context) * - 0.09,
                child: Hero(
                    tag: bag.price,
                    child: Container(
                      height: AppMedia.height(context) * 0.28,
                      width: AppMedia.width(context) * 0.6,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage(bag.img1), fit: BoxFit.cover)
                      ),
                    )
                )
            ),

            // Add button
            Positioned(
                right: AppMedia.width(context) * 0.07,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.all(5),
                  height: AppMedia.height(context) * 0.05,
                  width: AppMedia.width(context) * 0.2,
                  decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20)
                      )
                  ),
                  child: SvgPicture.asset("assets/icons/add.svg", color: redColor,),
                )
            ),

            // favorite button
            Positioned(
                left: AppMedia.width(context) * 0.03,
                bottom: AppMedia.height(context) * 0.01,
                child: Container(
                  padding: EdgeInsets.all(2),
                  height: 30,
                  width: 30,
                  color: Colors.transparent,
                  child: SvgPicture.asset("assets/icons/fav1.svg", color: whiteColor,),
                )
            )
          ],
        ),
      )
      ,
    );
  }
}
