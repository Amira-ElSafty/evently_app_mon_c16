import 'package:evently_mon_c16/home/widgets/custom_elevated_button.dart';
import 'package:evently_mon_c16/home/widgets/custom_text_form_field.dart';
import 'package:evently_mon_c16/utils/app_assets.dart';
import 'package:evently_mon_c16/utils/app_colors.dart';
import 'package:evently_mon_c16/utils/app_routes.dart';
import 'package:evently_mon_c16/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  TextEditingController emailController =
      TextEditingController(text: 'amira@route.com');

  TextEditingController passwordController =
      TextEditingController(text: '123456');

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: SingleChildScrollView(
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(AppAssets.logo),
                SizedBox(
                  height: height * 0.02,
                ),
                Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomTextFormField(
                          hintText: AppLocalizations.of(context)!.email,
                          prefixIcon: Image.asset(AppAssets.iconEmail),
                          keyboardType: TextInputType.emailAddress,
                          controller: emailController,
                          validator: (text) {
                            if (text == null || text.trim().isEmpty) {
                              return 'Please enter email'; //todo: invalid
                            }
                            final bool emailValid = RegExp(
                                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                .hasMatch(text);
                            if (!emailValid) {
                              return 'Please enter valid email';
                            }
                            return null; //todo: validate   valid
                          },
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        CustomTextFormField(
                          hintText: AppLocalizations.of(context)!.password,
                          prefixIcon: Image.asset(AppAssets.iconPassword),
                          suffixIcon: Image.asset(AppAssets.iconShowPassword),
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          controller: passwordController,
                          obscuringCharacter: '*',
                          validator: (text) {
                            if (text == null || text.trim().isEmpty) {
                              return 'Please enter password';
                            }
                            if (text.length < 6) {
                              return 'Password should be at least 6 chars.';
                            }
                            return null;
                          },
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        Container(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                              onPressed: () {
                                //todo: navigate to forget password screen
                              },
                              child: Text(
                                '${AppLocalizations.of(context)!.forget_password}?',
                                style: AppStyles.bold16Primary.copyWith(
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.primaryLight),
                              )),
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        CustomElevatedButton(
                            onPressed: login,
                            text: AppLocalizations.of(context)!.login),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppLocalizations.of(context)!
                                  .do_not_have_an_account,
                              style: AppStyles.bold16Black,
                            ),
                            TextButton(
                                onPressed: () {
                                  //todo: navigate to register screen
                                  Navigator.of(context)
                                      .pushNamed(AppRoutes.registerRouteName);
                                },
                                child: Text(
                                  AppLocalizations.of(context)!.create_account,
                                  style: AppStyles.bold16Primary.copyWith(
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.primaryLight),
                                )),
                          ],
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: AppColors.primaryLight,
                                thickness: 2,
                                indent: width * 0.04,
                                endIndent: width * 0.04,
                              ),
                            ),
                            Text(
                              AppLocalizations.of(context)!.or,
                              style: AppStyles.medium16Primary,
                            ),
                            Expanded(
                              child: Divider(
                                color: AppColors.primaryLight,
                                thickness: 2,
                                indent: width * 0.04,
                                endIndent: width * 0.04,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        CustomElevatedButton(
                          onPressed: () {
                            //todo: login with google
                          },
                          backgroundColor: AppColors.transparentColor,
                          borderColor: AppColors.primaryLight,
                          hasIcon: true,
                          childIconWidget: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(AppAssets.iconGoogle),
                              SizedBox(
                                width: width * 0.02,
                              ),
                              Text(
                                AppLocalizations.of(context)!.login_with_google,
                                style: AppStyles.medium20Primary,
                              )
                            ],
                          ),
                        ),
                      ],
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  void login() {
    if (formKey.currentState?.validate() == true) {
      //todo: login
      Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
    }
  }
}
