import 'package:flutter/material.dart';
import 'package:ue_app/core/theme/styles.dart';

class MenuItemWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const MenuItemWidget({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          title,
          style: TextStyles.font16blackSemiBold,
        ),
      ),
    );
  }
}
