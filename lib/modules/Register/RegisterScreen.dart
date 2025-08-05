
// import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../shared/components/components.dart';

class RegisterScreen extends StatefulWidget {

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  var value = TextEditingController();
  var rightsChecked = false;
  var termsChecked = false;
  var redEye = false;
  var redEyeChecked = false;
  var checked = false;
  Icon redEyeIcon = Icon(
    Icons.visibility_off,
  );
  Icon redEyeIcon2 = Icon(
    Icons.visibility_off,
  );

  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
              Icons.login_sharp
          ),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
        title: Text('Register Page'),
        centerTitle: true,
        backgroundColor: Colors.lightGreenAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 20.0,
            end: 20.0,
            top: 15.0,
            bottom: 10.0,
          ),
          child:  Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 26.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(
                  height: 35.0,
                ),

                nameTextFormField(
                  controller: emailController,
                  type: TextInputType.emailAddress,
                  validate: (value){
                    if (value!.isEmpty) {
                      return 'name must not be empty';
                    }else if(value.contains(int as Pattern)){
                      return 'please enter a valid name';
                    }else{
                      return null;
                    }
                  },
                  label: 'First Name',
                ),

                SizedBox(
                  height: 15.0,
                ),

                nameTextFormField(
                  controller: emailController,
                  type: TextInputType.emailAddress,
                  label: 'Last Name',
                  validate: (value){
                    if (value!.isEmpty) {
                      return 'name must not be empty';
                    }else if(value.contains(int as Pattern)){
                      return 'please enter a valid name';
                    }else{
                      return null;
                    }
                  },
                ),

                SizedBox(
                  height: 15.0,
                ),

                emailTextFormField(
                  controller: emailController,
                  type: TextInputType.emailAddress,
                  validate: (value){
                    if (value!.isEmpty) {
                      return 'email must not be empty';
                    }else if(!value.contains('@')){
                      return 'please enter a valid email';
                    }else{
                      return null;
                    }
                  },
                  label: 'Email Address',
                  prefix: Icon(
                    Icons.email_outlined,
                  ),
                ),

                SizedBox(
                  height: 15.0,
                ),

                emailTextFormField(
                  controller: emailController,
                  type: TextInputType.emailAddress,
                  validate: (value){
                    if (value!.isEmpty) {
                      return 'email must not be empty';
                    }else if(!value.contains('@')){
                      return 'please enter a valid email';
                    }if(value != passwordController.text){
                      return 'passwords do not match';
                    }else{
                      return null;
                    }
                  },
                  label: 'Confirm Email Address',
                  prefix: Icon(
                    Icons.email_outlined,
                  ),
                ),

                SizedBox(
                  height: 15.0,
                ),

                passwordTextFormField(
                  controller: passwordController,
                  type: TextInputType.visiblePassword,
                  isPassword: true,
                  validate: (value) {
                    if (value!.isEmpty) {
                      return 'password must not be empty';
                    }else if (value.length < 6) {
                      return 'password is too short';
                    }else{
                      passwordController.text = value;
                      return null;
                    }
                  },
                  label: 'Password',
                  prefix: Icon(
                    Icons.lock,
                  ),
                  suffix: redEyeIcon,
                  suffixPressed: removeRedEye,
                ),

                SizedBox(
                  height: 15.0,
                ),

                passwordTextFormField(
                  controller: passwordController,
                  type: TextInputType.visiblePassword,
                  isPassword: true,
                  validate: (value) {
                    if (value!.isEmpty) {
                      return 'password must not be empty';
                    }else if (value.length < 6) {
                      return 'password is too short';
                    }else if(value != passwordController.text){
                      return 'passwords do not match';
                    }else{
                      return null;
                    }
                  },
                  label: 'Confirm Password',
                  prefix: Icon(
                    Icons.lock,
                  ),
                  suffix: redEyeIcon2,
                  suffixPressed: removeRedEyeChecked,
                ),

                SizedBox(
                  height: 15.0,
                ),
                Row(
                  children: [
                    Checkbox(
                      value: rightsChecked,
                      onChanged: (value){
                        setState(() {
                          checked = value!;
                        });
                      },
                    ),
                    Text(
                        'I Totally have the right to use my personal data \n for the purpose of this app.',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 15.0,
                ),
                Row(
                  children: [
                    Checkbox(
                      value: termsChecked,
                      onChanged: (value){
                        setState(() {
                          checked = value!;
                        });
                      },
                    ),
                    Text(
                        'I read and accept the terms and conditions \n to use this app.',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 15.0,
                ),
                defaultButton(
                    function: () {
                      if (formKey.currentState!.validate()) {
                        Navigator.pop(context);
                      }
                    },
                    text: 'Create Account'
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: Colors.white70,
    );
  }

  void removeRedEye(){
    setState(() {
      switch(redEye){
        case true:
          redEye = false;
          redEyeIcon = Icon(
            Icons.visibility_off,
          );
          break;
        case false:
          redEye = true;
          redEyeIcon = Icon(
            Icons.visibility,
          );
          break;
      }
    });
  }
  void removeRedEyeChecked(){
    setState(() {
      switch(redEyeChecked){
        case true:
          redEyeChecked = false;
          redEyeIcon2 = Icon(
            Icons.visibility_off,
          );
          break;
        case false:
          redEyeChecked = true;
          redEyeIcon2 = Icon(
            Icons.visibility,
          );
          break;
      }
    });
  }
}