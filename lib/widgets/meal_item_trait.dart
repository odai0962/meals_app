import 'package:flutter/material.dart';

class MealItemTrait extends StatelessWidget {
  const MealItemTrait({super.key,required this.lable,required this.icon});
  final IconData icon;
  final String lable;
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon,size: 17,color: Colors.white,),
      SizedBox(width: 16,),
      Text(lable,style: TextStyle(color: Colors.white),),
      ]);
  }
}
