import 'package:flutter/material.dart';
import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/core/theme/styles.dart';
import 'package:ue_app/feature/home/widget/menu.dart';

class Home extends StatelessWidget{
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.white,
       drawer: Drawer(
        child: Menu(),
      ),
     appBar: AppBar(
      backgroundColor: ColorsManager.appbarColor, 
      title: Text(
        'الصفحة الرئيسيه',
        style: TextStyles.font18WhiteSemiBold,
      ),
      elevation: 0,
      centerTitle: true,
    ),

        
        );
  }
}