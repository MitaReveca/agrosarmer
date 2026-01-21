import 'package:agriplant/pages/home_page.dart';
import 'package:agriplant/pages/signup.dart';
import 'package:agriplant/widgets/custom_btn.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

import '../widgets/input_field.dart';
import '../widgets/password_field.dart';
import '../widgets/top_signin.dart';

class SigninPage extends StatelessWidget {
  const SigninPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 30),
        child: Column(
                    
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Image.asset("assets/login.png"),
                      const SizedBox(
                        height: 50,
                      ),
                      FadeInLeft(child: InputField(hintText: "Username")),
                      const SizedBox(
                        height: 10,
                      ),
                      FadeInRight(
                        child: InputFieldPassword(
                            hintText: "Password",),
                      ),
                
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const CheckerBox(),
                          Container(
                            margin: EdgeInsets.only(right: 20),
                            child: InkWell(
                              onTap: () {},
                              child: Text(
                                "Forgot Password?",
                                style: TextStyle(
                                    color: Theme.of(context).colorScheme.primary.withOpacity(0.7),
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        ],
                      ),
                      FadeInUp(child: CustomBtn(icon: IconlyLight.login, text: "Log In", onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage())),)),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 30),
                        child: Text.rich(
                          TextSpan(
                              text: "Don't already Have an account? ",
                              style: TextStyle(
                                  color: Colors.grey.withOpacity(0.8), fontSize: 16),
                              children: [
                                TextSpan(
                                    text: "Sign Up",
                                    style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 16),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => const SignupPage()));
                                        print("Sign Up click");
                                      }),
                              ]),
                        ),
                      ),
                    ],
                  ),
      ),
    );
  }
}

class CheckerBox extends StatefulWidget {
  const CheckerBox({
    Key? key,
  }) : super(key: key);

  @override
  State<CheckerBox> createState() => _CheckerBoxState();
}

class _CheckerBoxState extends State<CheckerBox> {
  bool? isCheck;
  @override
  void initState() {
    isCheck = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Checkbox(
              value: isCheck,
              checkColor: Colors.white, // color of tick Mark
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (val) {
                setState(() {
                  isCheck = val!;
                  print(isCheck);
                });
              }),
          Text.rich(
            TextSpan(
              text: "Remember me",
              style: TextStyle(color: Colors.grey.withOpacity(0.8), fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}