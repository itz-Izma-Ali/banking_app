import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_banking_app/repo/repository.dart';
import 'package:flutter_banking_app/utils/iconly/iconly_light.dart';
import 'package:gap/gap.dart';

AppBar myAppBar({
  required String title,
  required bool implyLeading,
  required BuildContext context,
  bool? hasAction,
}) {
  return AppBar(
    centerTitle: true,
    title: Text(
      title,
      style: TextStyle(color: Repository.textColor(context), fontSize: 18),
    ),
    backgroundColor: Colors.transparent,
    elevation: 0,
    leading: implyLeading
        ? Transform.scale(
            scale: 0.7,
            child: IconButton(
              icon: Icon(
                Icons.keyboard_backspace_rounded,
                size: 33,
                color: Repository.textColor(context),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          )
        : null,
    actions: hasAction == true
        ? [
            IconButton(
              onPressed: () {},
              icon: const Icon(IconlyBroken.Search),
            ),
            const Gap(8),
          ]
        : null,
  );
}
