import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword> {
  final TextEditingController _emailController = TextEditingController();
  bool emError = false;
  String emailTextErorr = "";
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Icon(MingCute.left_line)),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Forget Password!",
                  style: TextStyle(fontSize: 40),
                ),
                Text("input your email to sent email varication."),
                SizedBox(
                  height: 30,
                ),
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
                              Icon(Icons.email, color: Colors.black),
                            ]),
                      ),
                      Expanded(
                          flex: 6,
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.only(top: 10, bottom: 5),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                          padding: EdgeInsets.only(left: 16),
                                          child: Text("Email",
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  color: Colors.black))),
                                      Form(
                                        key: _formKey,
                                        child: TextFormField(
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
                                            } else if (value
                                                .contains("@gmail.com")) {
                                              setState(() {
                                                emError = true;
                                                emailTextErorr =
                                                    'Not vaild email';
                                              });
                                            } else {
                                              setState(() {
                                                emError = false;
                                                emailTextErorr = "";
                                              });
                                            }
                                            return null;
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
                                      ),
                                    ]),
                              ),
                            ],
                          ))
                    ],
                  ),
                ),
                SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 70,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        print("Validated");
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text("Send"),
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
