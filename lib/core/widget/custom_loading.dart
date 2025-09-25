import 'package:flutter/material.dart';
import 'package:ue_app/core/theme/colors_manger.dart';

class CustomLoading extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      color: ColorsManager.appbarColor,
      backgroundColor: ColorsManager.white,

    );
  }
}