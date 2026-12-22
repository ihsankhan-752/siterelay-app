import 'package:flutter/material.dart';
import 'package:siterelay/constants/app_colors.dart';

void showCustomErrorMsg(String msg, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg, style: TextStyle(color: AppColors.black)),
      backgroundColor: AppColors.error,
    ),
  );
}

void showCustomMsg(String msg, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg, style: TextStyle(color: AppColors.primaryWhite)),
    ),
  );
}
