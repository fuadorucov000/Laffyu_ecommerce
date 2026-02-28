import 'package:flutter/material.dart';
import 'package:laffyu_app/contants/appcolors.dart';

class LoginDivider extends StatelessWidget {
  const LoginDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Divider(
        color: Color(
          Appcolors.black200Color,
        ),
        thickness: 1,
      ),
    );
  }
}
