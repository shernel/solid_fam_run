import 'package:flutter/material.dart';
import 'package:solid_fam_run/theme/theme_colors.dart';

AppBar layoutAppBar({String title = ""}) {
  return AppBar(
    centerTitle: false,
    elevation: 0,
    backgroundColor: ThemeColors.primary,
    foregroundColor: ThemeColors.onPrimary,
    leading: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Image.asset('assets/logo.png', height: 40),
    ),
    title: Text(title),
  );
}
