import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPasswordInput extends StatelessWidget {
  const LoginPasswordInput({super.key, required this.controller});
final TextEditingController controller ;

String? _passwordValidator(String? value) {
   
    return null; 
  }
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:controller ,
      validator: _passwordValidator,
      decoration: InputDecoration(
        prefixIcon: Icon(
          Icons.lock_outlined,
          color: const Color(0xFF9098B1),
          size: 24.r,
        ),
        hintText: 'Password',
        hintStyle: TextStyle(
          color: Color(0xFF9098B1),
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFEBF0FF)),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(5)),
      
        ), errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red.shade700, width: 1.5),
          borderRadius: const BorderRadius.all(Radius.circular(5)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red.shade700, width: 1.5),
          borderRadius: const BorderRadius.all(Radius.circular(5)),
        ),

      ),
    );
  }
}
