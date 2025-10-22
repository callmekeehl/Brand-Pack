import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class CategoryCard extends StatefulWidget {
  const CategoryCard({super.key, required this.label, required this.index});
  final String label;
  final int index;

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  int selectedIndex = 0;

  void selectCat(int index){
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: (){
        selectCat(widget.index);
      },
      child: Container(
        margin: EdgeInsets.only(right: 30),
        padding: EdgeInsets.symmetric(
            horizontal: AppMedia.width(context) * 0.03
        ),
        height: AppMedia.height(context) * 0.05,
        decoration: BoxDecoration(
          color: selectedIndex == widget.index? redColor : whiteColor,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: Text(widget.label, style: TextStyle(color:selectedIndex==widget.index? whiteColor : greyColor, fontWeight: FontWeight.bold, fontSize: 17),),
        ),
      ),
    );
  }
}
