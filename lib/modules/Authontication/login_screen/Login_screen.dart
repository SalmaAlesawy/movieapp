import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieapp/core/Routes/PageRouteNames.dart';
import 'package:movieapp/core/Theme/ColorPalette.dart';
import 'package:movieapp/core/utils/validtaors.dart';
import 'package:movieapp/modules/Authontication/login_screen/login_cubit.dart';
import 'package:movieapp/widgets/CustomElevatedButton.dart';
import 'package:movieapp/widgets/CustomTextButton.dart';
import 'package:movieapp/widgets/CustomTextFormField.dart';
import 'package:provider/provider.dart';
import 'package:toastification/toastification.dart';

import '../../../core/gen/assets.gen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: BlocProvider(
        create: (context) => LoginCubit(),
        child: Scaffold(
          backgroundColor: ColorPalette.primaryColor,
          body: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  spacing: 16,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Assets.images.appLogo.image(width: 121, height: 118),
                    SizedBox(height: 25),
                    Customtextformfield(
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        return AppValidators.validateEmail(value);
                      },
                      prefixIcon: Assets.icons.emalicn.svg(width: 31, height: 25),
                      controller: emailController,
                      hintText: 'Email',
                    ),
                    Customtextformfield(
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        return AppValidators.validatePassword(value);
                      },
                      prefixIcon: Assets.icons.passwordicn.svg(
                        width: 31,
                        height: 25,
                      ),
                      controller: passwordController,
                      hintText: 'Password',
                      suffixIcon: Assets.icons.eyeofficn.svg(
                        width: 30.26374626159668,
                        height: 30.26374626159668,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Customtextbutton(
                          text: "Forget Password",
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              PageRouteNames.forgetPasswordScreen,
                            );
                          },
                        ),
                      ],
                    ),
                    BlocConsumer<LoginCubit, LoginState>(
                      listener: (context, state) {
                        switch (state) {
                          case LoginInitial():
                            SizedBox.shrink();
                          case LoginLoading():
                            Center(child: CircularProgressIndicator());
                          case LoginSuccess():
                            toastification.show(
                              autoCloseDuration: Duration(seconds: 3),
                              context: context,
                              title: Text("Logged in Successfully"),
                              type: ToastificationType.success,
                            );
                            Navigator.pushReplacementNamed(
                              context,
                              PageRouteNames.layoutScreen,
                            );
                          case LoginError():
                            toastification.show(
                              autoCloseDuration: Duration(seconds: 3),
                              context: context,
                              title: Text("Some Thing went wrong"),
                              type: ToastificationType.error,
                            );
                        }
                      },
                      builder: (context, state) {
                        return Customelevatedbutton(
                          backGroundColor: ColorPalette.yellow,
                          buttonText: "Login",
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              context.read<LoginCubit>().signIn(
                                emailController.text,
                                passwordController.text,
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
                          "Don't Have Account?",
                          style: textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: ColorPalette.textColor,
                          ),
                        ),
                        Customtextbutton(
                          text: "Create One",
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              PageRouteNames.registerScreen,
                            );
                          },
                        ),
                      ],
                    ),
                    Divider(
                      color: ColorPalette.yellow,
                      thickness: 2,
                      indent: MediaQuery.of(context).size.width * 0.23,
                      endIndent: MediaQuery.of(context).size.width * 0.23,
                    ),
                    Customelevatedbutton(
                      withIcon: true,
                      backGroundColor: ColorPalette.yellow,
                      buttonText: "Login With Google",
                      onPressed: () {},
                      forGroundColor: ColorPalette.primaryColor,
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
        ),
      ),
    );
  }
}
