import 'package:brand_pack/constants/colors.dart';
import 'package:brand_pack/screens/home_screen.dart';
import 'package:brand_pack/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyNavbar extends StatefulWidget {
  const MyNavbar({super.key});

  @override
  State<MyNavbar> createState() => _MyNavbarState();
}

class _MyNavbarState extends State<MyNavbar> {
  int selectedIndex = 0;
  void selectPage(int index){
    setState(() {
      selectedIndex = index;
    });
  }

  // Page List
  List<Widget> pageList = [
    HomeScreen(),
    Center(child: Text("Bookmark Page"),),
    Center(child: Text("Favorite Page"),),
    Center(child: Text("Bag Page"),),
    Center(child: Text("Profile Page"),)

  ];

  // Nav Item
  Widget buildNavItem(String icon, int index){
    return GestureDetector(
      onTap: ()=> selectPage(index),
      child: Container(
        padding: EdgeInsets.all(index==2? 3 : 0),
        height: 30,
        width: 30,
        child: SvgPicture.asset(icon, color: selectedIndex == index? whiteColor : greyColor,),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pageList[selectedIndex],
      backgroundColor: bgColor,
      bottomNavigationBar: Stack(
        children: [
          // Size container
          SizedBox(
            height: AppMedia.height(context) * 0.15,
            width: AppMedia.width(context),
          ),

          // Red Container
          Positioned(
            bottom: 0,
              child: Container(
                height: AppMedia.height(context) * 0.1,
                width: AppMedia.width(context),
                decoration: BoxDecoration(
                    color: redColor,
                    borderRadius: BorderRadius.circular(30)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: AppMedia.width(context) * 0.4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          buildNavItem("assets/icons/bookmark.svg", 1),
                          buildNavItem("assets/icons/fav1.svg", 2),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: AppMedia.width(context) * 0.4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          buildNavItem("assets/icons/bag.svg", 3),
                          buildNavItem("assets/icons/profile.svg", 4),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ),

          // Home Button
          Positioned(
              left: AppMedia.width(context) * 0.38,
              child: Container(
                padding: EdgeInsets.all(25),
                height: AppMedia.height(context) * 0.11,
                width: AppMedia.width(context) * 0.24,
                decoration: BoxDecoration(
                    color: redColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: bgColor,
                        width: 10
                    )
                ),
                child: buildNavItem("assets/icons/home.svg", 0),
              )
          ),
        ],
      )
    );
  }
}
