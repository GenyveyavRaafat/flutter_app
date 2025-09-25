import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ue_app/core/theme/colors_manger.dart';
import 'package:ue_app/core/theme/styles.dart';

class CustomDialog extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;

  const CustomDialog({
    super.key,
    required this.title,
    required this.message,
    this.buttonText = 'حسناً',
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      elevation: 0,
      backgroundColor: ColorsManager.white,
      child: Padding(
        padding: EdgeInsets.all(20.0.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyles.font16blackSemiBold,
            ),
            SizedBox(height: 10.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyles.font14blackSemiBold,
            ),
            SizedBox(height: 20.h),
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
                buttonText,
                style: TextStyles.font14blackSemiBold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
