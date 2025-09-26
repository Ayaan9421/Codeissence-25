import 'package:date_field/date_field.dart';
import 'package:codeissence_25/screens/login_page.dart';
import 'package:codeissence_25/services/user_service.dart';
import 'package:codeissence_25/widgets/borders.dart';
import 'package:codeissence_25/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class CompleteProfilePageV2 extends StatefulWidget {
  const CompleteProfilePageV2({super.key});

  @override
  State<CompleteProfilePageV2> createState() => _CompleteProfilePageV2State();
}

class _CompleteProfilePageV2State extends State<CompleteProfilePageV2> {
  final _stateController = TextEditingController();
  final _lisenceController = TextEditingController();
  final _sdwController = TextEditingController();

  final _userService = UserService();

  DateTime? selectedDOI;
  DateTime? selectedValidity;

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
                          "State",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        CustomTextField(
                          controller: _stateController,
                          hintText: "State",
                        ),

                        SizedBox(height: height * 0.02),
                        Text(
                          "License Number",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        CustomTextField(
                          controller: _lisenceController,
                          hintText: "License Number",
                          keyboardType: TextInputType.number,
                        ),

                        SizedBox(height: height * 0.02),
                        Text(
                          "Son/Daughter/Wife Of",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        CustomTextField(
                          controller: _sdwController,
                          hintText: "Son/Daughter/Wife Of",
                          keyboardType: TextInputType.number,
                        ),

                        SizedBox(height: height * 0.02),
                        Text(
                          "Date of Issue",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        DateTimeFormField(
                          decoration: InputDecoration(
                            hintText: "Date of Issue",
                            hintStyle: TextStyle(color: Colors.grey),
                            enabledBorder: enabledBorder,
                            focusedBorder: focusedBorder,
                            errorBorder: errorBorder,
                            focusedErrorBorder: enabledBorder,
                            suffixIcon: null,
                          ),
                          validator: (value) {
                            if (value == null) {
                              return "Date of Issue is missing";
                            }
                            return null;
                          },
                          mode: DateTimeFieldPickerMode.date,
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                          initialPickerDateTime: DateTime.now(),
                          onChanged: (DateTime? value) {
                            selectedDOI = value;
                          },
                        ),

                        SizedBox(height: height * 0.02),
                        Text(
                          "Validity",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        DateTimeFormField(
                          decoration: InputDecoration(
                            hintText: "Validity",
                            hintStyle: TextStyle(color: Colors.grey),
                            enabledBorder: enabledBorder,
                            focusedBorder: focusedBorder,
                            errorBorder: errorBorder,
                            focusedErrorBorder: enabledBorder,
                            suffixIcon: null,
                          ),
                          validator: (value) {
                            if (value == null) {
                              return "Validity is missing";
                            }
                            return null;
                          },
                          mode: DateTimeFieldPickerMode.date,
                          firstDate: DateTime(1900),
                          lastDate: DateTime(DateTime.now().year + 30),
                          initialPickerDateTime: DateTime.now(),
                          onChanged: (DateTime? value) {
                            selectedValidity = value;
                          },
                        ),

                        Spacer(),
                        SizedBox(height: height * 0.01),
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
                                if (formKey.currentState!.validate()) {
                                  print("chal raha hai ");
                                  await _userService.verifyUser(
                                    _stateController.text,
                                    _lisenceController.text,
                                    _sdwController.text,
                                    selectedDOI!,
                                    selectedValidity!,
                                  );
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

                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: 25,
                            left: 20,
                            right: 20,
                          ),
                          child: Text(
                            "This data is only for verification purpose. We don't store any of this data",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.red, fontSize: 12),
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
