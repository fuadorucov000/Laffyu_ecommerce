import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class LoginEmailInput extends StatelessWidget {
   LoginEmailInput({super.key, required this.controller});
 
 final TextEditingController controller ;
  String? _emailValidator(String? value) {
    
    return null; 
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(controller:controller ,
      validator: _emailValidator,

      keyboardType: TextInputType.emailAddress, 
      decoration: InputDecoration(
        prefixIcon: Icon(
          Icons.mail_outline,
          color: const Color(0xFF9098B1),
          size: 24.r,
        ),
     
        hintText: 'Email ünvanınızı daxil edin', 
        hintStyle: TextStyle(
          color: const Color(0xFF9098B1),
          fontSize: 12.sp,
          fontWeight: FontWeight.w400,
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFEBF0FF)),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        errorBorder: OutlineInputBorder(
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
