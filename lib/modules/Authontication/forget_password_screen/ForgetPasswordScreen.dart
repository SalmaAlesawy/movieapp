import 'package:flutter/material.dart';
import 'package:movieapp/core/gen/assets.gen.dart';
import 'package:movieapp/core/theme/ColorPalette.dart';
import 'package:movieapp/widgets/CustomElevatedButton.dart';
import 'package:movieapp/widgets/CustomTextFormField.dart';

class Forgetpasswordscreen extends StatelessWidget {
  const Forgetpasswordscreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: ColorPalette.primaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Forget Password",
          style: textTheme.titleLarge?.copyWith(color: ColorPalette.yellow),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_sharp, color: ColorPalette.yellow),
        ),
      ),
      body: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.images.forgotpassword.image(),
          SizedBox(height: 20),
          Customtextformfield(
            prefixIcon: Assets.icons.emalicn.svg(width: 31,height:25 ),
            controller: emailController,
            hintText: "Email",
          ),
          Customelevatedbutton(backGroundColor: ColorPalette.yellow, buttonText: "Verify Email", onPressed: (){}, forGroundColor: ColorPalette.primaryColor)
        ],
      ),
    );
  }
}
