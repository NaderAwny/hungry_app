import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

SnackBar customsnack(errorMsg) {
  return SnackBar(
    content: Row(
      children: [
        Icon(CupertinoIcons.info, color: Colors.white, size: 20),
        Gap(10),

        Text(errorMsg),
      ],
    ),
    backgroundColor: Colors.redAccent.shade700,
    behavior: SnackBarBehavior.floating,
    clipBehavior: Clip.none,
  );
}
