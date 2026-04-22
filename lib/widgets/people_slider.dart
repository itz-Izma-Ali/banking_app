import 'package:flutter/material.dart';
import 'package:flutter_banking_app/json/user_list.dart';
import 'package:flutter_banking_app/repo/repository.dart';
import 'package:flutter_banking_app/utils/size_config.dart';

class PeopleSlider extends StatefulWidget {
  const PeopleSlider({Key? key}) : super(key: key);

  @override
  State<PeopleSlider> createState() => _PeopleSliderState();
}

class _PeopleSliderState extends State<PeopleSlider> {
  final ScrollController controller = ScrollController();
  int currentPage = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final size = MediaQuery.sizeOf(context);
    return _body(context, size.height);
  }

  Widget _body(BuildContext context, double height) {
    final listHeight = height * 0.19;
    return SizedBox(
      height: listHeight,
      child: ListView.builder(
        controller: controller,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: userList.length,
        itemBuilder: (context, index) {
          final item = userList[index];
          return InkWell(
            onTap: () {
              setState(() {
                currentPage = index;
              });
              final targetOffset = (index * 88).toDouble();
              controller.animateTo(
                targetOffset.clamp(0, controller.position.maxScrollExtent),
                duration: const Duration(milliseconds: 450),
                curve: Curves.easeOutCubic,
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: (index == currentPage) ? 100 : 65,
                  width: (index == currentPage) ? 100 : 65,
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: item['color']! as Color,
                  ),
                  child: Transform.scale(
                      scale: 0.55,
                      child: Image.asset(item['avatar']! as String)),
                ),
                const SizedBox(height: 8),
                (index == currentPage)
                    ? Text(
                        item['name']! as String,
                        style: TextStyle(
                          color: Repository.textColor(context),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    : const Text('')
              ],
            ),
          );
        },
      ),
    );
  }
}
