import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ue_app/core/routing/routes.dart';
import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/feature/home/widget/logout_dialog.dart';
import 'package:ue_app/feature/home/widget/menu_item_widget.dart';

import 'package:ue_app/feature/calf_registration/data/repo/calf_registration_repo.dart';
import 'package:ue_app/feature/calf_registration/logic/cubit/calf_registration_cubit.dart';

import '../../calf_registration/ui/calf_registration.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  bool showHarfList = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: 15.h),
            MenuItemWidget(
              title: "تسجيل العجول",
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider(
                      create: (_) => CalfRegistrationCubit(CalfRegistrationRepo()),
                      child: const CalfRegistration(),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 10.h),
            InkWell(
              onTap: () {
                setState(() {
                  showHarfList = !showHarfList;
                });
              },
              child: Row(
                children: [
                  MenuItemWidget(
                    title: "حِرف",
                    onTap: () {},
                  ),
                  const Icon(Icons.arrow_drop_down, color: Colors.black),
                ],
              ),
            ),
            if (showHarfList)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(height: 8.h),
                  Padding(
                    padding: EdgeInsets.only(right: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        MenuItemWidget(
                          title: "بيع لحم مشفي",
                          onTap: () {
                            Navigator.of(context).pushNamed(Routes.bonelessMeatSale);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            SizedBox(height: 10.h),
            MenuItemWidget(
              title: "تسجيل خروج",
              onTap: () {
                LogoutDialog.show(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
