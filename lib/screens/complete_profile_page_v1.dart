import 'dart:io';

import 'package:date_field/date_field.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codeissence_25/screens/login_page.dart';
import 'package:codeissence_25/utils.dart';
import 'package:codeissence_25/widgets/borders.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';

class CompleteProfilePage extends StatefulWidget {
  const CompleteProfilePage({super.key});

  @override
  State<CompleteProfilePage> createState() => _CompleteProfilePageState();
}

class _CompleteProfilePageState extends State<CompleteProfilePage> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  DateTime? selectedDate;
  File? selectedImage;
  final user = FirebaseAuth.instance.currentUser;

  @override
  void dispose() {
    super.dispose();
    _nameController.dispose();
    _phoneController.dispose();
  }

  void selectImage() async {
    final pickedImage = await pickImage();
    if (pickedImage != null) {
      setState(() {
        selectedImage = pickedImage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Complete Your Profile",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        leading: BackButton(
          onPressed: () async {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
            );
          },
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: height * 0.02),
                        Text(
                          "Name",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        CustomTextField(
                          controller: _nameController,
                          hintText: "Name",
                        ),

                        SizedBox(height: height * 0.02),
                        Text(
                          "Phone Number",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        CustomTextField(
                          controller: _phoneController,
                          hintText: "Phone Number",
                          keyboardType: TextInputType.number,
                        ),
                        SizedBox(height: height * 0.02),
                        Text(
                          "Date of Birth",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        DateTimeFormField(
                          decoration: InputDecoration(
                            hintText: "Date of Birth",
                            hintStyle: TextStyle(color: Colors.grey),
                            enabledBorder: enabledBorder,
                            focusedBorder: focusedBorder,
                            errorBorder: errorBorder,
                            focusedErrorBorder: enabledBorder,
                            suffixIcon: null,
                          ),
                          validator: (value) {
                            if (value == null) {
                              return "Date of Birth is missing";
                            }
                            return null;
                          },
                          mode: DateTimeFieldPickerMode.date,
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                          initialPickerDateTime: DateTime(2000),
                          onChanged: (DateTime? value) {
                            selectedDate = value;
                          },
                        ),
                        SizedBox(height: height * 0.02),
                        Text(
                          "Upload your Driving License",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        GestureDetector(
                          onTap: selectImage,
                          child: selectedImage == null
                              ? DottedBorder(
                                  options: RoundedRectDottedBorderOptions(
                                    radius: Radius.circular(10),
                                    dashPattern: [10, 4],
                                  ),
                                  child: SizedBox(
                                    height: height * 0.25,
                                    width: double.infinity,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(Icons.image_outlined, size: 60),
                                        SizedBox(height: height * 0.01),
                                        Text("Upload your Driving License"),
                                      ],
                                    ),
                                  ),
                                )
                              : SizedBox(
                                  height: height * 0.23,
                                  width: double.infinity,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.file(
                                      selectedImage!,
                                      fit: BoxFit.fitHeight,
                                    ),
                                  ),
                                ),
                        ),
                        Spacer(),
                        Center(
                          child: Container(
                            width: width * 0.85,
                            // padding: EdgeInsets.symmetric(vertical: 5),
                            margin: EdgeInsets.symmetric(
                              vertical: height * 0.02,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFF3852df),
                              borderRadius: BorderRadius.all(
                                Radius.circular(15),
                              ),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                if (selectedImage == null) {
                                  showSnackBar(
                                    context,
                                    "Please upload Driving Liense",
                                  );
                                }
                                if (formKey.currentState!.validate()) {
                                  print("chal raha hai ");
                                }
                              },
                              child: Text(
                                "Continue",
                                style: TextStyle(
                                  fontFamily: "Inter",
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
