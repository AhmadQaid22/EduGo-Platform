import 'dart:ffi';

import 'package:drop_down_list/drop_down_list.dart';
import 'package:email_validator_flutter/email_validator_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_29/Users/ForgetPassword.dart';
import 'package:flutter_application_29/main_screen.dart';
import 'package:flutter_application_29/models/item.dart';
import 'package:flutter_application_29/providers/LoginChecker.dart';
import 'package:flutter_application_29/syncDateServ.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:toastification/toastification.dart';

class MultiStepLogin extends StatefulWidget {
  const MultiStepLogin({super.key});

  @override
  State<MultiStepLogin> createState() => _MultiStepLoginState();
}

class _MultiStepLoginState extends State<MultiStepLogin> {
  int _currentStep = 0;

  // البيانات
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void nextStep(BuildContext context) {
    if (_currentStep == 0) {
      if (savedClass.isNotEmpty) {
        setState(() {
          _saveClasses();
          print(savedClass.toString());
          _currentStep++;
          print(_currentStep);
        });
      } else {
        toastification.show(
          alignment: Alignment.topCenter,
          showProgressBar: true,
          animationDuration: Duration(milliseconds: 1000),
          autoCloseDuration: Duration(milliseconds: 4000),
          
            style: ToastificationStyle.flatColored,
            type: ToastificationType.warning,
            title: Text("Warning"),
            description: Text("you have to choose your class"),
            context: context);
        // Get.snackbar("Warning", "you have to choose class",
        //     backgroundColor: Colors.redAccent.withAlpha(50));
      }
    } else if (_currentStep == 1) {
      if (userType != null) {
        setState(() {
          _currentStep++;
          print(userType!);
          print(_currentStep);
        });
      } else {
            toastification.show(
          alignment: Alignment.topCenter,
          showProgressBar: true,
          animationDuration: Duration(milliseconds: 1000),
          autoCloseDuration: Duration(milliseconds: 4000),
          
            style: ToastificationStyle.flatColored,
            type: ToastificationType.warning,
            title: Text("Warning"),
            description: Text("you have to choose your role"),
            context: context);
        // Get.snackbar("Warning", "you have to choose your role",
        //     backgroundColor: Colors.redAccent.withAlpha(50));
      }
    } else if (_currentStep == 2) {
      if (savedSubjects.isNotEmpty) {
        submitLogin();
      } else {
        if (userType == "student") {
          toastification.show(
          alignment: Alignment.topCenter,
          showProgressBar: true,
          animationDuration: Duration(milliseconds: 1000),
          autoCloseDuration: Duration(milliseconds: 4000),
          
            style: ToastificationStyle.flatColored,
            type: ToastificationType.warning,
            title: Text("Warning"),
            description: Text("you have to choose your favarate"),
            context: context);
        } else {
         toastification.show(
          alignment: Alignment.topCenter,
          showProgressBar: true,
          animationDuration: Duration(milliseconds: 1000),
          autoCloseDuration: Duration(milliseconds: 4000),
          
            style: ToastificationStyle.flatColored,
            type: ToastificationType.warning,
            title: Text("Warning"),
            description: Text("you have to choose your specilaist"),
            context: context);
        }
      }
    }
  }

  void previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  String? selectedLang;

  final List<Map<String, dynamic>> langguages = [
    {'label': 'English', "logo": "E"},
    {'label': 'عربي', "logo": "ع"},
  ];

  // User Data ///////////////
  String? userType;

  final List<Map<String, dynamic>> userTypes = [
    {
      'label': 'teacher',
      "icon": Icon(Icons.present_to_all_rounded),
      'image': "images/tea-100.jpg"
    },
    {
      'label': 'student',
      "icon": Icon(Icons.person),
      'image': "images/stu-100.jpg"
    },
  ];

  void submitLogin() {
    // يمكن تنفيذ منطق الدخول هنا
    var storage = GetStorage();
    storage.write("languge", selectedLang);
    storage.write("userType", userType);
    Get.offNamed("/sync");
  }

  Color primary = Color(0xff346ce4);
  Color secoundry = Color(0xffdaddd0);

  bool isLogin = true;
  final bool _isobs = true;
  bool islight = true;
  EmailValidatorFlutter emailValidatorFlutter = EmailValidatorFlutter();

  void toggleLoginStata() {
    setState(() {
      isLogin = !isLogin;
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

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLoginStatus();
      print(selectedLang);
    });
  }

  void _checkLoginStatus() {
    if (_userStorageService.isLoggedIn() && !mounted) {
      // إذا كان المستخدم مسجل دخوله بالفعل، انتقل إلى الشاشة الرئيسية
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => SyncdateServ()),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> spec = [
    {"label": 'English', "isSelected": false},
    {"label": 'mathmatical', "isSelected": false},
    {"label": 'Science', "isSelected": false},
    {"label": 'Tecknology', "isSelected": false},
  ];
  List<Item> classes = [
    Item(image: "images/9.png", isSelected: false, label: "9"),
    Item(image: "images/10.png", isSelected: false, label: "10"),
    Item(image: "images/11.png", isSelected: false, label: "11"),
    Item(image: "images/12.png", isSelected: false, label: "12"),
  ];

  final storage = GetStorage();

  void _addClass(String label, String image, bool isSelected) {
    setState(() {
      final newClass = Item(label: label, image: image, isSelected: isSelected);
      savedClass.add(newClass);
      _saveClasses();
    });
  }

  void _loadClasses() {
    final storedClasses = storage.read<List<dynamic>>('classes');
    if (storedClasses != null) {
      setState(() {
        savedClass = storedClasses.map((json) => Item.fromJson(json)).toList();
        print(storedClasses.toString());
      });
    }
  }

  void _saveClasses() {
    final classList = savedClass.map((spec) => spec.toJson()).toList();
    storage.write('classes', classList);
  }

  List<String> selectedclass = [];

  void toggleSelectForClass(String item) {
    if (selectedclass.contains(item)) {
      selectedclass.remove(item);
    } else {
      selectedclass.add(item);
    }
  }

  List<Item> savedClass = [];

  // /////////////////////////////

  List<Item> subjects = [
    Item(image: "images/bio.jpeg", isSelected: false, label: "Biosciences"),
    Item(image: "images/eng.jpeg", isSelected: false, label: "English"),
    Item(image: "images/che.jpeg", isSelected: false, label: "Chemistry"),
    Item(image: "images/fra.jpeg", isSelected: false, label: "France"),
    Item(image: "images/alg.jpeg", isSelected: false, label: "Algebra"),
    Item(image: "images/arc.jpeg", isSelected: false, label: "Arcticalture"),
    Item(image: "images/phi.jpeg", isSelected: false, label: "phisics"),
  ];

  void _addSubject(String label, String image, bool isSelected) {
    setState(() {
      final newClass = Item(label: label, image: image, isSelected: isSelected);
      savedSubjects.add(newClass);
      _saveSubjects();
    });
  }

  void _loadSubjects() {
    final storedSubjects = storage.read<List<dynamic>>('subjects');
    if (storedSubjects != null) {
      setState(() {
        savedClass = storedSubjects.map((json) => Item.fromJson(json)).toList();
        print(storedSubjects.toString());
      });
    }
  }

  void _saveSubjects() {
    final subjectsList = savedSubjects.map((spec) => spec.toJson()).toList();
    storage.write('subjects', subjectsList);
  }

  List<String> selectedSpecs = [];

  void toggleSelectForSpec(String item) {
    if (selectedclass.contains(item)) {
      selectedclass.remove(item);
    } else {
      selectedclass.add(item);
    }
  }

  List<Item> savedSubjects = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(
        useMaterial3: true,
      ),
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[100],
        // appBar: AppBar(
        //   title: const Text("Login Flow"),
        //   centerTitle: true,
        //   backgroundColor: const Color(0xFF5E2EFF),
        // ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: SafeArea(
            child: Column(
              children: [
                // Progress bar
                LinearProgressIndicator(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  value: (_currentStep + 1) / 3,
                  color: primary,
                  backgroundColor: primary.withAlpha(50),
                ),
                const SizedBox(height: 20),

                // خطوات تسجيل الدخول
                Expanded(child: _buildStepContent()),

                // أزرار التنقل
                Row(
                  mainAxisAlignment: _currentStep == 0
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.spaceBetween,
                  children: [
                    if (_currentStep > 0)
                      ElevatedButton(
                        onPressed: previousStep,
                        child: const Text("Back"),
                      ),
                    ElevatedButton(
                      onPressed: () {
                        nextStep(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                      ),
                      child: Text(
                        _currentStep == 2 ? "Start learning" : "Next",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress bar and Skip

              const SizedBox(height: 30),
              const Text(
                "Select your class",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              // const Icon(Icons.swipe, color: Colors.orangeAccent, size: 20),
              const SizedBox(height: 20),
              // Class options

              Expanded(
                child: Container(
                  // color: Colors.amber,
                  child: Container(
                    height: classes.length * 100,
                    child: ListView.builder(
                      itemCount: classes.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _addClass(
                                  classes[index].label,
                                  classes[index].image,
                                  classes[index].isSelected);
                              toggleSelectForClass(classes[index].label);
                              classes[index].isSelected =
                                  !classes[index].isSelected;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(5),
                            height: 80,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: classes[index].isSelected
                                    ? [
                                        BoxShadow(
                                          spreadRadius: 5,
                                          color: Colors.grey.shade300,
                                          blurRadius: 10,
                                          offset: const Offset(2, 4),
                                        ),
                                      ]
                                    : null),
                            child: Row(
                              children: [
                                Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10))),
                                  width: 70,
                                  height: 70,
                                  child: Image.asset(classes[index].image),
                                ),
                                SizedBox(
                                  width: 20,
                                ),
                                Text(
                                  classes[index].label.toString(),
                                  style: const TextStyle(fontSize: 18),
                                ),
                                const Spacer(),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              )
            ],
          ),
        );

      // ////////////////     section 2        //////////////////////

      case 1:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress bar and Skip

              const SizedBox(height: 30),
              const Text(
                'Select your role',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              // const Icon(Icons.swipe, color: Colors.orangeAccent, size: 20),
              const SizedBox(height: 20),
              // Class options
              ...userTypes.map((item) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      userType = item["label"];
                      print(userType);
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(5),
                    height: 80,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: userType == item['label']
                            ? [
                                BoxShadow(
                                  spreadRadius: 5,
                                  color: Colors.grey.shade300,
                                  blurRadius: 10,
                                  offset: const Offset(2, 4),
                                ),
                              ]
                            : null),
                    child: Row(
                      children: [
                        Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10))),
                          width: 70,
                          height: 70,
                          child: Image.asset(item['image']),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Text(
                          item['label'].toString(),
                          style: const TextStyle(fontSize: 18),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                );
              }).toList(),
              const Spacer(),
            ],
          ),
        );

      // ////////////////     section 3        //////////////////////

      case 2:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress bar and Skip

              const SizedBox(height: 30),
              Text(
                userType == "student" ? 'Select your fav ' : "Select your spec",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              // const Icon(Icons.swipe, color: Colors.orangeAccent, size: 20),
              const SizedBox(height: 20),
              // subjects options

              Expanded(
                child: Container(
                  // color: Colors.amber,
                  child: Container(
                    height: classes.length * 100,
                    child: ListView.builder(
                      itemCount: subjects.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _addSubject(
                                  subjects[index].label,
                                  subjects[index].image,
                                  subjects[index].isSelected);
                              toggleSelectForSpec(subjects[index].label);
                              subjects[index].isSelected =
                                  !subjects[index].isSelected;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(5),
                            height: 80,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: subjects[index].isSelected
                                    ? [
                                        BoxShadow(
                                          spreadRadius: 5,
                                          color: Colors.grey.shade300,
                                          blurRadius: 10,
                                          offset: const Offset(-2, 4),
                                        ),
                                      ]
                                    : null),
                            child: Row(
                              children: [
                                Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(10))),
                                  width: 70,
                                  height: 70,
                                  child: Image.asset(
                                    subjects[index].image,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(
                                  width: 20,
                                ),
                                Text(
                                  subjects[index].label.toString(),
                                  style: const TextStyle(fontSize: 18),
                                ),
                                const Spacer(),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
