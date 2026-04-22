import 'package:flutter/material.dart';
import 'package:flutter_banking_app/utils/styles.dart';

class Repository {
  static bool _isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Color bgColor(BuildContext context) {
    return _isDark(context) ? Styles.primaryColor : Styles.whiteColor;
  }

  static Color cardColor(BuildContext context) {
    return _isDark(context) ? Styles.greenColor : Styles.accentColor;
  }

  static Color cardColor2(BuildContext context) {
    return _isDark(context) ? Styles.accentColor : Styles.greenColor;
  }

  static Color navbarColor(BuildContext context) {
    return _isDark(context)
        ? Styles.primaryWithOpacityColor
        : Styles.whiteColor;
  }

  static Color selectedItemColor(BuildContext context) {
    return _isDark(context) ? Styles.blueColor : Styles.greenColor;
  }

  static Color textColor(BuildContext context) {
    return _isDark(context) ? Styles.whiteColor : Styles.primaryColor;
  }

  static Color fieldColor(BuildContext context) {
    return _isDark(context) ? Styles.whiteColor.withOpacity(0.5) : Colors.grey;
  }

  static Color headerColor(BuildContext context) {
    return _isDark(context) ? Styles.primaryColor : Styles.greenColor;
  }

  static Color dividerColor(BuildContext context) {
    return _isDark(context) ? Styles.primaryColor : Styles.greyColor;
  }

  static Color subTextColor(BuildContext context) {
    return _isDark(context)
        ? Styles.whiteColor.withOpacity(0.7)
        : Styles.primaryColor.withOpacity(0.7);
  }

  static Color iconColor(BuildContext context) {
    return _isDark(context)
        ? Styles.whiteColor.withOpacity(0.2)
        : Styles.greyColor;
  }

  static Color headerColor2(BuildContext context) {
    return _isDark(context)
        ? Styles.primaryWithOpacityColor
        : Styles.greenColor;
  }

  static Color accentColor(BuildContext context) {
    return _isDark(context) ? Styles.primaryWithOpacityColor : Styles.greyColor;
  }

  static Color accentColor2(BuildContext context) {
    return _isDark(context)
        ? Styles.primaryWithOpacityColor
        : Colors.transparent;
  }

  static Color notificationColor(BuildContext context) {
    return _isDark(context) ? Styles.whiteColor : Styles.primaryColor;
  }

  static Color thumbColor(BuildContext context) {
    return _isDark(context) ? Styles.blueColor : Styles.greyColor;
  }

  static Color activeColor(BuildContext context) {
    return _isDark(context) ? Styles.whiteColor : Styles.greyColor;
  }

  static Color titleColor(BuildContext context) {
    return _isDark(context) ? Styles.whiteColor : Styles.greenColor;
  }
}
