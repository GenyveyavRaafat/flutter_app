import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/core/theme/styles.dart';

class CustomErrorDialog extends StatelessWidget {
  final String message;

  const CustomErrorDialog({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      elevation: 0,
      backgroundColor: ColorsManager.white,
      child: Padding(
        padding:  EdgeInsets.all(20.0.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error, color: Colors.red, size: 20.w),
            SizedBox(height: 10.h),
            Text(
              'حدث خطأ',
              style: TextStyles.font16blackSemiBold
            ),
            SizedBox(height: 10.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyles.font14blackSemiBold,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorsManager.white, 
              elevation: 0, 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
                side: BorderSide(color: Colors.black12), 
              ),
            ),
            child: Text(
              'حسناً',
              style: TextStyles.font14blackSemiBold,
            ),
          )

          ],
        ),
      ),
    );
  }
}
