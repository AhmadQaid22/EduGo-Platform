import 'dart:math';

import 'package:email_validator_flutter/email_validator_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_29/Users/ForgetPassword.dart';
import 'package:flutter_application_29/providers/LoginController.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_application_29/providers/LoginChecker.dart';

class TacherLoginPage extends StatefulWidget {
  const TacherLoginPage({super.key});

  @override
  State<TacherLoginPage> createState() => _TacherLoginPageState();
}

class _TacherLoginPageState extends State<TacherLoginPage> {
  bool isLogin = true;
  final bool _isobs = true;
  bool islight = true;
  EmailValidatorFlutter emailValidatorFlutter = EmailValidatorFlutter();

  void enableLogin() {
    setState(() {
      if (isLogin == false) {
        isLogin = !isLogin;
      }
    });
  }

  void disableLogin() {
    setState(() {
      if (isLogin == true) {
        isLogin = !isLogin;
      }
    });
  }

  GetStorage userData = GetStorage();

  void storageUserData() {
    try {
      userData.write("userName", _nameController.text);
      userData.write("userEmail", _emailController.text);
      userData.write("userPassword", _passwordController.text);
    } catch (e) {
      print("${e.toString()}");
    }
  }

  String emailTextErorr = "";
  String passTextErorr = "";
  bool emError = false;
  bool passErorr = false;
  String nameTextErorr = "";
  bool nameErorr = false;

  bool isTeacher = true;

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final UserStorageService _userStorageService = UserStorageService();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // _checkLoginStatus();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String val = "Student";

  @override
  Widget build(BuildContext context) {
    Logincontroller controller = Get.find();
    return MaterialApp(
      home: Scaffold(
        // ignore: deprecated_member_use
        backgroundColor: Colors.grey[100],
        body: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sign in/Sign up buttons row
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 5),
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(12)),
                        color: Colors.grey[200],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                enableLogin();
                              },
                              style: TextButton.styleFrom(
                                shape: const ContinuousRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(17))),
                                enabledMouseCursor: MouseCursor.uncontrolled,

                                // shadowColor: Colors.amber,
                                // overlayColor: Colors.amber,
                                // surfaceTintColor: Colors.primaries[0],
                                shadowColor: Colors.black,
                                backgroundColor:
                                    isLogin ? Colors.white : Colors.grey[200],
                                foregroundColor: Colors.grey,
                                elevation: isLogin ? 2 : 0,
                              ),
                              child: const Text('log in',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ),
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                disableLogin();
                              },
                              style: TextButton.styleFrom(
                                shape: const ContinuousRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(17))),
                                enabledMouseCursor: MouseCursor.uncontrolled,
                                shadowColor: Colors.black,
                                backgroundColor:
                                    isLogin ? Colors.grey[200] : Colors.white,
                                foregroundColor: Colors.grey,
                                elevation: isLogin ? 0 : 2,
                              ),
                              child: const Text('Sign up',
                                  style: TextStyle(fontSize: 16)),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Welcome text
                    Text(
                      isLogin
                          ? 'Welcome back ${GetStorage().read("userName") ?? ""}'
                          : 'Create Account',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      isLogin
                          ? 'Good to see you again'
                          : 'Sign up to get started',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 32),
                    if (!isLogin) ...[
                      // Full name field (only for sign up)
                      Visibility(
                        visible: nameErorr,
                        child: Container(
                            margin: EdgeInsets.only(bottom: 5),
                            alignment: Alignment.centerRight,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Icon(
                                  Icons.error,
                                  color: Colors.red,
                                ),
                                Text(
                                  nameTextErorr,
                                  style: TextStyle(color: Colors.red),
                                )
                              ],
                            )),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: nameErorr == true ? 2 : 0,
                            color:
                                nameErorr == true ? Colors.red : Colors.white,
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.person,
                                      color:
                                          Colors.black
                                    ),
                                  ]),
                            ),
                            Expanded(
                                flex: 6,
                                child: Column(
                                  children: [
                                    Container(
                                      padding:
                                          EdgeInsets.only(top: 10, bottom: 5),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                                padding:
                                                    EdgeInsets.only(left: 16),
                                                child: Text("NAME",
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        color: Colors.black))),
                                            TextFormField(
                                              autovalidateMode:
                                                  AutovalidateMode.disabled,
                                              controller: _nameController,
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty) {
                                                  setState(() {
                                                    nameErorr = true;
                                                    nameTextErorr =
                                                        'Please enter your name';
                                                  });
                                                  return "";
                                                } else {
                                                  setState(() {
                                                    nameErorr = false;
                                                    nameTextErorr = "";
                                                    print("name validated");
                                                  });
                                                  return null;
                                                }
                                              },
                                              decoration: InputDecoration(
                                                prefixIconColor:
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                                labelStyle: TextStyle(
                                                    color: Colors.grey),
                                                // hintText: 'plabonux@gmail.com',

                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  borderSide: BorderSide.none,
                                                ),
                                                filled: true,
                                                fillColor: Colors.white,
                                              ),
                                            ),
                                          ]),
                                    ),
                                  ],
                                ))
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      )
                    ],
                    // Email field =====================================
                    Visibility(
                      visible: emError,
                      child: Container(
                          margin: EdgeInsets.only(bottom: 5),
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.error,
                                color: Colors.red,
                              ),
                              Text(
                                emailTextErorr,
                                style: TextStyle(color: Colors.red),
                              )
                            ],
                          )),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: emError == true ? 2 : 0,
                          color: emError == true ? Colors.red : Colors.white,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.email,
                                    color:
                                       Colors.black
                                  ),
                                ]),
                          ),
                          Expanded(
                              flex: 6,
                              child: Column(
                                children: [
                                  Container(
                                    padding:
                                        EdgeInsets.only(top: 10, bottom: 5),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                              padding:
                                                  EdgeInsets.only(left: 16),
                                              child: Text("Email",
                                                  style: TextStyle(
                                                      fontSize: 15,
                                                      color:  Colors.black))),
                                          TextFormField(
                                            autovalidateMode:
                                                AutovalidateMode.disabled,
                                            controller: _emailController,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                setState(() {
                                                  emError = true;
                                                  emailTextErorr =
                                                      'Please enter your email';
                                                });
                                                return "";
                                              } else if (!GetUtils.isEmail(_emailController.text)) {
                                                setState(() {
                                                  emError = true;
                                                  emailTextErorr =
                                                      'input valid email';
                                                });
                                                return "";
                                              }
                                              else {
                                                setState(() {
                                                  emError = false;
                                                  emailTextErorr = "";
                                                  print("email validated");
                                                });
                                                return null;
                                              }
                                            },
                                            decoration: InputDecoration(
                                              prefixIconColor: Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                              labelStyle:
                                                  TextStyle(color: Colors.grey),
                                              // hintText: 'plabonux@gmail.com',

                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide.none,
                                              ),
                                              filled: true,
                                              fillColor: Colors.white,
                                            ),
                                          ),
                                        ]),
                                  ),
                                ],
                              ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),

                    //=================================================

                    // start Password field   ================================
                    Visibility(
                      visible: passErorr,
                      child: Container(
                          margin: EdgeInsets.only(bottom: 5),
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.error,
                                color: Colors.red,
                              ),
                              Text(
                                passTextErorr,
                                style: TextStyle(color: Colors.red),
                              )
                            ],
                          )),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: passErorr == true ? 2 : 0,
                          color: passErorr == true ? Colors.red : Colors.white,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.password,
                                    color:
                                       Colors.black
                                  ),
                                ]),
                          ),
                          Expanded(
                              flex: 6,
                              child: Column(
                                children: [
                                  Container(
                                    padding:
                                        EdgeInsets.only(top: 10, bottom: 5),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                              padding:
                                                  EdgeInsets.only(left: 16),
                                              child: Text("PASSWORD",
                                                  style: TextStyle(
                                                      fontSize: 15,
                                                      color:  Colors.black))),
                                          TextFormField(
                                            autovalidateMode:
                                                AutovalidateMode.disabled,
                                            controller: _passwordController,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                setState(() {
                                                  passErorr = true;
                                                  passTextErorr =
                                                      'Please enter your password';
                                                });
                                                return "";
                                              } else if (value.length < 8) {
                                                setState(() {
                                                  passErorr = true;
                                                  passTextErorr =
                                                      'password can be at least 8 charackers';
                                                });
                                                return "";
                                              } else {
                                                setState(() {
                                                  passErorr = false;
                                                  passTextErorr = "";
                                                  print("pass validated");
                                                });
                                                return null;
                                              }
                                            },
                                            decoration: InputDecoration(
                                              prefixIconColor: Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                              labelStyle:
                                                  TextStyle(color: Colors.grey),
                                              // hintText: 'plabonux@gmail.com',

                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                borderSide: BorderSide.none,
                                              ),
                                              filled: true,
                                              fillColor: Colors.white,
                                            ),
                                          ),
                                        ]),
                                  ),
                                ],
                              )),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    // if (isLogin == false) ...[
                    //   Container(
                    //     alignment: Alignment.bottomCenter,
                    //     width: double.infinity,
                    //     decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.all(Radius.circular(10)),
                    //         color: const Color.fromARGB(255, 255, 255, 255)),
                    //     height: 70,
                    //     child: DropdownButton(
                    //       isExpanded: true,
                    //       icon: Icon(Icons.arrow_downward_rounded,
                    //           color: Theme.of(context).colorScheme.primary),
                    //       borderRadius: BorderRadius.all(Radius.circular(10)),
                    //       padding: EdgeInsets.all(5),
                    //       menuWidth: double.infinity,
                    //       underline: Text(""),
                    //       hint: Container(
                    //         padding: EdgeInsets.all(5),
                    //         height: 50,
                    //         width: 325,
                    //         decoration: BoxDecoration(
                    //             color: Colors.white,
                    //             borderRadius:
                    //                 BorderRadius.all(Radius.circular(10))),
                    //         child: Text(
                    //           val,
                    //           style: TextStyle(
                    //               color: Theme.of(context).colorScheme.primary),
                    //         ),
                    //       ),
                    //       items: [
                    //         DropdownMenuItem(
                    //           value: "Student",
                    //           child: Text("Student"),
                    //         ),
                    //         DropdownMenuItem(
                    //           child: Text("Teacher"),
                    //           value: "Teacher",
                    //         )
                    //       ],
                    //       onChanged: (value) {
                    //         setState(() {
                    //           val = value!;
                    //         });
                    //       },
                    //     ),
                    //   ),
                    // ],

                    // end Password field   ================================

                    if (isLogin) ...[
                      // Forgot password (only for login)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => Forgetpassword(),
                            ));
                          },
                          child: const Text(
                            'Forgot password',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    // Login/Sign up button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            print(
                                "Validated    ============     +     == == = = == = ");
                            if (isLogin) {
                              controller.login(_emailController.text,
                                  _passwordController.text, context);
                            } else {
                              controller.signUp(
                                  _emailController.text,
                                  _passwordController.text,
                                  val,
                                  _nameController.text,
                                  context);
                            }
                          } else {
                            print(
                                "Not Validated ==============   *   ========");
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(isLogin ? 'Sign In' : 'Create Account'),
                      ),
                    ),

                    const SizedBox(height: 24),
                    // Or continue with (only for login)
                    const Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Text('Or continue with',
                              style: TextStyle(color: Colors.grey)),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Social login buttons (only for login)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.facebook, color: Colors.blue),
                          label: Text(
                            'Facebook',
                            style: TextStyle(
                                color: islight
                                    ? Colors.black
                                    : Theme.of(context).colorScheme.tertiary),
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 12),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon:
                              const Icon(Icons.g_mobiledata, color: Colors.red),
                          label: Text('Google',
                              style: TextStyle(
                                  color: islight
                                      ? Colors.black
                                      : Theme.of(context)
                                          .colorScheme
                                          .tertiary)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 12),
                          ),
                        ),
                      ],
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
