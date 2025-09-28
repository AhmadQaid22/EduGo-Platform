import 'package:flutter/material.dart';

class CustomTextFieldForm extends StatelessWidget {
  final IconData icon;
  final String label;
  final String type;
  final TextEditingController controller;

  const CustomTextFieldForm({
    super.key,
    required this.icon,
    required this.label,
    required this.type,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      icon: icon,
      label: label,
      type: type,
      controller: controller,
    );
  }
}

// ignore: must_be_immutable
class TextField extends StatelessWidget {
  final IconData icon;
  bool isvalidated = true;
  final String label;
  final String type;
  final TextEditingController controller;
  bool ispass = false;

  TextField({
    super.key,
    required this.icon,
    required this.label,
    required this.type,
    required this.controller,
  });

  late String erorrText = "";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
            alignment: Alignment.centerRight,
            child: Text(
              erorrText,
              style: TextStyle(color: Colors.red),
            )),
        Container(
          padding: EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            border: Border.all(
              width: erorrText == true ? 2 : 0,
              color: erorrText == true ? Colors.red : Colors.white,
            ),
            borderRadius: BorderRadius.all(Radius.circular(20)),
            color: const Color.fromARGB(255, 255, 255, 255),
          ),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
                padding: EdgeInsets.only(left: 16),
                child: Text("email",
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.primary))),
            TextFormField(
              autovalidateMode: AutovalidateMode.disabled,
              controller: controller,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  isvalidated = true;
                  if (type == "email") {
                    erorrText = 'Please enter your email';
                  } else if (type == "pass") {
                    erorrText = 'Please enter your password';
                  } else {
                    erorrText = 'Please enter your name';
                  }
                } else if (value.contains('@gmail.com') == false) {
                  isvalidated = true;
                  erorrText = 'Not vaild email';
                } else {
                  isvalidated = false;
                  erorrText = "";
                }
                return null;
              },
              decoration: InputDecoration(
                prefixIconColor: Theme.of(context).colorScheme.primary,
                labelStyle: TextStyle(color: Colors.grey),
                // hintText: 'plabonux@gmail.com',
                prefixIcon: const Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ]),
        ),
      ],
    );
  }
}
