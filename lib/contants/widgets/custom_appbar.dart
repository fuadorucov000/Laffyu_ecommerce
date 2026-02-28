import 'package:flutter/material.dart';
import 'package:laffyu_app/contants/appcolors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool isSeen;

  const CustomAppBar({
    super.key,
    required this.title,
    required this.isSeen,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: const TextStyle(fontSize:16 ,fontWeight: FontWeight.w700,
          color: Color(Appcolors.naturalDark,
        )),
      ),
      centerTitle: false,
      elevation: 0,
      backgroundColor: Colors.white,

      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),

      actions: [
        if (isSeen)
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
