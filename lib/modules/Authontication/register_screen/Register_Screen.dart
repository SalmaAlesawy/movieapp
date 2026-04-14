import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieapp/core/Routes/PageRouteNames.dart';
import 'package:movieapp/core/Theme/ColorPalette.dart';
import 'package:movieapp/core/utils/validtaors.dart';
import 'package:movieapp/modules/Authontication/register_screen/register_cubit.dart';
import 'package:movieapp/widgets/CustomElevatedButton.dart';
import 'package:movieapp/widgets/CustomTextButton.dart';
import 'package:movieapp/widgets/CustomTextFormField.dart';
import 'package:toastification/toastification.dart';

import '../../../core/gen/assets.gen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String? selectedImage;
  @override
  Widget build(BuildContext context) {
    List<String> profileImages = [
      Assets.images.profile2.keyName,
      Assets.images.profile3.keyName,
      Assets.images.profile4.keyName,
      Assets.images.profile5.keyName,
      Assets.images.profile6.keyName,
      Assets.images.profile7.keyName,
      Assets.images.profile8.keyName,
      Assets.images.profile1.keyName,
      Assets.images.profile9.keyName,
    ];

    TextTheme textTheme = Theme.of(context).textTheme;
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: Scaffold(
        backgroundColor: ColorPalette.primaryColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_sharp, color: ColorPalette.yellow),
          ),
          centerTitle: true,
          title: Text(
            "Register",
            style: textTheme.titleMedium?.copyWith(color: ColorPalette.yellow),
          ),
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CarouselSlider.builder(
                  itemCount: profileImages.length,
                  itemBuilder: (context, index, realIndex) {
                  selectedImage= profileImages[index];
                    return CircleAvatar(
                      radius: 60,
                      child: Image.asset(profileImages[index]),
                    );
                  },
                  options: CarouselOptions(
                    height: 200,
                    viewportFraction: 0.3,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.65,
                    enlargeStrategy: CenterPageEnlargeStrategy.height,
                    initialPage: 2,
                    enableInfiniteScroll: true,
                    scrollPhysics: BouncingScrollPhysics(),
                  ),
                ),
                Customtextformfield(
                  validator: (value) {
                    return AppValidators.validateName(value);
                  },
                  prefixIcon: Assets.icons.iconIdentification.svg(
                    width: 37.52571487426758,
                    height: 36.776641845703125,
                  ),
                  controller: nameController,
                  hintText: "Name",
                ),
                Customtextformfield(
                  validator: (value) {
                    return AppValidators.validateEmail(value);
                  },
                  prefixIcon: Assets.icons.emalicn.svg(width: 31, height: 25),
                  controller: emailController,
                  hintText: "Email",
                ),
                Customtextformfield(
                  validator: (value) {
                    return AppValidators.validatePassword(value);
                  },
                  prefixIcon: Assets.icons.passwordicn.svg(width: 25, height: 31),
                  controller: passwordController,
                  hintText: "Password",
                  suffixIcon: Assets.icons.eyeofficn.svg(
                    width: 30.726966857910156,
                    height: 30.113611221313477,
                  ),
                ),
                Customtextformfield(
                  validator: (value) {
                    return AppValidators.validateConfirmPassword(
                      value,
                      passwordController.text,
                    );
                  },
                  prefixIcon: Assets.icons.passwordicn.svg(width: 25, height: 31),
                  controller: confirmController,
                  hintText: "Confirm Password",
                  suffixIcon: Assets.icons.eyeofficn.svg(
                    width: 30.726966857910156,
                    height: 30.113611221313477,
                  ),
                ),
                Customtextformfield(
                  validator: (value) {
                    return AppValidators.validatePhone(value);
                  },
                  prefixIcon: Assets.icons.phoneIcn.svg(width: 25, height: 25),
                  controller: phoneController,
                  hintText: "Phone",
                ),
                BlocConsumer<RegisterCubit, RegisterState>(
                  listener: (context, state) {
                    switch (state) {
                      case RegisterInitial():
                        SizedBox.shrink();
                      case RegisterLoading():
                        Center(child: CircularProgressIndicator());
                      case RegisterSuccess():
                        toastification.show(
                          type: ToastificationType.success,
                          title: Text("Registered Successfully"),
                          autoCloseDuration: Duration(seconds: 3),
                        );
                        Navigator.pushReplacementNamed(
                          context,
                          PageRouteNames.loginScreen,
                        );
                      case RegisterError():
                        toastification.show(
                          title: Text("Some Thing went wrong "),
                          type: ToastificationType.error,
                          autoCloseDuration: Duration(seconds: 3),
                        );
                    }
                  },
                  builder: (context, state) {
                    return Customelevatedbutton(
                      backGroundColor: ColorPalette.yellow,
                      buttonText: "Create Account",
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<RegisterCubit>().signUp(
                            emailController.text,
                            phoneController.text,
                            passwordController.text,
                            nameController.text,
                            selectedImage!,
                          );
                        }
                      },
                      forGroundColor: ColorPalette.primaryColor,
                    );
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already Have Account?",
                      style: textTheme.labelLarge?.copyWith(
                        color: ColorPalette.textColor,
                      ),
                    ),
                    Customtextbutton(text: "Login"),
                  ],
                ),
                Center(
                  child: Container(
                    width: 75,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: ColorPalette.yellow),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Assets.images.en.image(),
                        Assets.images.eg.image(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
